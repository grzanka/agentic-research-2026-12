# setup-windows.ps1 -- DRAFT, not published, not tested on Windows yet.
#
# One-command setup of the opencode desktop app for llmlab (PLGrid Forge,
# Cyfronet) on Windows. It is step 2 of part 2a of the training (stages 2 and 3 of part 2b by hand).
#
# Run (PowerShell, as your normal user, NOT as administrator):
#   irm https://raw.githubusercontent.com/grzanka/agentic-research-2026-12/main/01-getting-started/scripts/setup-windows.ps1 | iex
# Or download, read, then run:
#   powershell -ExecutionPolicy Bypass -File .\setup-windows.ps1
#
# What it does, in order:
#   1. checks the environment (Windows, PowerShell language mode, not elevated);
#   2. finds the opencode desktop app and its bundled command-line program
#      (opencode-cli.exe); offers to install the app with winget if missing;
#   3. writes %USERPROFILE%\.config\opencode\opencode.json (backs up an
#      existing, different file first);
#   4. asks for your llmlab API key (hidden input), tests it against
#      https://llmlab.plgrid.pl/api/v1/models, and only then stores it in
#      opencode's own credential store through the opencode CLI
#      (the same store that /connect in the app writes to);
#   5. tells you what to do next.
#
# Safe to run again: an identical config is left alone, and the key stored by
# a previous run of this script is replaced, not duplicated.
#
# The key is never printed, never written to a log, never passed on a command
# line and never put in an environment variable. It is held in memory only as
# long as needed, and sent to the opencode CLI through its standard input.
#
# Compatible with Windows PowerShell 5.1 and PowerShell 7. ASCII only, so that
# Windows PowerShell 5.1 reads it correctly from a file without a BOM.
#
# The whole script is one function, called on the last line, so that
# `irm | iex` never runs a half-downloaded script, and so that `return`
# (not `exit`) ends it without closing the user's PowerShell window.

