# 2. Install the opencode app

We use the opencode **desktop app**, a normal windowed program for Windows,
macOS and Linux. The download is 250 to 350 MB, so start it early.

## Download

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
Not sure which processor you have? Open the explanation for your system below.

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
<summary>Explain: Apple Silicon or Intel (Mac)?</summary>

From 2006 to 2020 every Mac had an **Intel** processor. Since November 2020
Apple uses its own chips, called **Apple Silicon**: M1, M2, M3, M4 and newer.
By 2023 every new Mac had one.

To check: click the **Apple menu** in the top left corner, then **About This
Mac**. If you see *Chip: Apple M…*, choose **Apple Silicon**. If you see
*Processor: … Intel Core i5* (or i7, i9), choose **Intel**.

</details>

<details>
<summary>Explain: which Linux file, and x64 or ARM64?</summary>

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

## Install and start

Follow the steps for your system. Each ends with the app open.

### Windows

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

### macOS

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

### Linux

You install the .deb or .rpm package with one terminal command. The AppImage
needs two commands and no installation.

<details>
<summary>Explain: what is a terminal, and how do I open one?</summary>

A **terminal** is a window where you type commands instead of clicking. On most
Linux desktops (GNOME, KDE, Xfce) press **Ctrl + Alt + T**, or open the
application menu and search for *Terminal*. Type or paste a command and press
**Enter**. To paste into a terminal, use **Ctrl + Shift + V**.

`sudo` runs a command with administrator rights. It asks for your own login
password; nothing appears on screen while you type it. That is normal.

</details>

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

## Expected result

On every system you see a window like this, with the large **opencode** logo
and a text box that says *Ask anything, / for commands, @ for context...*:

<img src="images/02-install-3-first-start.png" alt="opencode window on Windows after the first start: logo, text box with Build and the free model Big Pickle, Default Project below, and a link Connect to 75+ providers at the bottom. On macOS and Linux it looks the same apart from the window frame." width="700">

*The screenshot is from Windows. On macOS and Linux the window looks the same,
apart from the title bar and the folder path.*

<!-- TODO screenshot: the same first-start window on macOS (and optionally Linux) -->

- Under the text box you see **Build**, the agent mode (leave it as it is), and
  a free model run by opencode (here *Big Pickle*; yours may differ). It is not
  llmlab yet: pages 3 and 4 change that.
- Below it you see the project, **Default Project**, the folder opencode works in.

## Sources

- opencode home page, with the downloads in the Desktop card: <https://opencode.ai/>
- opencode downloads page: <https://opencode.ai/download>
- opencode desktop app: <https://opencode.ai/desktop>
- opencode releases on GitHub, with all desktop files: <https://github.com/anomalyco/opencode/releases>

---

← Previous: [1. Chatbot or agent](01-chatbot-or-agent.md) · [Overview](README.md) · Next: [3. Configure opencode for llmlab, part 1: the address →](03-configure-llmlab-endpoint.md)
