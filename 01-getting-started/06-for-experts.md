# 6. For experts: other ways to set up

Background and alternatives to the main path, for participants who use a
terminal every day. If you followed part 2, you do not need anything here.

The facts on this page are for opencode 2 (the version on <https://opencode.ai/>
in December 2026).

## Where opencode keeps your settings and key

The settings and the key are kept in different files. opencode uses the same
Linux-style folders on all three systems, also on macOS (not
`~/Library/Application Support`) and on Windows (not `AppData`). `yourname`
stands for your user name.

| | Settings: llmlab address and models | Your API key (and your saved sessions) |
|---|---|---|
| Created in | [Part 2b, stage 2](02-setup-opencode-llmlab_b.md#stage-2-tell-opencode-where-llmlab-is) | [Part 2b, step 3.2](02-setup-opencode-llmlab_b.md#32-give-the-key-to-opencode), or the script of [part 2a](02-setup-opencode-llmlab_a.md) |
| Windows | `C:\Users\yourname\.config\opencode\opencode.json` | `C:\Users\yourname\.local\share\opencode\opencode.db` |
| macOS | `~/.config/opencode/opencode.json` | `~/.local/share/opencode/opencode.db` |
| Linux | `~/.config/opencode/opencode.json` | `~/.local/share/opencode/opencode.db` |

- The settings file may also be called `opencode.jsonc` (JSON with comments).
- `opencode.db` is an SQLite database. Older opencode versions kept the key in
  `auth.json` in the same folder; opencode 2 copies it into the database once
  and then ignores that file.
- On Linux, `XDG_CONFIG_HOME` and `XDG_DATA_HOME` move these folders, if you
  have set them. The terminal version prints the real path of the database with
  `opencode debug paths db`.

The settings file has no secrets in it. The key is stored as plain text in the
database, so do not share the `.local` folder or send its files to anyone. Do
not edit the database by hand: change the key in the app with `/connect`.

To open the settings folder in your file manager:

- **Windows:** press **Windows+R**, paste the line below, and press **Enter**.

  ```text
  %USERPROFILE%\.config\opencode
  ```

- **macOS:** in Terminal:

  ```bash
  open ~/.config/opencode
  ```

- **Linux:** in a terminal:

  ```bash
  xdg-open ~/.config/opencode
  ```

<details>
<summary>Explain: why you do not see these folders</summary>

Folder names that start with a dot are the Linux and macOS way of marking hidden
folders. On macOS, press **Cmd+Shift+.** in the Finder to show them; on Linux,
press **Ctrl+H** in most file managers, or list them with `ls -a`. On Windows
they are not hidden, but File Explorer opens on *This PC*, *Desktop* or
*Documents*, and these folders sit one level up, directly in your user folder.

</details>

<details>
<summary>Remove everything</summary>

Quit opencode first. Its background service can keep running after you close
the window, so restart your computer (or, with the terminal version, run
`opencode service stop`) and do not start opencode again. Then delete these
folders. The `share` folder also holds your saved opencode sessions, so they
are gone too.

| | Folders to delete |
|---|---|
| Windows | `C:\Users\yourname\.config\opencode`, `C:\Users\yourname\.local\share\opencode`, `C:\Users\yourname\.local\state\opencode`, `C:\Users\yourname\.cache\opencode` |
| macOS | `~/.config/opencode`, `~/.local/share/opencode`, `~/.local/state/opencode`, `~/.cache/opencode` |
| Linux | `~/.config/opencode`, `~/.local/share/opencode`, `~/.local/state/opencode`, `~/.cache/opencode` |

The desktop app also keeps its window layout in its own folder:
`%APPDATA%\ai.opencode.desktop` on Windows,
`~/Library/Application Support/ai.opencode.desktop` on macOS, and
`~/.config/ai.opencode.desktop` on Linux.

Then archive the key in llmlab
([part 2b, step 3.1f](02-setup-opencode-llmlab_b.md#31f-your-keys-in-the-list)).

</details>

## Give opencode the key as an environment variable

Instead of pasting the key in the app
([part 2b, step 3.2](02-setup-opencode-llmlab_b.md#32-give-the-key-to-opencode)),
you can store it in the environment variable `PLGRID_API_KEY`. The settings file
from [part 2](02-setup-opencode-llmlab_b.md#stage-2-tell-opencode-where-llmlab-is) tells opencode to look there
(`"env": ["PLGRID_API_KEY"]`). This is handy for scripts, the terminal version
of opencode, and cluster or remote machines where you do not run the app.

Two things to know first:

- **A key pasted in the app wins.** If you already connected PLGrid Forge with
  `/connect`, opencode uses that key and ignores the variable.
- **opencode reads the variable when its background service starts.** Both the
  app and the terminal version talk to one shared opencode service that runs in
  the background, and by default it keeps running after you close the app
  window. A variable you set later is seen only after the service restarts: the
  simplest way is to restart your computer (or sign out and in again).

In the commands below, replace `paste-your-key-here` with your key and keep the
quotes.

<details>
<summary>Explain: environment variables</summary>

An environment variable is a named value that every program receives from the
program that started it: from your terminal, or from the desktop when you click
an icon. A variable set in one terminal window exists only in that window and in
the programs started from it. To make it permanent, you save it in a place that
is read at every start: the Windows user settings (`setx`), or your shell's
start-up file on macOS (`~/.zshrc`) and Linux (`~/.bashrc`).

</details>

### Windows (PowerShell)

Save the variable for your Windows user account:

```powershell
setx PLGRID_API_KEY "paste-your-key-here"
```

Expected result: `SUCCESS: Specified value was saved.` Programs started from
now on can read it; programs and PowerShell windows already open cannot. Open a
new PowerShell window to use it there.

For the current PowerShell window only (nothing is saved):

```powershell
$env:PLGRID_API_KEY = "paste-your-key-here"
```

To remove the saved variable again:

```powershell
[Environment]::SetEnvironmentVariable("PLGRID_API_KEY", $null, "User")
```

### macOS (zsh)

Add the variable to `~/.zshrc`, the file that zsh reads when a new Terminal
window opens. Run this once; running it twice adds the line twice:

```bash
echo 'export PLGRID_API_KEY="paste-your-key-here"' >> ~/.zshrc
```

Open a new Terminal window, then check that the variable is set:

```bash
echo $PLGRID_API_KEY
```

Expected result: your key. An empty line means the variable is not set in this
window.

For the current Terminal window only, without saving it:

```bash
export PLGRID_API_KEY="paste-your-key-here"
```

To remove it, delete the `export PLGRID_API_KEY=` line from `~/.zshrc` in a
text editor:

```bash
open -e ~/.zshrc
```

### Linux (bash)

Add the variable to `~/.bashrc`. Run this once; running it twice adds the line
twice:

```bash
echo 'export PLGRID_API_KEY="paste-your-key-here"' >> ~/.bashrc
```

Open a new terminal, then check that the variable is set:

```bash
echo $PLGRID_API_KEY
```

Expected result: your key. An empty line means the variable is not set in this
terminal. If you use another shell (zsh, fish), use its start-up file instead.

For the current terminal only, without saving it:

```bash
export PLGRID_API_KEY="paste-your-key-here"
```

To remove it, delete the `export PLGRID_API_KEY=` line from `~/.bashrc` in a
text editor.

### Does the desktop app see the variable?

- **macOS and Linux:** yes. When the app starts, it asks your login shell for
  its variables, so a variable in `~/.zshrc` or `~/.bashrc` reaches the app even
  when you start it from the Dock, Launchpad or the application menu.
- **Windows:** yes, for a variable saved with `setx`. A variable set with
  `$env:` exists only in its PowerShell window and does not reach the app.

If opencode still answers *Unauthorized* or *Not authenticated*, the background
service is still running with the old environment: restart your computer, or,
with the terminal version, run this in a new terminal window (one where the
variable is set):

```bash
opencode service restart
```

The terminal version can also show where the key comes from. In its list,
type `environment` means the variable:

```bash
opencode auth list
```

The key is stored as plain text: in the Windows registry, or in your shell file
on macOS and Linux, just like in opencode's own database. Do not put it in a
project folder, in `opencode.json`, or in a repository (a folder tracked by Git).

## Test the key without opencode

This asks llmlab directly for the list of models your key can use. It works
without opencode. First set `PLGRID_API_KEY` in the current window (see above),
or open a new window after `setx` or editing your shell file.

Windows (PowerShell):

```powershell
curl.exe -H "Authorization: Bearer $env:PLGRID_API_KEY" https://llmlab.plgrid.pl/api/v1/models
```

Use `curl.exe`, not `curl`. In Windows PowerShell, `curl` is a different
command.

macOS (zsh) and Linux (bash):

```bash
curl -H "Authorization: Bearer $PLGRID_API_KEY" https://llmlab.plgrid.pl/api/v1/models
```

Expected result: a block of JSON text with model names. An error saying
`401` or `Unauthorized` means the key is wrong, expired or archived. If the
answer complains about a missing key, the variable is not set in this window.

<details>
<summary>Going further: send one message to a model</summary>

The model list shows that the key is valid. To check that the grant behind your key can also
use a model, send it one short message. This uses a few of your credits.

Windows (PowerShell):

```powershell
Invoke-RestMethod -Uri https://llmlab.plgrid.pl/api/v1/chat/completions -Method Post -Headers @{Authorization = "Bearer $env:PLGRID_API_KEY"} -ContentType "application/json" -Body '{"model":"google/gemma-4-31B","messages":[{"role":"user","content":"Say hi"}]}'
```

macOS (zsh) and Linux (bash):

```bash
curl https://llmlab.plgrid.pl/api/v1/chat/completions -H "Authorization: Bearer $PLGRID_API_KEY" -H "Content-Type: application/json" -d '{"model":"google/gemma-4-31B","messages":[{"role":"user","content":"Say hi"}]}'
```

Expected result: a JSON answer with a `choices` field that holds the model's
reply. Replace `google/gemma-4-31B` with `deepseek-ai/DeepSeek-V4.1-Flash` to
test DeepSeek. *not available for grant* means the grant behind your key cannot use that model.

</details>

## The terminal version of opencode

The terminal version is the `opencode` command. It uses the same settings file,
the same key and the same background service as the app: a key you pasted in
the app works in the terminal too, and your sessions show up in both. It is
handy for scripts and for working over SSH.

Install it with one of the methods from the
[official install page](https://opencode.ai/docs/):

| System | Options |
|---|---|
| Windows | `npm install -g @opencode/cli` (needs [Node.js](https://nodejs.org/)), or the standalone CLI `.zip` for Windows from <https://opencode.ai/docs/>. Windows package managers (winget, Scoop, Chocolatey) are not supported. In WSL, use the Linux options. |
| macOS | **Install CLI…** in the app's menu (the menu with the app's name, next to the Apple menu), or `brew install anomalyco/tap/opencode-v2`, or the install script below. |
| Linux | The install script below, `brew install anomalyco/tap/opencode-v2`, `npm install -g @opencode/cli`, or on Arch `paru -S opencode-beta`. |

The install script (macOS and Linux) puts opencode in `~/.opencode/bin` and
adds that folder to your `PATH` in `~/.zshrc` or `~/.bashrc`:

```bash
curl -fsSL https://opencode.ai/v2/install | bash
```

Open a new terminal window, then check the installation:

```bash
opencode --version
```

Expected result: a version number. *command not found* (or *not recognized* in
PowerShell) means the install folder is not in your `PATH` yet: open a new
terminal window and try again.

Start it in a project folder:

```bash
opencode
```

Or send one prompt without the full-screen interface, for example in a script:

```bash
opencode run "summarise data.csv"
```

---

← Previous: [5. Optional: opencode and Claude Code](05-opencode-vs-claude-code.md) · [Overview](README.md) · Next: [7. Optional: the PLGrid plugin →](07-plgrid-plugin.md)