function Invoke-LlmlabSetup {
    [CmdletBinding()]
    param()

    $ErrorActionPreference = 'Stop'

    # ---- Settings (pin $Ref to a tag or commit before publishing) ----------
    $Ref             = 'main'
    $ConfigUrl       = "https://raw.githubusercontent.com/grzanka/agentic-research-2026-12/$Ref/01-getting-started/config/opencode.json"
    $GatewayModels   = 'https://llmlab.plgrid.pl/api/v1/models'
    $ExpectedBaseUrl = 'https://llmlab.plgrid.pl/api/v1'
    $IntegrationId   = 'plgrid'
    $CredentialLabel = 'llmlab (setup script)'
    $WingetId        = 'Anomaly.OpenCode.Desktop'
    $AppId           = 'ai.opencode.desktop'
    $HelpPage4       = 'part 2b, step 3.2 ("Give the key to opencode")'

    # ---- Output helpers -----------------------------------------------------
    function Say([string]$Text)  { Write-Host $Text }
    function Step([string]$Text) { Write-Host ''; Write-Host "==> $Text" -ForegroundColor Cyan }
    function Ok([string]$Text)   { Write-Host "    OK: $Text" -ForegroundColor Green }
    function Warn([string]$Text) { Write-Host "    WARNING: $Text" -ForegroundColor Yellow }
    function Fail([string]$Text) { Write-Host "    PROBLEM: $Text" -ForegroundColor Red }

    function Ask-YesNo([string]$Question, [bool]$Default) {
        $suffix = if ($Default) { '[Y/n]' } else { '[y/N]' }
        $answer = Read-Host "    $Question $suffix"
        if ([string]::IsNullOrWhiteSpace($answer)) { return $Default }
        return ($answer.Trim().ToLowerInvariant().StartsWith('y'))
    }

    # Plain HTTP GET through .NET, not through Invoke-WebRequest/Invoke-RestMethod:
    # cmdlet parameters (such as an Authorization header) can end up in
    # PowerShell module logging on managed computers; .NET calls do not.
    # Uses the system proxy with the user's Windows credentials.
    function Invoke-HttpGet([string]$Url, [string]$BearerToken) {
        $request = [System.Net.HttpWebRequest]::Create($Url)
        $request.Method = 'GET'
        $request.Accept = 'application/json'
        $request.UserAgent = 'llmlab-setup-script'
        $request.Timeout = 20000
        if ($null -ne $request.Proxy) {
            $request.Proxy.Credentials = [System.Net.CredentialCache]::DefaultNetworkCredentials
        }
        if ($BearerToken) { $request.Headers.Add('Authorization', "Bearer $BearerToken") }
        $response = $null
        try {
            $response = $request.GetResponse()
        } catch {
            # PowerShell wraps .NET exceptions; find the WebException inside.
            $ex = $_.Exception
            while ($null -ne $ex -and -not ($ex -is [System.Net.WebException])) { $ex = $ex.InnerException }
            if ($null -ne $ex -and $null -ne $ex.Response) {
                $response = $ex.Response
            } else {
                $message = if ($null -ne $ex) { $ex.Message } else { $_.Exception.Message }
                return [pscustomobject]@{ Status = 0; Body = ''; Error = $message }
            }
        }
        try {
            $reader = New-Object System.IO.StreamReader($response.GetResponseStream(), [System.Text.Encoding]::UTF8)
            $body = $reader.ReadToEnd()
            $reader.Close()
            return [pscustomobject]@{ Status = [int]$response.StatusCode; Body = $body; Error = '' }
        } finally {
            $response.Close()
        }
    }

    # Runs the opencode CLI without a console prompt. Optional text goes to its
    # standard input. Any occurrence of $Secret in the output is hidden.
    function Invoke-Cli([string]$Cli, [string[]]$Arguments, [string]$StdIn, [string]$Secret) {
        $psi = New-Object System.Diagnostics.ProcessStartInfo
        $psi.FileName = $Cli
        $quoted = foreach ($a in $Arguments) {
            if ($a -match '[\s"]') { '"' + ($a -replace '"', '\"') + '"' } else { $a }
        }
        $psi.Arguments = ($quoted -join ' ')
        $psi.UseShellExecute = $false
        $psi.CreateNoWindow = $true
        $psi.RedirectStandardInput = $true
        $psi.RedirectStandardOutput = $true
        $psi.RedirectStandardError = $true
        $process = [System.Diagnostics.Process]::Start($psi)
        $outTask = $process.StandardOutput.ReadToEndAsync()
        $errTask = $process.StandardError.ReadToEndAsync()
        if ($StdIn) { $process.StandardInput.Write($StdIn) }
        $process.StandardInput.Close()
        if (-not $process.WaitForExit(120000)) {
            try { $process.Kill() } catch { }
            return [pscustomobject]@{ ExitCode = -1; Out = ''; Err = 'timed out after 120 s' }
        }
        $out = $outTask.Result
        $err = $errTask.Result
        if ($Secret) {
            $out = $out.Replace($Secret, '[key hidden]')
            $err = $err.Replace($Secret, '[key hidden]')
        }
        return [pscustomobject]@{ ExitCode = $process.ExitCode; Out = $out; Err = $err.Trim() }
    }

    # Finds the opencode CLI that ships inside the desktop app.
    # 1. the copy the app runs its background service from (exists after the
    #    app was started once): %APPDATA%\ai.opencode.desktop\cli\<version>\
    # 2. the copy in the install folder: <install dir>\resources\
    #    (install dir from the uninstall entry, or the default
    #    %LOCALAPPDATA%\Programs\ai.opencode.desktop)
    # A separately installed terminal `opencode` on PATH is used only as the
    # last resort: its version may differ from the app's.
    function Find-OpencodeCli {
        $staged = Join-Path $env:APPDATA "$AppId\cli"
        if (Test-Path -LiteralPath $staged) {
            $hit = Get-ChildItem -LiteralPath $staged -Recurse -Filter 'opencode-cli.exe' -ErrorAction SilentlyContinue |
                Sort-Object LastWriteTime -Descending | Select-Object -First 1
            if ($hit) { return [pscustomobject]@{ Path = $hit.FullName; Source = 'app (staged copy)' } }
        }
        $installDirs = @()
        $uninstallRoot = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall'
        if (Test-Path $uninstallRoot) {
            Get-ChildItem $uninstallRoot -ErrorAction SilentlyContinue | ForEach-Object {
                $p = Get-ItemProperty -LiteralPath $_.PSPath -ErrorAction SilentlyContinue
                if ($p -and $p.DisplayName -eq 'OpenCode' -and $p.InstallLocation) { $installDirs += $p.InstallLocation }
            }
        }
        $installDirs += (Join-Path $env:LOCALAPPDATA "Programs\$AppId")
        foreach ($dir in $installDirs) {
            $candidate = Join-Path $dir 'resources\opencode-cli.exe'
            if (Test-Path -LiteralPath $candidate) { return [pscustomobject]@{ Path = $candidate; Source = 'app (install folder)' } }
        }
        $onPath = Get-Command opencode -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($onPath) { return [pscustomobject]@{ Path = $onPath.Source; Source = 'terminal opencode on PATH' } }
        return $null
    }

    function New-CredentialId {
        $ms = [DateTimeOffset]::UtcNow.ToUnixTimeMilliseconds()
        $value = ([int64]$ms * 4096 + 1) -band 0xFFFFFFFFFFFF
        $time = ('{0:x}' -f $value).PadLeft(12, '0')
        $chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789'
        $bytes = New-Object byte[] 14
        [System.Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($bytes)
        $tail = -join ($bytes | ForEach-Object { $chars[$_ % 62] })
        return "cred_$time$tail"
    }

    function Get-PlgridConnections([string]$Cli) {
        $r = Invoke-Cli -Cli $Cli -Arguments @('auth', 'list', '--format', 'json')
        if ($r.ExitCode -ne 0) { return $null }
        try { $list = $r.Out | ConvertFrom-Json } catch { return $null }
        $entry = @($list) | Where-Object { $_.id -eq $IntegrationId } | Select-Object -First 1
        # The leading comma keeps an empty list a list (PowerShell would turn it into $null).
        if (-not $entry) { return ,@() }
        return ,@($entry.connections)
    }

    # ======================================================================
    Write-Host ''
    Write-Host 'opencode + llmlab setup for Windows (draft)' -ForegroundColor Cyan
    Write-Host 'Nothing you type as the API key is shown or saved in a log.'

    # ---- 0. Preflight -----------------------------------------------------
    Step 'Checking this computer'
    if ($env:OS -ne 'Windows_NT') {
        Fail 'This script is for Windows. On macOS and Linux follow part 2a.'
        return
    }
    if ($ExecutionContext.SessionState.LanguageMode -ne 'FullLanguage') {
        Fail "PowerShell runs in $($ExecutionContext.SessionState.LanguageMode) mode on this computer (usually set by your IT department)."
        Say  '    The script cannot work in this mode. Follow part 2b, stages 2 and 3, by hand instead.'
        return
    }
    $identity = [System.Security.Principal.WindowsIdentity]::GetCurrent()
    $principal = New-Object System.Security.Principal.WindowsPrincipal($identity)
    if ($principal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator)) {
        Fail 'This PowerShell window runs as administrator.'
        Say  '    Close it and open PowerShell normally (not "Run as administrator"), then run the command again.'
        Say  '    Otherwise opencode would start its background service with administrator rights.'
        return
    }
    # Windows PowerShell 5.1 on older .NET may not offer TLS 1.2 by default.
    try {
        [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor [System.Net.SecurityProtocolType]::Tls12
    } catch { }
    Ok "PowerShell $($PSVersionTable.PSVersion), user $env:USERNAME"

    # ---- 1. The app and its CLI ---------------------------------------------
    Step 'Looking for the opencode desktop app'
    $cli = Find-OpencodeCli
    if (-not $cli) {
        Warn 'The opencode desktop app was not found.'
        $winget = Get-Command winget -ErrorAction SilentlyContinue
        if ($winget -and (Ask-YesNo "Install it now with winget ($WingetId, for your user only)?" $true)) {
            Say '    Installing; this downloads about 300 MB. winget may ask you to accept its terms first.'
            & winget install --id $WingetId --exact --scope user --source winget
            if ($LASTEXITCODE -ne 0) { Warn "winget ended with code $LASTEXITCODE." }
            $cli = Find-OpencodeCli
        }
        if (-not $cli) {
            Warn 'Continuing without the app: the settings file is written, but the key cannot be stored.'
            Say  '    Install the app from https://opencode.ai/ (part 2a, step 1), then run this command again.'
        }
    }
    if ($cli) { Ok "found: $($cli.Source)" }

    $appRunning = Get-Process -Name 'OpenCode' -ErrorAction SilentlyContinue
    if ($appRunning) {
        Warn 'The opencode app is open.'
        Read-Host '    Quit it now (close its window), then press Enter to continue' | Out-Null
    }

    # ---- 2. Settings file ---------------------------------------------------
    Step 'Writing the opencode settings file'
    $configDir  = Join-Path $HOME '.config\opencode'
    $configFile = Join-Path $configDir 'opencode.json'
    $download = Invoke-HttpGet -Url $ConfigUrl
    if ($download.Status -ne 200) {
        Fail "Could not download the settings file (HTTP $($download.Status) $($download.Error))."
        Say  '    Check your internet connection or proxy, then run the command again.'
        return
    }
    $newText = $download.Body
    try { $parsed = $newText | ConvertFrom-Json } catch { $parsed = $null }
    if (-not $parsed -or $parsed.provider.plgrid.options.baseURL -ne $ExpectedBaseUrl) {
        Fail 'The downloaded settings file does not look right; nothing was changed.'
        return
    }
    if (-not (Test-Path -LiteralPath $configDir)) {
        New-Item -ItemType Directory -Path $configDir -Force | Out-Null
    }
    $utf8NoBom = New-Object System.Text.UTF8Encoding($false)
    $writeIt = $true
    if (Test-Path -LiteralPath $configFile) {
        $oldText = [System.IO.File]::ReadAllText($configFile)
        if ($oldText.Trim() -eq $newText.Trim()) {
            $writeIt = $false
            Ok "already up to date: $configFile"
        } else {
            $backup = "$configFile.backup-$(Get-Date -Format 'yyyyMMdd-HHmmss')"
            Copy-Item -LiteralPath $configFile -Destination $backup
            Warn "you already had a different opencode.json. Saved it as: $backup"
            Say  '    If it had your own settings, merge them back by hand later.'
        }
    }
    if ($writeIt) {
        [System.IO.File]::WriteAllText($configFile, $newText, $utf8NoBom)
        Ok "written: $configFile"
    }
    if (Test-Path -LiteralPath (Join-Path $configDir 'opencode.jsonc')) {
        Warn 'there is also an opencode.jsonc in the same folder. opencode reads both; check it does not override llmlab.'
    }

    # ---- 3. API key ---------------------------------------------------------
    Step 'Your llmlab API key'
    Say '    Paste your llmlab API key: it starts with plg-. Use the key the trainers sent you, or one you created at https://llmlab.plgrid.pl.'
    Say '    Paste it with Ctrl+V (or right-click), then press Enter. Nothing appears while you paste: that is normal.'
    $plain = $null
    $gotKey = $false
    for ($attempt = 1; $attempt -le 3 -and -not $gotKey; $attempt++) {
        if ($attempt -gt 1) { Say "    Paste the key again (try $attempt of 3), then press Enter." }
        $secure = Read-Host '    API key' -AsSecureString
        $bstr = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure)
        try {
            $plain = [System.Runtime.InteropServices.Marshal]::PtrToStringBSTR($bstr).Trim()
        } finally {
            [System.Runtime.InteropServices.Marshal]::ZeroFreeBSTR($bstr)
        }
        $secure.Dispose()
        if ($plain.Length -eq 0) {
            Fail 'nothing was pasted. Copy your key (it starts with plg-) and paste it here.'
            $plain = $null
            continue
        }
        if ($plain -cmatch '[^A-Za-z0-9._~+/=-]') {
            Fail 'this is not an API key: it has spaces, quotes or other characters a key does not have. Copy only the key.'
            $plain = $null
            continue
        }
        if (-not $plain.StartsWith('plg-')) {
            Warn "this does not look like an llmlab key: it does not start with plg- (it has $($plain.Length) characters). Testing it anyway."
        }
        Say '    Testing the key with llmlab ...'
        $test = Invoke-HttpGet -Url $GatewayModels -BearerToken $plain
        switch ($test.Status) {
            200 {
                $count = 0
                try { $count = @(($test.Body | ConvertFrom-Json).data).Count } catch { }
                Ok "llmlab accepted the key ($count models available)."
                $gotKey = $true
            }
            401 { Fail 'llmlab rejected the key (401): it is wrong, incomplete, expired or archived. Copy it again.'; $plain = $null }
            403 { Fail 'llmlab did not receive a key (403). Paste it again.'; $plain = $null }
            0   { Fail "could not reach llmlab: $($test.Error)"; Say '    Check your internet connection or proxy.'; $plain = $null }
            default { Fail "unexpected answer from llmlab (HTTP $($test.Status)). Try again later."; $plain = $null }
        }
    }
    if (-not $gotKey) { Fail 'no working API key after 3 tries. The key was not stored.' }

    # ---- 4. Store the key ---------------------------------------------------
    $stored = $false
    if ($gotKey -and $cli) {
        Step 'Saving the key in opencode'
        # Restart the background service so it reads the new settings file.
        $r = Invoke-Cli -Cli $cli.Path -Arguments @('service', 'restart')
        if ($r.ExitCode -ne 0) { Warn "could not restart the opencode service: $($r.Err)" }

        $connections = Get-PlgridConnections -Cli $cli.Path
        if ($null -eq $connections) {
            Fail 'the opencode CLI did not answer (auth list failed).'
        } else {
            # Remove the key a previous run of this script stored, so runs do not pile up.
            foreach ($c in @($connections)) {
                if ($c.type -eq 'credential' -and $c.label -eq $CredentialLabel) {
                    [void](Invoke-Cli -Cli $cli.Path -Arguments @('auth', 'logout', $IntegrationId, $c.id))
                }
            }
            $id = New-CredentialId
            $entry = [ordered]@{
                id            = $id
                integrationID = $IntegrationId
                label         = $CredentialLabel
                active        = $true
                value         = [ordered]@{ type = 'key'; key = $plain }
            }
            $json = ConvertTo-Json -InputObject @($entry) -Depth 5 -Compress
            $r = Invoke-Cli -Cli $cli.Path -Arguments @('auth', 'import') -StdIn $json -Secret $plain
            $json = $null
            if ($r.ExitCode -ne 0) {
                Fail "opencode could not store the key: $($r.Err)"
            } else {
                # Make it the active key even if another one was pasted with /connect before.
                [void](Invoke-Cli -Cli $cli.Path -Arguments @('auth', 'switch', $IntegrationId, $id))
                $after = Get-PlgridConnections -Cli $cli.Path
                if (@($after) | Where-Object { $_.type -eq 'credential' -and $_.id -eq $id }) {
                    Ok "stored as '$CredentialLabel' in opencode's credential store."
                    $stored = $true
                } else {
                    Fail 'opencode did not list the stored key afterwards.'
                }
            }
        }
    }
    $plain = $null

    # ---- 5. Next steps ------------------------------------------------------
    Step 'Done'
    if ($stored) {
        Say '    Start opencode from the Start menu (Windows key, type opencode, Enter).'
        Say '    Under the text box choose PLGrid Forge (Cyfronet) / DeepSeek V4.1 Flash (PLGrid),'
        Say '    type hi and press Enter. You should get a short answer within seconds.'
    } elseif ($gotKey) {
        Warn 'your key works, but this script could not store it in opencode.'
        Say  "    Start opencode and paste the key with /connect, as on $HelpPage4."
    } else {
        Say  '    The settings file is in place. The key was not stored.'
        Say  "    Start opencode and paste your key with /connect, as on $HelpPage4."
    }
    if ([Environment]::GetEnvironmentVariable('PLGRID_API_KEY', 'User')) {
        Say '    Note: the environment variable PLGRID_API_KEY is also set for your user (part 6).'
        Say '    A key stored in opencode takes precedence over it.'
    }
    Write-Host ''
}

Invoke-LlmlabSetup
