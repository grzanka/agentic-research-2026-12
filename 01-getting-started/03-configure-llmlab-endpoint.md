# 3. Configure opencode for llmlab, part 1: the address

opencode must know where llmlab is and which models it has. The app has no
screen for this. Instead, you download a small ready-made settings file,
`opencode.json`, into opencode's settings folder. You do not need Git.

## On Windows and Linux: one command instead of pages 3 and 4

On Windows and Linux, one command does this page and step 2 of
[page 4](04-configure-llmlab-api-key.md) for you. It writes the settings
file, asks for your API key, tests it with llmlab and stores it in opencode.

You need:

- the opencode app installed and started once ([page 2](02-install-opencode.md));
- your API key from the trainers ([page 4, step 1](04-configure-llmlab-api-key.md#step-1-get-your-api-key)).

### Windows

Quit opencode first: right-click its icon in the taskbar and choose **Close
window**. Then press the **Windows** key, type `PowerShell` and press
**Enter**. Do not choose *Run as administrator*.

Paste this command and press **Enter** (PowerShell):

```powershell
irm https://raw.githubusercontent.com/grzanka/agentic-research-2026-12/main/01-getting-started/scripts/setup-windows.ps1 | iex
```

When it asks for your key, paste it (**Ctrl+V** or right-click) and press
**Enter**. Nothing appears while you paste; that is normal.

### macOS

There is no script for macOS yet. Follow the steps
[by hand](#by-hand-on-any-system) below, then page 4.

### Linux

Quit opencode first: close its window. Then open a terminal (on Ubuntu press
**Ctrl+Alt+T**). Do not use `sudo`.

Paste this command and press **Enter** (bash):

```bash
curl -fsSL https://raw.githubusercontent.com/grzanka/agentic-research-2026-12/main/01-getting-started/scripts/setup-linux.sh | bash
```

When it asks for your key, paste it (**Ctrl+Shift+V**, or right-click and
**Paste**) and press **Enter**. Nothing appears while you paste; that is
normal.

Using the AppImage? Start it once and close it before you run the command:
the script finds opencode's command-line program in the folder the app
creates at its first start.

### Expected result

Windows and Linux: a few steps marked `==>`, green `OK:` lines, and at the end
`==> Done` with the next steps.

<!-- TODO screenshot: the Windows script run in PowerShell, ending with ==> Done (and the same on Linux) -->

Start opencode. Under the text box you see **PLGrid Forge (Cyfronet) /
DeepSeek V4.1 Flash (PLGrid)**, already selected:

<img src="images/03-endpoint-1-configured.png" alt="opencode window on Linux after the setup script: the text box with Build and PLGrid Forge (Cyfronet) / DeepSeek V4.1 Flash (PLGrid) selected, Default Project below" width="700">

Then go to
[page 4, step 3](04-configure-llmlab-api-key.md#step-3-check-that-it-works) to
check that it works.

If you see a red `PROBLEM:` line, an error about scripts being disabled, or a
warning from your antivirus (common on laptops managed by your institution),
do the steps below by hand instead. They give the same result.

<details>
<summary>Explain: what the command does, and how to read it first</summary>

The command downloads a script from this repository and runs it:
[`setup-windows.ps1`](scripts/setup-windows.ps1) on Windows (`irm` downloads
it, `iex` runs it), [`setup-linux.sh`](scripts/setup-linux.sh) on Linux
(`curl` downloads it, `bash` runs it). Both scripts do the same:

1. check that they run as your normal user, not as administrator or root;
2. find the opencode app; on Windows, if it is missing, the script offers to
   install it with winget and asks first;
3. write `opencode.json` into your settings folder; an existing, different
   file is kept as a dated backup;
4. ask for your key without showing it, and test it with llmlab (three tries);
5. store the key in opencode with the command-line program that comes with the
   app, the same place where pasting the key in the app (page 4, step 2) puts
   it. The key never appears on screen, in a log or in an environment variable.

Running a script straight from the internet means trusting its author. The
habit is the same as with an agent's commands: read before you run.

**Windows** (PowerShell). Download the script:

```powershell
curl.exe -fLo setup-windows.ps1 https://raw.githubusercontent.com/grzanka/agentic-research-2026-12/main/01-getting-started/scripts/setup-windows.ps1
```

Read it:

```powershell
notepad setup-windows.ps1
```

Run it:

```powershell
powershell -ExecutionPolicy Bypass -File .\setup-windows.ps1
```

**Linux** (bash). Download the script:

```bash
curl -fLO https://raw.githubusercontent.com/grzanka/agentic-research-2026-12/main/01-getting-started/scripts/setup-linux.sh
```

Read it (press **q** to leave):

```bash
less setup-linux.sh
```

Run it:

```bash
bash setup-linux.sh
```

</details>

## By hand, on any system

> [!TIP]
> Have Git installed? You can use the
> [PLGrid plugin](08-plgrid-plugin.md) instead of this page. It fetches the
> list of llmlab models by itself, so new models show up without a new file.

At the end of this page, llmlab shows up in opencode, but does not work yet:
it still needs your API key ([part 2](04-configure-llmlab-api-key.md)).

Close opencode before you start (on macOS: **Cmd+Q**, closing the window is
not enough).

opencode reads its global settings from the same place on every system:
`~/.config/opencode/opencode.json`, where `~` is your home folder.

| System | Settings file |
|---|---|
| Windows | `C:\Users\yourname\.config\opencode\opencode.json` |
| macOS | `/Users/yourname/.config/opencode/opencode.json` |
| Linux | `/home/yourname/.config/opencode/opencode.json` |

## Step 1. Open a terminal

| System | How to open it | Shell |
|---|---|---|
| Windows | Press the **Windows** key, type `PowerShell` (or `Terminal`), press **Enter** | PowerShell |
| macOS | Press **Cmd+Space**, type `Terminal`, press **Enter** | zsh |
| Linux | Your usual terminal; on Ubuntu press **Ctrl+Alt+T** | bash |

<details>
<summary>Explain: what is a terminal?</summary>

A terminal is a window where you control the computer by typing instead of
clicking. You type one command, press **Enter**, and the computer runs it and
prints the result. A blinking cursor means it waits for the next command.

The program inside the terminal that reads your commands is called a *shell*.
Windows uses PowerShell, macOS uses zsh, most Linux systems use bash. The
commands on this page are written for these shells, so pick the block labelled
with your system.

To paste a command: in PowerShell and Windows Terminal, right-click or press
**Ctrl+V**; in the macOS Terminal, press **Cmd+V**; in most Linux terminals,
press **Ctrl+Shift+V**.

</details>

## Step 2. Create the folder

On a new computer the folder `.config/opencode` does not exist yet, and the
download in step 3 does not create it. Create it first.

**Windows** (PowerShell):

```powershell
mkdir -Force "$HOME\.config\opencode"
```

**macOS** (Terminal, zsh):

```bash
mkdir -p ~/.config/opencode
```

**Linux** (bash):

```bash
mkdir -p ~/.config/opencode
```

Expected result:

- **Windows:** a short table that lists the folder `opencode` (with your own
  user name and date).
- **macOS and Linux:** no output, the cursor just returns. That means it worked.

<img src="images/03-endpoint-2-mkdir.png" alt="Windows PowerShell after the mkdir command, showing the new opencode folder (Windows only)" width="700">

*Screenshot: Windows (PowerShell).*

<!-- TODO screenshot: macOS Terminal (zsh) after mkdir -p ~/.config/opencode, showing no output -->

<details>
<summary>Explain: what do <code>$HOME</code>, <code>~</code>, <code>-Force</code> and <code>-p</code> mean?</summary>

- `$HOME` (PowerShell) and `~` (zsh, bash) both mean your home folder, for
  example `C:\Users\yourname`, `/Users/yourname` or `/home/yourname`.
- `-Force` (PowerShell) and `-p` (zsh, bash): create the folder, and do not
  complain if it already exists. `-p` also creates `.config` if it is missing.

</details>

## Step 3. Download the settings file

**Windows** (PowerShell):

```powershell
curl.exe -fLo "$HOME\.config\opencode\opencode.json" https://raw.githubusercontent.com/grzanka/agentic-research-2026-12/main/01-getting-started/config/opencode.json
```

Type `curl.exe`, not `curl`: in Windows PowerShell, `curl` is a different
command. `curl.exe` is part of Windows 10 (since 2018) and Windows 11.

**macOS** (Terminal, zsh):

```bash
curl -fLo ~/.config/opencode/opencode.json https://raw.githubusercontent.com/grzanka/agentic-research-2026-12/main/01-getting-started/config/opencode.json
```

**Linux** (bash):

```bash
curl -fLo ~/.config/opencode/opencode.json https://raw.githubusercontent.com/grzanka/agentic-research-2026-12/main/01-getting-started/config/opencode.json
```

Expected result, on all three systems: a small progress table. The first
column of the last line is `100` (100% downloaded). The other numbers may
differ.

<img src="images/03-endpoint-3-download.png" alt="Windows PowerShell after the download: progress table ending with 100 (Windows only)" width="700">

*Screenshot: Windows (PowerShell). On macOS and Linux the table looks the same.*

<!-- TODO screenshot: macOS Terminal (zsh) after the curl download, progress table ending with 100 -->

> [!WARNING]
> If you already had your own `opencode.json` in that folder, this command
> replaces it. Most participants do not have one. If you do, merge the
> `provider` section from [config/opencode.json](config/opencode.json) into your
> file by hand instead.

<details>
<summary>Explain: what does <code>-fLo</code> mean?</summary>

- `-f` (fail): if the server answers with an error, stop and say so, instead of
  saving the error page as your settings file.
- `-L` (location): follow a redirect if the server sends one.
- `-o` (output): save to this file instead of printing it on the screen.

</details>

<details>
<summary>Errors and fixes</summary>

All systems:

- *Failed to open the file ... No such file or directory*, or *curl: (23)*: the
  folder does not exist, or the path has a typo. Run step 2, then download
  again.
- *Could not resolve host*, or a timeout: check your internet connection.
- *The requested URL returned error: 404*: the address was not copied in full.
  Copy the whole block again.

**Windows:**

- *curl.exe is not recognized*: your Windows is older than 2018. Use the
  PowerShell download command instead. It works on every Windows:

  ```powershell
  Invoke-WebRequest -Uri "https://raw.githubusercontent.com/grzanka/agentic-research-2026-12/main/01-getting-started/config/opencode.json" -OutFile "$HOME\.config\opencode\opencode.json"
  ```

  Expected result: no output, the cursor just returns.

- Downloaded with a web browser instead? Open the address above, press
  **Ctrl+S**, and save it as `opencode.json` in
  `C:\Users\yourname\.config\opencode`. Set *Save as type* to **All files**,
  otherwise Windows may name it `opencode.json.txt`, and opencode will not find
  it. File Explorer hides known extensions by default, so the file may *look*
  like `opencode.json` even when it is not; step 4 tells you for sure.

**macOS:**

- `curl` is part of macOS, so it is always there. The settings folder is
  hidden in the Finder because its name starts with a dot; press
  **Cmd+Shift+.** in a Finder window to show hidden folders if you want to
  look at it.

**Linux:**

- *curl: command not found* (some minimal installs): install curl, then run
  the download again. On Ubuntu and Debian:

  ```bash
  sudo apt install curl
  ```

  On Fedora:

  ```bash
  sudo dnf install curl
  ```

  Or use `wget`, which many systems have instead:

  ```bash
  wget -O ~/.config/opencode/opencode.json https://raw.githubusercontent.com/grzanka/agentic-research-2026-12/main/01-getting-started/config/opencode.json
  ```

</details>

## Step 4. Check the file

Show the content of the file on the screen.

**Windows** (PowerShell):

```powershell
Get-Content "$HOME\.config\opencode\opencode.json"
```

**macOS** (Terminal, zsh):

```bash
cat ~/.config/opencode/opencode.json
```

**Linux** (bash):

```bash
cat ~/.config/opencode/opencode.json
```

Expected result, on all three systems: the settings text. Look for the llmlab
address `https://llmlab.plgrid.pl/api/v1` and the two model names.

<img src="images/03-endpoint-4-check-file.png" alt="Windows PowerShell showing the content of opencode.json (Windows only)" width="700">

*Screenshot: Windows (PowerShell). On macOS and Linux the text is the same.*

<!-- TODO screenshot: macOS Terminal (zsh) showing the output of cat ~/.config/opencode/opencode.json -->

If you get *Cannot find path* (Windows) or *No such file or directory* (macOS,
Linux), the file is not there under this exact name. Repeat steps 2 and 3. On
Windows, if you saved it with a browser, check that it is not called
`opencode.json.txt`.

<details>
<summary>Explain: what is in the file?</summary>

The file [config/opencode.json](config/opencode.json) tells opencode:

- the address of llmlab: `https://llmlab.plgrid.pl/api/v1`;
- two models, with their limits (how much text each can read and write at once):
  `deepseek-ai/DeepSeek-V4.1-Flash` as the default, and `google/gemma-4-31B`
  as a fallback;
- to use Gemma for the short session titles, so no text goes to opencode's
  free models;
- that the API key comes separately: you paste it in the opencode app in
  [part 2](04-configure-llmlab-api-key.md). The key itself is never written in
  this file.

</details>

## Step 5. Check that opencode sees llmlab

Start opencode the way you did on the previous page:

| System | How to start opencode |
|---|---|
| Windows | Press the **Windows** key, type `opencode`, press **Enter** |
| macOS | Press **Cmd+Space**, type `opencode`, press **Enter** (or open it from Launchpad) |
| Linux | Open it from the application menu |

If it was already open, quit it completely first (on macOS: **Cmd+Q**), so that
it reads the new settings.

Under the text box you still see a free model (in the screenshot below
*Nemotron 3.5 Lightning Free*; yours may differ, for example *Big Pickle*).
That is expected: opencode keeps a free model until it has your key.

Click the model name. The model list opens. The tooltip shows a keyboard
shortcut for this: **Ctrl+'** on Windows and Linux, **Cmd+'** on macOS.

<img src="images/03-endpoint-5a-model-button.png" alt="The model name under the text box, with the tooltip &quot;Choose model&quot; (screenshot from Windows)" width="500">

In the search box at the top of the list, type `plgr`.

Expected result: a group **PLGrid Forge (Cyfronet)** with two models,
**DeepSeek V4.1 Flash (PLGrid)** and **Gemma 4 31B (PLGrid)**. This means
opencode has read the settings file. The word *Default* on the highlighted row
is a button; you can ignore it.

<img src="images/03-endpoint-5b-search-plgr.png" alt="Model list searched for &quot;plgr&quot;: the PLGrid Forge group with DeepSeek and Gemma" width="700">

If the search finds nothing, opencode did not read the file. Repeat step 4, then
quit opencode completely and start it again.

Press **Esc** to close the list. Do not chat yet: first get your API key on the
next page.

### Two models called DeepSeek

If you type `deep` instead, you see two DeepSeek models in two groups:

<img src="images/03-endpoint-5c-search-deep.png" alt="Model list searched for &quot;deep&quot;: DeepSeek V4.1 Flash Free under OpenCode, and DeepSeek V4.1 Flash (PLGrid) under PLGrid Forge" width="700">

| In the list | Group | Who runs it | Use it in this training? |
|---|---|---|---|
| DeepSeek V4.1 Flash **Free** | OpenCode | opencode's free service, outside PLGrid | **No** |
| DeepSeek V4.1 Flash **(PLGrid)** | PLGrid Forge (Cyfronet) | llmlab, on PLGrid computers, paid by the grant behind your key | **Yes** |

It is the same model, run by two different services. Your text goes to the one
you pick. Always check the group name, and pick the one with **(PLGrid)**.

### If you start chatting too early

If you pick a PLGrid model and send a message before part 2, opencode shows a
red **Not authenticated**:

<img src="images/03-endpoint-5d-not-authenticated.png" alt="opencode conversation: the message &quot;hi&quot; and the red error &quot;Not authenticated&quot;, with PLGrid Forge / DeepSeek V4.1 Flash (PLGrid) selected" width="700">

Nothing is broken and no credits are used: llmlab refused the message because
opencode has no key yet. Do part 2, then send the message again.

If you chat with the free model that is selected at the start, it answers, but
your text goes to opencode's free service, not to PLGrid. Do not paste your
research data there.

---

← Previous: [2. Install the opencode app](02-install-opencode.md) · [Overview](README.md) · Next: [4. Configure opencode for llmlab, part 2: the API key →](04-configure-llmlab-api-key.md)
