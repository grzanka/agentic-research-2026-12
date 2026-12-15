# 2a. Set up opencode and llmlab: the quick way

Three steps: install the opencode app, connect it to llmlab with one command,
and check that it answers.

Prefer to see every click explained, with screenshots? Follow
[2b. Step by step](02-setup-opencode-llmlab_b.md) instead. Both pages give the
same result: do one of them.

You need:

- your **API key** from the trainers: a secret string that starts with `plg-`
  ([what it is](02-setup-opencode-llmlab_b.md#an-api-key-never-your-password));
- about 350 MB of free disk space.

## Step 1. Install the app

Go to <https://opencode.ai/>. Under the **Desktop** card, click the small arrow
right of **Download for …** and pick your row:

| Your computer | Row to choose |
|---|---|
| **Windows** (Intel or AMD; Snapdragon: ARM64) | **Windows (x64)** |
| **macOS** with an M1, M2, M3… chip (Intel Mac: Intel) | **macOS (Apple Silicon)** |
| **Linux:** Ubuntu, Debian, Mint | **Linux (.deb, x64)** |
| **Linux:** Fedora, RHEL, openSUSE | **Linux (.rpm, x64)** |
| **Linux:** other, or no root access | **Linux (AppImage, x64)** |

> [!WARNING]
> Do not use the **Terminal** card or the commands it shows. They install the
> terminal version; we use the **desktop** app.

Then install it:

- **Windows:** double-click the downloaded `.exe`. It installs without questions
  and opens the app.
- **macOS:** open the `.dmg`, drag **OpenCode** onto *Applications*, start it
  (**Cmd+Space**, `OpenCode`), and click **Open** when macOS asks.
- **Linux:** open a terminal (**Ctrl+Alt+T**) in the folder with the file
  (`~/Downloads`, or its translation such as `~/Pobrane`), then run one of the
  commands below (bash).

.deb:

```bash
sudo apt install ./opencode-desktop-linux-amd64.deb
```

.rpm:

```bash
sudo dnf install ./opencode-desktop-linux-x86_64.rpm
```

AppImage, first make it executable:

```bash
chmod +x opencode-desktop-linux-x86_64.AppImage
```

then start it:

```bash
./opencode-desktop-linux-x86_64.AppImage
```

A last line from apt that starts with `N: Download is performed unsandboxed as
root` is harmless. Start the .deb or .rpm app from the application menu:
search for `OpenCode`.

Expected result: the opencode window with a large **opencode** logo and a text
box *Ask anything…*. Then **close the app** (macOS: **Cmd+Q**): the next step
must run while it is closed.

Something went wrong (SmartScreen, a blocked file, a missing library)? See
[2b, step 1.2](02-setup-opencode-llmlab_b.md#12-install-and-start-it).

## Step 2. Connect it to llmlab

### Windows

Press the **Windows** key, type `PowerShell`, press **Enter** (not as
administrator).

> [!WARNING]
> Do **not** open **Command Prompt** (`cmd`), the old terminal of Windows.
> The command below works only in PowerShell. Check the start of the line
> where you type: PowerShell shows `PS C:\Users\yourname>`, Command Prompt
> shows `C:\Users\yourname>` without `PS`.

Paste this command and press **Enter** (PowerShell):

```powershell
irm https://raw.githubusercontent.com/grzanka/agentic-research-2026-12/main/01-getting-started/scripts/setup-windows.ps1 | iex
```

When it asks for your key, paste it (**Ctrl+V** or right-click) and press
**Enter**. Nothing appears while you paste; that is normal.

### macOS

There is no script for macOS yet: two commands and one window in the app.
Open Terminal (**Cmd+Space**, `Terminal`). Create the settings folder (zsh):

```bash
mkdir -p ~/.config/opencode
```

Download the settings file into it:

```bash
curl -fLo ~/.config/opencode/opencode.json https://raw.githubusercontent.com/grzanka/agentic-research-2026-12/main/01-getting-started/config/opencode.json
```

Expected result: a small progress table whose last line starts with `100`.
Now start opencode, type `/connect` in the text box and press **Return**. Search
for `cyfron`, click **PLGrid Forge (Cyfronet)**, paste your key, click
**Continue** twice. The same window, with pictures:
[2b, step 3.2](02-setup-opencode-llmlab_b.md#32-give-the-key-to-opencode).

### Linux

Open a terminal (**Ctrl+Alt+T**). Do not use `sudo`. Paste this command and
press **Enter** (bash):

```bash
curl -fsSL https://raw.githubusercontent.com/grzanka/agentic-research-2026-12/main/01-getting-started/scripts/setup-linux.sh | bash
```

When it asks for your key, paste it (**Ctrl+Shift+V**) and press **Enter**.
Nothing appears while you paste; that is normal.

### Expected result

Windows and Linux: a few steps marked `==>`, green `OK:` lines, and at the end
`==> Done` with the next steps.

<!-- TODO screenshot: the Windows script run in PowerShell, ending with ==> Done (and the same on Linux) -->

*'irm' is not recognized as an internal or external command*? You are in
Command Prompt, not PowerShell. Close it, open PowerShell as above, and paste
the command again.

A red `PROBLEM:` line, *running scripts is disabled*, or a warning from your
antivirus (common on laptops managed by your institution)? Do stages 2 and 3 of
[2b](02-setup-opencode-llmlab_b.md#stage-2-tell-opencode-where-llmlab-is) by
hand instead. They give the same result.

<details>
<summary>Explain: what the command does, and how to read it first</summary>

The command downloads a script from this repository and runs it:
[`setup-windows.ps1`](scripts/setup-windows.ps1) on Windows (`irm` downloads
it, `iex` runs it), [`setup-linux.sh`](scripts/setup-linux.sh) on Linux
(`curl` downloads it, `bash` runs it). Both scripts do the same:

1. check that they run as your normal user, not as administrator or root;
2. find the opencode app; on Windows, if it is missing, the script offers to
   install it with winget and asks first;
3. write `opencode.json`, the file that tells opencode where llmlab is, into
   your settings folder; an existing, different file is kept as a dated backup;
4. ask for your key without showing it, and test it with llmlab (three tries);
5. store the key in opencode with the command-line program that comes with the
   app, the same place where pasting the key in the app puts it. The key never
   appears on screen, in a log or in an environment variable.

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

Using the AppImage? Start it once and close it before you run the script: the
script finds opencode's command-line program in the folder the app creates at
its first start.

</details>

## Step 3. Check that it works

Start opencode. Under the text box you see **PLGrid Forge (Cyfronet) /
DeepSeek V4.1 Flash (PLGrid)**:

<img src="images/02-quick-3-configured.png" alt="opencode window on Linux after the setup: the text box with Build and PLGrid Forge (Cyfronet) / DeepSeek V4.1 Flash (PLGrid) selected, Default Project below" width="700">

Type `hi` and press **Enter**. Expected result: within a few seconds a short
answer such as *Hi! How can I help you today?* It came from llmlab, and used a
few credits from the training grant.

> [!IMPORTANT]
> Always check that the model name under the text box starts with
> **PLGrid Forge (Cyfronet)**. The list also has free models run by opencode,
> among them a **DeepSeek V4.1 Flash Free**. Your text goes to the service you
> pick.

If it fails:

- **A free model** (for example *Big Pickle*) under the text box instead: click
  it, type `plgr`, and pick **DeepSeek V4.1 Flash (PLGrid)**. No *PLGrid Forge*
  group in the list? opencode did not read the settings file: quit it
  completely (macOS: **Cmd+Q**) and start it again, or see
  [2b, step 2.5](02-setup-opencode-llmlab_b.md#25-check-that-opencode-sees-llmlab).
- ***Not authenticated***, *401* or *Unauthorized*: the key is wrong or
  incomplete. Run step 2 again, or paste the key in the app:
  [2b, step 3.2](02-setup-opencode-llmlab_b.md#32-give-the-key-to-opencode).
- ***not available for grant***: your key cannot use DeepSeek. Pick
  **Gemma 4 31B (PLGrid)** instead
  ([Which model](03-first-steps.md#which-model)).

Never paste the key into the chat: everything you type there goes to the model.

---

← Previous: [1. Chatbot or agent](01-chatbot-or-agent.md) · [Overview](README.md) · Next: [3. First steps in opencode →](03-first-steps.md)
