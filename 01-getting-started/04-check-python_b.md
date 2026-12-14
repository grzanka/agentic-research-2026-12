# 4b. Check Python by hand

This page does by hand what [4a](04-check-python_a.md) lets opencode do: check
that you have **Python 3.10 or newer** with **pip** and **venv**, and install
what is missing. Both give the same answer: do one of them. Come here also when
the check in 4a found a problem.

In the exercises the agent writes small Python programs and runs them on your
computer. It creates a virtual environment for each project and installs the
packages it needs by itself. You do not need to know Python.

Go to the section for your system:

| System | Terminal | Python command |
|---|---|---|
| [Windows](#windows) | PowerShell | `python` |
| [macOS](#macos) | Terminal (zsh) | `python3` |
| [Linux](#linux) | your terminal (bash) | `python3` |

If you already manage Python with conda, uv or pyenv, see
[Going further](#going-further-conda-uv-and-existing-environments).

<details>
<summary>Explain: terminal, pip and venv</summary>

- A **terminal** is a window where you type commands instead of clicking. You
  type a command, press **Enter**, and the answer appears as text below it.
- **pip** is the tool that installs extra Python packages, for example for
  plots. The agent uses it in the exercises.
- **venv** makes a **virtual environment**: a folder inside the project with its
  own set of Python packages. Each project gets its own, so packages of one
  exercise do not disturb another one or the rest of your computer. The agent
  creates it for you.

</details>

## Windows

### 1. Open PowerShell

Press the **Windows** key, type `PowerShell`, and press **Enter**.

### 2. Check Python

```powershell
python --version
```

Expected result: one line with the version, for example `Python 3.15.0`. Any
version from **3.10** up is fine.

![Windows, PowerShell: python --version prints Python 3.15.0](images/04-python-1-version.png)

If instead you see one of these, Python is missing. Go to
[Install Python on Windows](#install-python-on-windows):

- *Python was not found; run without arguments to install from the Microsoft
  Store...*
- *python : The term 'python' is not recognized...*
- the **Microsoft Store** opens on a Python page. Close it: here we install
  Python from python.org, not from the Store.

<details>
<summary>Explain: why does Windows open the Microsoft Store?</summary>

Windows has a placeholder called `python` that only points to the Microsoft
Store. It is not Python itself. When you install Python from python.org (below),
the real `python` takes over.

</details>

### 3. Check pip

```powershell
python -m pip --version
```

Expected result: one line that starts with `pip` and a version number, then the
folder it lives in and the Python version in brackets.

<img src="images/04-python-2-pip.png" alt="Windows, PowerShell: python -m pip --version prints pip 26.2.1 from C:\Users\...\pythoncore-3.15-64\Lib\site-packages\pip (python 3.15)" width="700">

### 4. Check venv

This creates a test environment in your temporary folder:

```powershell
python -m venv $env:TEMP\venv-check
```

Expected result: no output. After a few seconds the prompt comes back. You can
leave the test folder where it is.

If all steps worked, you are ready for the exercises:
[session 1](../02-session-1-data-analysis/README.md).

### Install Python on Windows

Install the newest Python, **3.15**, from the official website.

1. Open <https://www.python.org> in your web browser and point at
   **Downloads** in the blue menu.

   <img src="images/04-python-3-python-org.png" alt="The python.org home page with the menu: About, Downloads, Documentation, Community" width="700">

2. The page recognises Windows and offers a big yellow button,
   **Download Python install manager**. Click it and save the file.

   <!-- TODO: screenshot of the Downloads menu and of the install manager window. -->

3. Open the downloaded file (from the browser's download list, or from the
   **Downloads** folder) and click **Install**.

4. The install manager is a small helper; Python itself comes with the first
   use. **Close PowerShell and open a new one**: a window that was already open
   does not know about the new program. Then run the check again:

   ```powershell
   python --version
   ```

   The first time, the install manager downloads the newest Python, which takes
   a minute. It may ask whether to add a folder to your **PATH**. Type `y` and
   press **Enter**.

Expected result: `Python 3.15.0` or newer, as in step 2. Then repeat steps 3
and 4. If opencode was open, close it and start it again too, for the same
reason as PowerShell.

<details>
<summary>Explain: what is PATH?</summary>

**PATH** is the list of folders where the system looks for programs when you
type a command. If Python's folder is not on that list, `python` is "not
recognized" even though Python is installed.

</details>

<details>
<summary>Explain: what is the install manager?</summary>

Until 2025 python.org offered one installer per Python version. Since Python
3.14 the main download is the **Python install manager**: one small program that
installs, updates and removes Python versions for you. It also gives you the
command `py`. For example, `py list` shows the installed versions, and
`py install 3.15` installs version 3.15.

Python goes into your user folder, `C:\Users\yourname\AppData\Local\Python`.
That is why the pip line in step 3 shows a path with `pythoncore-3.15-64`.

</details>

<details>
<summary>Prefer the classic installer?</summary>

Under the yellow button there is a link *Or get the standalone installer for
Python 3.15...*. Download it and run it. On the first screen, tick
**Add python.exe to PATH** before you click **Install Now**. Without that tick,
`python --version` still fails. Then open a new PowerShell and repeat the
checks.

The classic installer is still offered for 3.15, but it will not be made for
Python 3.16 and later.

</details>

<details>
<summary>Going further: install with winget</summary>

winget, the program installer built into Windows 10 and 11, installs the same
Python install manager from python.org:

```powershell
winget install -e --id Python.PythonInstallManager
```

Then continue with install step 4.

</details>

### Errors on Windows

- `python --version` still fails after installing: you did not open a **new**
  PowerShell window. Close all of them and open a new one.
- `python --version` still opens the Microsoft Store: the PATH question in
  install step 4 was answered with no. Run `py --version`; if that works, ask
  the agent to use `py` instead of `python`, or reinstall and answer `y`.
- *No module named pip*: run `python -m ensurepip`, then step 3 again.
- You are on a university or company computer and cannot install programs: ask
  your IT department to install Python 3, or use a personal computer for the
  exercises.

## macOS

### 1. Open Terminal

Press **Cmd+Space**, type `Terminal`, and press **Enter**. The Terminal app
runs the zsh shell.

### 2. Check Python

```zsh
python3 --version
```

Expected result: one line with the version, for example `Python 3.15.3`. Any
version from **3.10** up is fine.

<!-- TODO screenshot: macOS Terminal, python3 --version printing Python 3.15.x. -->

Python is missing, or too old, if you see one of these. Go to
[Install Python on macOS](#install-python-on-macos):

- a dialog says that the `python3` command requires the **command line
  developer tools** and asks to install them. Click **Cancel** and install
  Python from python.org instead.
- *zsh: command not found: python3*
- a version below 3.10, for example `Python 3.9.6`.

<details>
<summary>Explain: why does macOS offer developer tools?</summary>

macOS has a `python3` command in `/usr/bin/python3` that belongs to Apple's
developer tools (Xcode or the Command Line Tools for Xcode). Without those
tools it only offers to install them. With them, it gives a Python that is
usually older and incomplete, meant for Apple's tools. Python from python.org
or Homebrew lives beside it and is used instead.

</details>

### 3. Check pip

```zsh
python3 -m pip --version
```

Expected result: one line that starts with `pip` and a version number, then the
folder it lives in and the Python version in brackets.

### 4. Check venv

This creates a test environment in the temporary folder:

```zsh
python3 -m venv /tmp/venv-check
```

Expected result: no output. After a few seconds the prompt comes back.

If all steps worked, you are ready for the exercises:
[session 1](../02-session-1-data-analysis/README.md).

### Install Python on macOS

Choose one way.

**python.org installer (recommended if you do not use Homebrew).** Open
<https://www.python.org/downloads/macos/> and download the **macOS installer**
of the latest Python 3 release (a `.pkg` file). Open it and click through the
installer with the default options. Then open the folder
**Applications → Python 3.15** in Finder and double-click
**Install Certificates.command**. A Terminal window opens and ends with
*update complete*. Without this step, downloads from Python may fail with a
certificate error.

**Homebrew (if you already use it).** This installs the newest Python 3, with
the commands `python3` and `pip3`:

```zsh
brew install python
```

After installing, **close Terminal and open a new window**, then repeat steps 2
to 4. If opencode was open, close it (**Cmd+Q**) and start it again too.

### Errors on macOS

- `python3 --version` still shows the old version or the developer-tools
  dialog: you did not open a **new** Terminal window. Quit Terminal with
  **Cmd+Q** and open it again.
- *SSL: CERTIFICATE_VERIFY_FAILED* when the agent downloads data: run
  **Install Certificates.command** as described above.
- *error: externally-managed-environment* from `pip install` (Homebrew Python):
  this is expected. Homebrew's Python refuses packages installed outside a
  virtual environment. The agent should create a virtual environment; if it
  does not, ask it to.

## Linux

### 1. Open a terminal

On Ubuntu press **Ctrl+Alt+T**. On other distributions, open the applications
menu and search for `Terminal`. The commands below are for bash.

### 2. Check Python

```bash
python3 --version
```

Expected result: one line with the version, for example `Python 3.13.5`. Any
version from **3.10** up is fine. Most distributions have Python 3 installed.

<!-- TODO screenshot: Linux terminal, python3 --version printing a Python 3 version. -->

### 3. Check pip

```bash
python3 -m pip --version
```

Expected result: one line that starts with `pip` and a version number, then the
folder it lives in and the Python version in brackets. If you see
*No module named pip*, install pip (below).

### 4. Check venv

This creates a test environment in the temporary folder:

```bash
python3 -m venv /tmp/venv-check
```

Expected result: no output. After a few seconds the prompt comes back. If you
see *ensurepip is not available*, install venv (below).

If all steps worked, you are ready for the exercises:
[session 1](../02-session-1-data-analysis/README.md).

### Install pip and venv on Linux

**Debian and Ubuntu** split Python into several packages: `python3` itself,
`python3-venv` for virtual environments and `python3-pip` for pip. Often only
the first one is installed. Update the package list:

```bash
sudo apt update
```

Install venv:

```bash
sudo apt install python3-venv
```

Install pip:

```bash
sudo apt install python3-pip
```

**Fedora** includes venv in Python itself. Install pip:

```bash
sudo dnf install python3-pip
```

**Other distributions:** install Python 3, pip and venv with your package
manager; the package names differ.

`sudo` asks for your own password. While you type it, nothing appears on the
screen; that is normal. Then repeat steps 2 to 4.

### Errors on Linux

- *The virtual environment was not created successfully because ensurepip is
  not available*: install `python3-venv` as above. If the message names a
  versioned package, for example `python3.12-venv`, install that one.
- *No module named pip*: install `python3-pip` as above.
- *error: externally-managed-environment* from `pip install`: this is expected
  on recent Debian and Ubuntu. The system Python refuses packages installed
  outside a virtual environment. The agent should create a virtual
  environment; if it does not, ask it to.
- *is not in the sudoers file*, or you are on a shared machine without
  administrator rights: ask your administrator to install the packages, or use
  conda or uv in your home folder (see below).
- The distribution's Python is older than 3.10: use conda or uv (see below),
  which install a newer Python in your home folder.

## Going further: conda, uv and existing environments

If you already manage Python with conda (or mamba), uv or pyenv, keep using it.
Check that the environment you want has Python 3.10 or newer. The agent runs
its commands in its own shell, so an environment you activated in another
terminal window is not active there. Either let the agent create its own
virtual environment in the project folder (the default in the exercises), or
name your environment in the prompt, for example *Use my conda environment
`analysis` for Python*.

---

← Previous: [3. First steps in opencode](03-first-steps.md) · [Overview](README.md) · Next: [Session 1 →](../02-session-1-data-analysis/README.md)
