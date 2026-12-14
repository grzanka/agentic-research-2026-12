# 4a. Check Python: let opencode do it

In the exercises the agent writes small **Python** programs and runs them on
your computer. It needs **Python 3.10 or newer**, with **pip** (installs
packages) and **venv** (makes a virtual environment, a folder with the
project's own packages). You do not need to know Python.

The quickest check is to ask opencode itself: it runs the commands, reads the
answers and tells you what is missing. That is also your first real task for an
agent. Prefer to type the commands yourself, or want every step explained?
Follow [4b. Check Python by hand](04-check-python_b.md) instead. Both give the
same answer: do one of them.

## Step 1. Open the practice project

Start opencode and open the project `hello-world` from
[part 3](03-first-steps.md#create-a-project-folder): click the project name
under the text box and choose `hello-world`. Check that the model under the
text box is **PLGrid Forge (Cyfronet) / DeepSeek V4.1 Flash (PLGrid)**.

## Step 2. Ask for the check

Paste this prompt and press **Enter**:

```text
Check whether this computer is ready for Python work. Do not install
anything and do not change any settings.
1. Find the Python 3 command: try python3, python and py. Report the
   command that works and its version.
2. Check that pip works with that Python.
3. Create a test virtual environment in a folder venv-check in this
   project, run its Python once, then delete the folder.
Finish with a table: item, command, result, OK or problem. If something
is missing, say how to fix it on this system, but do not run the fix.
```

The agent runs a few commands with the **Shell** tool; you see each command
and its output in the conversation. If opencode asks for **permission** before
a command, read it and allow it: these commands only read versions and create
and delete the test folder.

## Step 3. Read the answer

Expected result: within a minute, a table of results. The agent writes it in
its own words, so it differs from run to run. What matters:

| Item | Ready when |
|---|---|
| Python | **one** of the commands works, with version **3.10** or newer: usually `python` on Windows, `python3` on macOS and Linux |
| pip | `python -m pip --version` (or with `python3`, `py`) prints `pip` and a version |
| venv | the test environment was created, its Python ran, and the folder was deleted |

The other Python command names may show *not found* or a warning. That is
normal: `py` exists only on Windows, and Ubuntu and Debian have no `python`
command, only `python3`. The agent may also list optional fixes for them, such
as `sudo apt install python-is-python3`; you do not need them.

<img src="images/04-check-1-linux-result.png" alt="Linux: the agent's results after Used 6 Shell: python3 works with Python 3.12.3, python and py not found, pip 24.0 OK, the virtual environment created, run and deleted; notes on optional fixes; bottom line: ready, use python3" width="700">

Note which Python command the agent used (here `python3`). If an exercise
later fails to find Python, tell the agent that command.

All OK? You are ready for the exercises:
[session 1](../02-session-1-data-analysis/README.md).

## If something is missing

The agent says what is missing and how to fix it. Installing Python needs an
installer or administrator rights, so do that yourself, with the steps for
your system in part 4b:

| Problem | Windows | macOS | Linux |
|---|---|---|---|
| No Python, or older than 3.10 | [Install Python on Windows](04-check-python_b.md#install-python-on-windows) | [Install Python on macOS](04-check-python_b.md#install-python-on-macos) | [Install pip and venv on Linux](04-check-python_b.md#install-pip-and-venv-on-linux) (most distributions have Python) |
| No pip, or no venv | [Errors on Windows](04-check-python_b.md#errors-on-windows) | [Errors on macOS](04-check-python_b.md#errors-on-macos) | [Install pip and venv on Linux](04-check-python_b.md#install-pip-and-venv-on-linux) |

After installing, **quit opencode completely and start it again** (macOS:
**Cmd+Q**): a program that was already open does not see the new Python. Then
send the prompt from step 2 again, in a new session (the **+** at the top of the
window).

Other problems:

- **The agent says it cannot run commands, or nothing happens:** check that the
  model is a *(PLGrid)* one, and see
  [part 2a, step 3](02-setup-opencode-llmlab_a.md#step-3-check-that-it-works).
- **The agent installs something anyway, or changes settings:** stop it with
  **Esc**, and tell it to undo what it did. Then do the check
  [by hand](04-check-python_b.md).
- **You manage Python with conda, uv or pyenv:** see
  [Going further](04-check-python_b.md#going-further-conda-uv-and-existing-environments)
  in part 4b.

<details>
<summary>Explain: why let the agent check, and not trust it blindly</summary>

The agent does what you would do by hand: it runs `python --version`,
`python -m pip --version` and `python -m venv`, and reads the output. The
difference is that it also tries the other command names, and knows the usual
fixes for your system.

But it reports what it saw, in its own words. The commands and their output are
in the conversation: open the **Shell** calls and check that the version it
reports is the one the command printed. That habit, checking the tool calls and
not only the summary, is what the exercises train.

</details>

---

← Previous: [3. First steps in opencode](03-first-steps.md) · [Overview](README.md) · Next: [Session 1 →](../02-session-1-data-analysis/README.md)
