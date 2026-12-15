# 2b. Set up opencode and llmlab: step by step

This page does by hand what [2a. The quick way](02-setup-opencode-llmlab_a.md)
does with one command, and explains each step. Both pages give the same
result: do one of them.

The main path and the screenshots are for **Windows**. On **macOS** and
**Linux**, open the folded section for your system under each step: it lists
what is different.

| Stage | What you do |
|---|---|
| [1](#stage-1-install-the-opencode-app) | Install the opencode desktop app |
| [2](#stage-2-tell-opencode-where-llmlab-is) | Download a settings file that tells opencode where llmlab is |
| [3](#stage-3-give-opencode-your-api-key) | Give opencode your API key, check that it answers |

## Stage 1. Install the opencode app

We use the opencode **desktop app**, a normal windowed program for Windows,
macOS and Linux. The download is 250 to 350 MB, so start it early.

### 1.1. Download the app

Open your web browser and go to <https://opencode.ai/>.

The home page shows four cards: **Desktop**, **Terminal**, **Mobile** and
**SDK**. We use the first one, **Desktop**.

<img src="images/02-install-1-home.png" alt="opencode home page with four cards: Desktop, Terminal, Mobile and SDK, each with a button below" width="700">

> [!WARNING]
> Do **not** use the **Install** button of the **Terminal** card, and do not
> run any command it shows, such as
> `curl -fsSL https://opencode.ai/v2/install | bash` or
> `brew install anomalyco/tap/opencode-v2`. They install the **terminal**
> version of opencode. We use the **desktop** app.

Under the **Desktop** card, click the small arrow right of the **Download for …**
button. A list of systems opens. Click the row for your computer, and the
download starts:

<img src="images/02-install-2-download.png" alt="The Desktop card with its download list open: macOS, Windows and Linux rows, each for two processor types" width="450">

| Your computer | Row to choose |
|---|---|
| **Windows:** most laptops and desktops (Intel or AMD processor) | **Windows (x64)** |
| **Windows:** laptops with a Snapdragon processor | **Windows (ARM64)** |
| **macOS:** Mac with an M1, M2, M3, M4… chip (late 2020 on) | **macOS (Apple Silicon)** |
| **macOS:** older Mac with an Intel processor | **macOS (Intel)** |
| **Linux:** Ubuntu, Debian, Linux Mint, Pop!_OS | **Linux (.deb, x64)** |
| **Linux:** Fedora, RHEL, Rocky, AlmaLinux, openSUSE | **Linux (.rpm, x64)** |
| **Linux:** any other distribution, or no root access | **Linux (AppImage, x64)** |

On a Linux computer with an ARM processor, take the matching **ARM64** row.

The big **Download for …** button guesses your system from the browser. It may
pick x64 on an ARM laptop, so the list is the safer choice.

<details>
<summary>Explain: x64 or ARM64 (Windows)?</summary>

These are two families of processors. **x64** (also called x86-64 or AMD64) is
the Intel and AMD family, for example *Intel Core i5* or *AMD Ryzen 7*; almost
all Windows computers use it. **ARM64** is the family used in phones; Windows
laptops with **Qualcomm Snapdragon X** chips ("Copilot+ PC" models such as the
Surface Laptop 7) use it.

To check: open **Settings → System → About** and look at **System type**. It
says *x64-based processor* or *ARM-based processor*. If you are not sure, choose
**x64**: ARM laptops can run x64 programs too, only slower.

</details>

<details>
<summary>macOS: Apple Silicon or Intel?</summary>

From 2006 to 2020 every Mac had an **Intel** processor. Since November 2020
Apple uses its own chips, called **Apple Silicon**: M1, M2, M3, M4 and newer.
By 2023 every new Mac had one.

To check: click the **Apple menu** in the top left corner, then **About This
Mac**. If you see *Chip: Apple M…*, choose **Apple Silicon**. If you see
*Processor: … Intel Core i5* (or i7, i9), choose **Intel**.

</details>

<details>
<summary>Linux: which file, and x64 or ARM64?</summary>

- **.deb** is the package format of Debian and the systems built on it
  (Ubuntu, Mint, Pop!_OS). **.rpm** is the format of Fedora, Red Hat and
  openSUSE. Both install the app system-wide, add it to the application menu,
  and need `sudo` (administrator rights).
- **AppImage** is a single file that runs without installation and without
  `sudo`. Choose it if your distribution takes neither .deb nor .rpm, or if you
  cannot install packages (for example on a managed computer).

To check the processor, run `uname -m` in a terminal. `x86_64` means **x64**;
`aarch64` or `arm64` means **ARM64**.

</details>

### 1.2. Install and start it

1. Open your *Downloads* folder and double-click
   `opencode-desktop-win-x64.exe` (or `…-win-arm64.exe`).
2. The installer runs without questions: it installs opencode for your user
   only, needs no administrator rights, and opens the app when it is done.
3. Later, start the app from the Start menu: press the **Windows** key, type
   `OpenCode`, and press **Enter**.

If it fails:

- **"Windows protected your PC"** (SmartScreen): check that you downloaded the
  file from opencode.ai, then click **More info → Run anyway**.
- **Your antivirus blocks or deletes the file:** check that it came from
  opencode.ai. On a computer managed by your institute, ask your IT support to
  allow it.

<details>
<summary>macOS: install from the .dmg</summary>

1. Open your *Downloads* folder and double-click
   `opencode-desktop-mac-arm64.dmg` (or `…-mac-x64.dmg`). A window opens with
   the OpenCode icon and an *Applications* folder.
2. Drag the **OpenCode** icon onto the *Applications* folder. Then eject the
   disk image: click the eject icon next to it in the Finder sidebar.
3. Start the app: press **Cmd + Space**, type `OpenCode`, and press **Return**
   (or open it from *Applications* or Launchpad).
4. On the first start macOS asks: *"OpenCode" is an app downloaded from the
   Internet. Are you sure you want to open it?* Click **Open**.
5. Later, opencode may ask for access to folders such as *Documents*, *Desktop*
   or *Downloads*. Click **Allow** for the folders you want the agent to work in.

<!-- TODO screenshot: macOS .dmg window with the OpenCode icon and the Applications folder -->
<!-- TODO screenshot: macOS first-launch dialog "downloaded from the Internet" with the Open button -->

If it fails:

- **macOS refuses to open the app.** The app is signed and notarized by its
  developers, so this should not happen. If it does: open **System Settings →
  Privacy & Security**, scroll down to the message about OpenCode, click
  **Open Anyway**, and confirm.
- **"The disk image is damaged"** or the .dmg does not open: the download is
  probably incomplete. Delete the file and download it again.

</details>

<details>
<summary>Linux: install the .deb or .rpm, or start the AppImage</summary>

You install the .deb or .rpm package with one terminal command. The AppImage
needs two commands and no installation.

A **terminal** is a window where you type commands instead of clicking. On most
Linux desktops (GNOME, KDE, Xfce) press **Ctrl + Alt + T**. To paste into it,
use **Ctrl + Shift + V**. `sudo` runs a command with administrator rights. It
asks for your own login password; nothing appears on screen while you type it.
That is normal.

Open a terminal and go to your *Downloads* folder (bash):

```bash
cd ~/Downloads
```

Then run the command for the file you downloaded. Your package installer
(Ubuntu Software, GNOME Software, Discover) may also install a .deb or .rpm on
double-click; the command is the reliable way.

**.deb** (Ubuntu, Debian, Mint). On ARM64 the file ends in `-arm64.deb`:

```bash
sudo apt install ./opencode-desktop-linux-amd64.deb
```

**.rpm** (Fedora, RHEL, Rocky, AlmaLinux). On ARM64 the file ends in
`-aarch64.rpm`:

```bash
sudo dnf install ./opencode-desktop-linux-x86_64.rpm
```

Expected result: the command ends without an error. Start the app from the
application menu: search for `OpenCode`. With apt, the last line may be a note
that starts with `N: Download is performed unsandboxed as root`. It is harmless:
apt's download helper cannot read your home folder, so apt reads the file as
root instead. The app is installed.

**AppImage.** First mark the file as executable (on ARM64 the file ends in
`-arm64.AppImage`):

```bash
chmod +x opencode-desktop-linux-x86_64.AppImage
```

Then start it:

```bash
./opencode-desktop-linux-x86_64.AppImage
```

The AppImage does not add itself to the application menu: start it the same way
each time, or by double-clicking the file in your file manager. You can move it
to a permanent place first, such as `~/Applications`.

If it fails:

- **`dlopen(): error loading libfuse.so.2`** when you start the AppImage: your
  system lacks FUSE 2, which AppImages need. The simplest fix is to use the
  .deb or .rpm instead. Or install FUSE 2: on Ubuntu 24.04 and newer the package
  is `libfuse2t64`, on older Ubuntu and Debian `libfuse2`. Without root access,
  start the AppImage with `--appimage-extract-and-run` after its name.
- **`Permission denied`** when you start the AppImage: the `chmod +x` step is
  missing. Run it, then start the file again.
- **`cd: ~/Downloads: No such file or directory`:** your system is in another
  language, and the folder has a translated name (in Polish `~/Pobrane`). Use
  that name in the `cd` command.
- **apt or dnf cannot find the file:** you are not in the folder with the
  file, or the file name differs. Run `ls` to see the
  files in the current folder, and type the start of the name followed by
  **Tab** to complete it.

<!-- TODO verify: Electron AppImages on Ubuntu 24.04+ may fail with a "SUID sandbox helper" error because of AppArmor; not confirmed for opencode, so not listed above. -->

</details>

### 1.3. Check the first start

You see a window like this, with the large **opencode** logo and a text box
that says *Ask anything, / for commands, @ for context...*:

<img src="images/02-install-3-first-start.png" alt="opencode window on Windows after the first start: logo, text box with Build and the free model Big Pickle, Default Project below, and a link Connect to 75+ providers at the bottom. On macOS and Linux it looks the same apart from the window frame." width="700">

*On macOS and Linux the window looks the same, apart from the title bar and
the folder path.*

<!-- TODO screenshot: the same first-start window on macOS (and optionally Linux) -->

- Under the text box you see **Build**, the agent mode (leave it as it is), and
  a free model run by opencode (here *Big Pickle*; yours may differ). It is not
  llmlab yet: stages 2 and 3 change that.
- Below it you see the project, **Default Project**, the folder opencode works in.

## Stage 2. Tell opencode where llmlab is

opencode must know where llmlab is and which models it has. The app has no
screen for this. Instead, you download a small ready-made settings file,
`opencode.json`, into opencode's settings folder. You do not need Git.

> [!TIP]
> Have Git installed? You can use the
> [PLGrid plugin](07-plgrid-plugin.md) instead of this stage. It fetches the
> list of llmlab models by itself, so new models show up without a new file.

At the end of this stage, llmlab shows up in opencode, but does not work yet:
it still needs your API key (stage 3).

Close opencode before you start: right-click its icon in the taskbar and choose
**Close window** (on macOS: **Cmd+Q**, closing the window is not enough).

opencode reads its global settings from the same place on every system:
`~/.config/opencode/opencode.json`, where `~` is your home folder.

| System | Settings file |
|---|---|
| Windows | `C:\Users\yourname\.config\opencode\opencode.json` |
| macOS | `/Users/yourname/.config/opencode/opencode.json` |
| Linux | `/home/yourname/.config/opencode/opencode.json` |

### 2.1. Open PowerShell

Press the **Windows** key, type `PowerShell` (or `Terminal`), and press
**Enter**. Do not choose *Run as administrator*.

> [!WARNING]
> Do **not** open **Command Prompt** (`cmd`), the old terminal of Windows.
> The commands on this page work only in PowerShell. Check the start of the
> line where you type: PowerShell shows `PS C:\Users\yourname>`, Command
> Prompt shows `C:\Users\yourname>` without `PS`. In Windows Terminal, a tab
> titled *Command Prompt* is cmd: open a *Windows PowerShell* tab with the
> **⌄** arrow next to the tabs.

<details>
<summary>macOS and Linux: open a terminal</summary>

- **macOS:** press **Cmd+Space**, type `Terminal`, press **Return**. The shell
  is zsh. Paste with **Cmd+V**.
- **Linux:** your usual terminal; on Ubuntu press **Ctrl+Alt+T**. The shell is
  usually bash. Paste with **Ctrl+Shift+V**.

In the steps below, use the commands in the folded **macOS and Linux**
sections.

</details>

<details>
<summary>Explain: what is a terminal?</summary>

A terminal is a window where you control the computer by typing instead of
clicking. You type one command, press **Enter**, and the computer runs it and
prints the result. A blinking cursor means it waits for the next command.

The program inside the terminal that reads your commands is called a *shell*.
Windows uses PowerShell, macOS uses zsh, most Linux systems use bash. The
commands on this page are written for these shells, so pick the block labelled
with your system.

To paste a command in PowerShell and Windows Terminal, right-click or press
**Ctrl+V**.

</details>

### 2.2. Create the settings folder

On a new computer the folder `.config\opencode` does not exist yet, and the
download in step 2.3 does not create it. Create it first (PowerShell):

```powershell
mkdir -Force "$HOME\.config\opencode"
```

Expected result: a short table that lists the folder `opencode` (with your own
user name and date).

<img src="images/02-endpoint-2-mkdir.png" alt="Windows PowerShell after the mkdir command, showing the new opencode folder" width="700">

<details>
<summary>macOS and Linux</summary>

macOS (Terminal, zsh) and Linux (bash):

```bash
mkdir -p ~/.config/opencode
```

Expected result: no output, the cursor just returns. That means it worked.

<!-- TODO screenshot: macOS Terminal (zsh) after mkdir -p ~/.config/opencode, showing no output -->

</details>

<details>
<summary>Explain: what do <code>$HOME</code>, <code>~</code>, <code>-Force</code> and <code>-p</code> mean?</summary>

- `$HOME` (PowerShell) and `~` (zsh, bash) both mean your home folder, for
  example `C:\Users\yourname`, `/Users/yourname` or `/home/yourname`.
- `-Force` (PowerShell) and `-p` (zsh, bash): create the folder, and do not
  complain if it already exists. `-p` also creates `.config` if it is missing.

</details>

### 2.3. Download the settings file

PowerShell:

```powershell
curl.exe -fLo "$HOME\.config\opencode\opencode.json" https://raw.githubusercontent.com/grzanka/agentic-research-2026-12/main/01-getting-started/config/opencode.json
```

Type `curl.exe`, not `curl`: in Windows PowerShell, `curl` is a different
command. `curl.exe` is part of Windows 10 (since 2018) and Windows 11.

Expected result: a small progress table. The first column of the last line is
`100` (100% downloaded). The other numbers may differ.

<img src="images/02-endpoint-3-download.png" alt="Windows PowerShell after the download: progress table ending with 100" width="700">

<details>
<summary>macOS and Linux</summary>

macOS (Terminal, zsh) and Linux (bash):

```bash
curl -fLo ~/.config/opencode/opencode.json https://raw.githubusercontent.com/grzanka/agentic-research-2026-12/main/01-getting-started/config/opencode.json
```

Expected result: the same progress table as on Windows, ending with `100`.

<!-- TODO screenshot: macOS Terminal (zsh) after the curl download, progress table ending with 100 -->

- **macOS:** `curl` is part of macOS. The settings folder is hidden in the
  Finder because its name starts with a dot; press **Cmd+Shift+.** in a Finder
  window to show hidden folders if you want to look at it.
- **Linux:** *curl: command not found* (some minimal installs): install curl,
  then run the download again. On Ubuntu and Debian:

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

- *Failed to open the file ... No such file or directory*, or *curl: (23)*: the
  folder does not exist, or the path has a typo. Run step 2.2, then download
  again.
- *Could not resolve host*, or a timeout: check your internet connection.
- *The requested URL returned error: 404*: the address was not copied in full.
  Copy the whole block again.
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
  like `opencode.json` even when it is not; step 2.4 tells you for sure.

</details>

### 2.4. Check the file

Show the content of the file on the screen (PowerShell):

```powershell
Get-Content "$HOME\.config\opencode\opencode.json"
```

Expected result: the settings text. Look for the llmlab address
`https://llmlab.plgrid.pl/api/v1` and the two model names.

<img src="images/02-endpoint-4-check-file.png" alt="Windows PowerShell showing the content of opencode.json" width="700">

If you get *Cannot find path*, the file is not there under this exact name.
Repeat steps 2.2 and 2.3. If you saved it with a browser, check that it is not
called `opencode.json.txt`.

<details>
<summary>macOS and Linux</summary>

macOS (Terminal, zsh) and Linux (bash):

```bash
cat ~/.config/opencode/opencode.json
```

Expected result: the same text as on Windows. *No such file or directory*
means the file is not there: repeat steps 2.2 and 2.3.

<!-- TODO screenshot: macOS Terminal (zsh) showing the output of cat ~/.config/opencode/opencode.json -->

</details>

<details>
<summary>Explain: what is in the file?</summary>

The file [config/opencode.json](config/opencode.json) tells opencode:

- the address of llmlab: `https://llmlab.plgrid.pl/api/v1`;
- three models, with their limits (how much text each can read and write at
  once): `deepseek-ai/DeepSeek-V4.1-Flash` as the default,
  `google/gemma-4-31B` as a fallback, and
  `deepseek-ai/DeepSeek-V4.1-Flash-1017` as a backup, only for when the
  trainers ask you to switch;
- to use Gemma for the short session titles, so no text goes to opencode's
  free models;
- that the API key comes separately: you paste it in the opencode app in
  stage 3. The key itself is never written in this file.

</details>

### 2.5. Check that opencode sees llmlab

Start opencode: press the **Windows** key, type `opencode`, press **Enter**. If
it was already open, close it completely first, so that it reads the new
settings.

<details>
<summary>macOS and Linux: start opencode</summary>

- **macOS:** press **Cmd+Space**, type `opencode`, press **Return** (or open it
  from Launchpad). If it was open, quit it first with **Cmd+Q**.
- **Linux:** open it from the application menu (or start the AppImage).

</details>

Under the text box you still see a free model (in the screenshot below
*Nemotron 3.5 Lightning Free*; yours may differ, for example *Big Pickle*).
That is expected: opencode keeps a free model until it has your key.

Click the model name. The model list opens. The tooltip shows a keyboard
shortcut for this: **Ctrl+'** (macOS: **Cmd+'**).

<img src="images/02-endpoint-5a-model-button.png" alt="The model name under the text box, with the tooltip &quot;Choose model&quot;" width="500">

In the search box at the top of the list, type `plgr`.

Expected result: a group **PLGrid Forge (Cyfronet)** with
**DeepSeek V4.1 Flash (PLGrid)** and **Gemma 4 31B (PLGrid)**. This means
opencode has read the settings file. A third model,
**DeepSeek V4.1 Flash 1017 (PLGrid, backup)**, may also be listed (the
screenshot below does not show it): a spare, to use only when the trainers
ask. The word *Default* on the highlighted row
is a button; you can ignore it.

<img src="images/02-endpoint-5b-search-plgr.png" alt="Model list searched for &quot;plgr&quot;: the PLGrid Forge group with DeepSeek and Gemma" width="700">

If the search finds nothing, opencode did not read the file. Repeat step 2.4,
then close opencode completely and start it again.

Press **Esc** to close the list. Do not chat yet: first give opencode your key
in stage 3.

#### Two models called DeepSeek

If you type `deep` instead, you see two DeepSeek models in two groups:

<img src="images/02-endpoint-5c-search-deep.png" alt="Model list searched for &quot;deep&quot;: DeepSeek V4.1 Flash Free under OpenCode, and DeepSeek V4.1 Flash (PLGrid) under PLGrid Forge" width="700">

| In the list | Group | Who runs it | Use it in this training? |
|---|---|---|---|
| DeepSeek V4.1 Flash **Free** | OpenCode | opencode's free service, outside PLGrid | **No** |
| DeepSeek V4.1 Flash **(PLGrid)** | PLGrid Forge (Cyfronet) | llmlab, on PLGrid computers, paid by the grant behind your key | **Yes** |

It is the same model, run by two different services. Your text goes to the one
you pick. Always check the group name, and pick the one with **(PLGrid)**.

#### If you start chatting too early

If you pick a PLGrid model and send a message before stage 3, opencode shows a
red **Not authenticated**:

<img src="images/02-endpoint-5d-not-authenticated.png" alt="opencode conversation: the message &quot;hi&quot; and the red error &quot;Not authenticated&quot;, with PLGrid Forge / DeepSeek V4.1 Flash (PLGrid) selected" width="700">

Nothing is broken and no credits are used: llmlab refused the message because
opencode has no key yet. Do stage 3, then send the message again.

If you chat with the free model that is selected at the start, it answers, but
your text goes to opencode's free service, not to PLGrid. Do not paste your
research data there.

## Stage 3. Give opencode your API key

opencode now knows where llmlab is. It needs your **API key**, so that llmlab
lets it in.

llmlab (PLGrid Forge) runs large language models on the PLGrid supercomputers
at ACK Cyfronet, <https://llmlab.plgrid.pl>. Your prompts and data are processed
in Poland, on PLGrid hardware, and not by a commercial cloud.

- Usage is paid in **credits** from a PLGrid **grant**. The more text the model
  reads and writes, the more credits it uses. For this training, the trainers
  give you a key on the training grant: you do **not** need a PLGrid account.
- PLGrid administrators cannot see your prompts or the answers.

### An API key, never your password

> [!CAUTION]
> Never give opencode, or any program, script or settings file, a
> **password** (for example your PLGrid password, if you have one). Use an
> **API key**, made only for this purpose.

An **API key** is a long secret string that lets a program (here, opencode) use
one service on your behalf. Unlike your password, it opens only llmlab, has an
expiry date and a credit limit, and you can archive it in a minute if it leaks.

Also: never paste the key into the opencode chat. Everything you type there is
sent to the model.

<details>
<summary>Explain: why a key and not the password</summary>

| | Your PLGrid password | An API key |
|---|---|---|
| What it opens | Everything: the PLGrid portal, your grants, the supercomputers, your files there | One service only: llmlab |
| How many | One | As many as you like: one per project, per computer, per training |
| How long it works | Until you change it | Until the expiry date you set |
| Spending limit | None | A credit quota you set |
| If it leaks | Someone controls your whole account, in your name; you change the password everywhere | You archive that one key in a minute; the others keep working |

Why this matters with an agent: an agent reads and writes many files, and its
settings and notes get copied, zipped, sent to colleagues or put on GitHub.
Sooner or later a secret in such a file ends up where it should not be. A leaked
key costs at most its credit quota. A leaked password can cost your account, your
grant and your data.

Saving your password once would be quicker than making keys. Take the extra five
minutes anyway: it is the cheapest insurance you will ever buy.

</details>

### 3.1. Get your API key

The trainers send you a personal llmlab API key before the training, for
example by email. You do not need a PLGrid account or a grant.

- The key starts with `plg-` and is about 45 characters long.
- It works only for the training: it has an expiry date and a credit limit.
- Keep it to yourself: do not forward the email, post the key in a chat, or
  save it in a file inside a project folder.

Did not get a key? Ask the trainers, before or at the start of the training.

<details>
<summary>Going further: have a PLGrid account? Create your own key</summary>

With a [PLGrid](https://plgrid.pl/) account and a grant with LLM credits, you
can create keys yourself: for this training, and later for your own research.
Researchers at Polish scientific institutions can get a PLGrid account free of
charge at <https://portal.plgrid.pl>.

#### 3.1a. Activate the llmlab service

Go to <https://portal.plgrid.pl/services/111> and log in with your PLGrid
account. This is the service *Access to Large Language Models at the Cyfronet
centre [grant required]*. Click **Activate**.

Expected result: the green label **Active**. Activation may take a while; if
you still see **Activate**, try again later. Do not click **Deactivate**.

<img src="images/02-key-1-portal-service.png" alt="PLGrid portal: the service Access to Large Language Models at the Cyfronet centre, marked Active" width="700">

#### 3.1b. Log in to llmlab

Go to <https://llmlab.plgrid.pl> and click **Log in to the service**. Log in
with your PLGrid account.

<img src="images/02-key-2-llmlab-home.png" alt="LLM-Lab home page with the button Log in to the service and the list of available models" width="700">

#### 3.1c. Choose your grant

You land on **Grants**, the list of your active grants. Each shows the credits
used and the total, here 6,052 of 10,000. Click **Generate API Key** next to the
training grant.

<img src="images/02-key-3-grants.png" alt="LLM Lab Grants page: grant plgtraining2026 with credits and the Generate API Key button" width="700">

On the next page, **Actions**, click **Generate**.

<img src="images/02-key-4-grant-actions.png" alt="Grant actions page with Generate API Key and the Generate button" width="700">

#### 3.1d. Fill in the form

![Generate API Key form: Name, Expires, Monthly Credits Quota, Total Credits Quota, All grant models](images/02-key-5-generate-form.png)

| Field | What to enter |
|---|---|
| **Name** | What the key is for, for example `FUW training, my laptop`. You will see it in the list of keys. |
| **Expires** | A date soon after the training ends. An empty field means the key never expires: avoid that. |
| **Monthly Credits Quota** | The most this key may spend per month. An agent can use many credits quickly; the quota protects you if the key leaks or a session runs away. |
| **Total Credits Quota** | The most this key may spend in total. Optional. |
| **All grant models** | Leave it ticked. |

Click **Create**.

#### 3.1e. Copy the key now: it is shown only once

> [!IMPORTANT]
> The key is shown **only once**, right after you click **Create**. When you
> leave or reload the page, it is gone, and nobody can show it to you again,
> not even the administrators.

Click the copy button on the right of the key, and go straight on to step 3.2.

![The new key under "Your API Token", with a copy button; most of the key is hidden in this picture](images/02-key-6-key-shown.png)

Your key starts with `plg-` and is about 45 characters long. In the picture
above most of it is hidden: never use a key from a picture, page or file you
did not create yourself.

If you lost the key before you used it, nothing is broken: generate a new one,
and archive the old one in **API Keys** (step 3.1f).

#### 3.1f. Your keys in the list

Under **API Keys → Active Keys** you see all your keys: name, grant, the first
characters of the key, the expiry date and the models it can use. The full key is
not shown here. The **⋮** menu on the right of a key lets you archive it, so it
stops working.

<img src="images/02-key-7-key-list.png" alt="LLM Lab API Keys page: the key llmlab python lecture, Active, grant plgtraining2026, expiring 2026-11-30, all models" width="700">

</details>

### 3.2. Give the key to opencode

You paste the key once into opencode. It keeps it for the next times.

#### 3.2a. Start a new session

If opencode is not running, start it (step 2.5). Then start a new, empty
session: click the **+** at the top of the window (or press **Ctrl+T**; macOS:
**Cmd+T**).

![The + button at the top of the opencode window, with the tooltip "New session"](images/02-key-8-new-session.png)

#### 3.2b. Open the list of providers

In the text box, type `/conn`. A list of commands appears. Click **/connect**
(or press **Enter**).

![The text box with "/conn" typed and the command /connect suggested above it](images/02-key-9-connect-command.png)

Expected result: the **Integrations** window, with a long list of services.

![Integrations window: a search box and a list of providers](images/02-key-10-integrations.png)

#### 3.2c. Find PLGrid Forge

In the search box, type `cyfron`. Click **PLGrid Forge (Cyfronet)**.

![Integrations searched for "cyfron": PLGrid Forge (Cyfronet) under Services](images/02-key-11-search-cyfronet.png)

If the search finds nothing, opencode did not read the settings file: go back to
step 2.5.

#### 3.2d. Paste the key

A window **Connect PLGrid Forge (Cyfronet)** opens, with one field for the API
key.

![Connect PLGrid Forge (Cyfronet) window with an empty API key field and a Continue button](images/02-key-12-key-field.png)

Click the field, paste your key with **Ctrl+V** (macOS: **Cmd+V**), and click
**Continue**. The key starts with `plg-`. In the picture below most of it is hidden; yours is
shown in full.

![The same window with a key starting with plg- pasted; most of the key is hidden in this picture](images/02-key-13-key-pasted.png)

#### 3.2e. Choose the model

Expected result: the window **Connected to PLGrid Forge (Cyfronet)** with the
PLGrid models (two or three; the screenshot shows two), and a message in the corner *PLGrid Forge (Cyfronet) connected*.
Keep **DeepSeek V4.1 Flash (PLGrid)** ticked and click **Continue**.

![Connected to PLGrid Forge (Cyfronet): DeepSeek V4.1 Flash (PLGrid) ticked, Gemma 4 31B (PLGrid) below, and the message "PLGrid Forge (Cyfronet) connected"](images/02-key-14-connected.png)

### 3.3. Check that it works

Under the text box you now see **PLGrid Forge (Cyfronet) / DeepSeek V4.1 Flash
(PLGrid)**. Type `hi` and press **Enter**.

![The text box with "hi" typed and PLGrid Forge (Cyfronet) / DeepSeek V4.1 Flash (PLGrid) selected](images/02-key-15-first-message.png)

Expected result: within a few seconds, a short answer such as *Hi! How can I
help you today?* This answer came from llmlab, and used a few of your credits.

![opencode conversation: "hi" and the answer "Hi! How can I help you today?"](images/02-key-16-first-answer.png)

> [!IMPORTANT]
> Always check that the model name under the text box starts with
> **PLGrid Forge (Cyfronet)**. The model list also contains free models run by
> opencode, among them a **DeepSeek V4.1 Flash Free**. Your text goes to the
> service you pick.

<details>
<summary>Errors</summary>

- **PLGrid Forge (Cyfronet)** is not found in step 3.2c: opencode did not read
  the settings file. Go back to step 2.4, then quit opencode completely (macOS:
  **Cmd+Q**) and start it again.
- *Not authenticated*, *401* or *Unauthorized*: the key is wrong or incomplete.
  Repeat step 3.2 and paste the key again. If you lost the key, ask the trainers
  for a new one (or, with your own account, generate one: step 3.1).
- *not available for grant*: the grant behind your key cannot use DeepSeek. Click the model
  name under the text box and pick **Gemma 4 31B (PLGrid)**. See
  [Which model](03-first-steps.md#which-model).

</details>

Where opencode keeps the settings and the key, how to find these files and how
to remove everything, and other ways to give opencode the key, are described in
[6. For experts: other ways to set up](06-for-experts.md).

## Sources

- opencode home page, with the downloads in the Desktop card: <https://opencode.ai/>
- opencode downloads page: <https://opencode.ai/download>
- opencode desktop app: <https://opencode.ai/desktop>
- opencode releases on GitHub, with all desktop files: <https://github.com/anomalyco/opencode/releases>
- PLGrid Forge official guide:
  <https://guide.plgrid.pl/en/integrated-platforms/plgrid_forge>

The model list and access rules change over time. Check
<https://llmlab.plgrid.pl> for the current state.

---

← Previous: [1. Chatbot or agent](01-chatbot-or-agent.md) · [Overview](README.md) · Next: [3. First steps in opencode →](03-first-steps.md)
