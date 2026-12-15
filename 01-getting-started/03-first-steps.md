# 3. First steps in opencode

## The project: one folder

opencode always works in one folder, called the **project**. It reads and
changes the files in that folder. With the default settings it can also reach
files outside it; [Exercise 2.1](../03-session-2-literature/21-outside-folder.md) shows how
to limit that. You see the current project under the text box; right after
installing it is **Default Project**. On the right of the same line opencode
shows its folder, a folder *Default Project* that it creates in your
*Documents* folder:

| System | Folder of *Default Project* |
|---|---|
| Windows | `C:\Users\yourname\Documents\Default Project` |
| macOS | `/Users/yourname/Documents/Default Project` |
| Linux | `/home/yourname/Documents/Default Project` |

On a system in another language, *Documents* has the translated name, for
example `Dokumenty` in Polish.

<!-- TODO verify: the macOS path, seen so far only on Windows (C:\Users\...\Documents) and Linux Mint (~/Dokumenty) -->

For real work, use a separate folder for each task: **one project = one
folder**. Each exercise starts in its own new, empty folder, which keeps the
files of different exercises apart. Over an exercise the agent fills it with
the data, a script, a plot and a report.

<details>
<summary>Explain: a folder instead of a file</summary>

You may be used to working with **one file at a time**: you open a document,
edit it, save it. An agent works differently: it looks at all files in the
project folder, and writes new ones next to them.

The project folder is where the agent works, but it is **not a wall**. It
reaches files elsewhere only with a tool call that names them, and every tool
call shows in the conversation, so nothing happens unseen.

</details>

## Create a project folder

You create the folder from inside opencode. Each exercise tells you the name
of its folder. Here you practise with a folder called `hello-world`; for an
exercise, repeat these steps with its name.

### Step 1. Choose a project

Start the opencode app:

| Windows | macOS | Linux |
|---|---|---|
| Press the **Windows** key, type `opencode`, press **Enter**. | Press **Cmd+Space**, type `opencode`, press **Enter**. | Open the applications menu and search for `opencode`. |

Under the text box you see the current project; after installing it is
**Default Project**. Click it, or press **Ctrl+Shift+O** (macOS:
**Cmd+Shift+O**).

![Windows: the project name "Default Project" under the text box, with the tooltip "Choose project Ctrl Shift O"](images/03-project-1-choose-project.png)

### Step 2. Add a project

A list of projects opens. Click **Add project** (or press **Ctrl+O**, macOS:
**Cmd+O**).

![Windows: the project list: Default Project, Other projects, and Add project](images/03-project-2-add-project.png)

### Step 3. Create the folder and select it

A window for choosing a folder opens. It is the usual folder dialog of your
system, so it looks different on each one. Go to the place where you want to
keep your exercises, for example **Documents**, then create a new folder there
called `hello-world` and select it.

**Windows**

The window looks like File Explorer.

1. Click **This PC** on the left, then **Documents**. Click **New folder** at
   the top.

   <img src="images/03-project-3-new-folder.png" alt="Windows: Open project window with the New folder button at the top highlighted" width="700">

2. A new folder appears, with its name ready to type over. Type
   `hello-world` and press **Enter**. (The picture shows another name; type
   `hello-world`.)

   <img src="images/03-project-4-name-folder.png" alt="Windows: a new folder in the list, its name being typed" width="700">

3. Double-click the new folder to go into it. It is empty, so the window says
   *No items match your search*. That is fine. Click **Select Folder**.

   <img src="images/03-project-5-select-folder.png" alt="Windows: Open project window inside the empty new folder, with the Select Folder button" width="700">

**macOS**

The window is a Finder dialog.

1. Click **Documents** in the sidebar on the left. Click **New Folder** at the
   bottom left.
2. Type `hello-world` and click **Create**.
3. Check that `hello-world` is selected or open in the dialog, then click
   **Open**.

<!-- TODO screenshot: macOS Finder folder dialog with the New Folder button. -->

**Linux**

On most desktops (GNOME, Ubuntu) the window is a GTK dialog; on KDE it looks
different but has the same actions.

1. Click **Documents** in the list on the left.
2. Click the create-folder icon (a folder with a plus) at the top, type
   `hello-world`, and press **Enter**.
3. Check that `hello-world` is selected or open in the dialog, then click the
   button that confirms the choice (**Open** or **Select**).

<!-- TODO screenshot: Linux GTK folder dialog with the create-folder icon. -->

### Step 4. Check the project

Expected result: opencode shows the new project under the text box, with its
full path on the right, ending in `hello-world`, and the model
**PLGrid Forge (Cyfronet) / DeepSeek V4.1 Flash (PLGrid)** in the text box.

<img src="images/03-project-6-project-open.png" alt="Windows: opencode with the new project under the text box, its path on the right, and DeepSeek V4.1 Flash (PLGrid) selected" width="700">

If you see a different model, click its name and choose **DeepSeek V4.1 Flash
(PLGrid)**.

<details>
<summary>Errors</summary>

- The path ends in **Documents** instead of `hello-world`: you confirmed the
  folder above the new one. Repeat from step 1 and go into, or select,
  `hello-world` before you confirm.
- The new folder is called *New folder* or *untitled folder*: you clicked
  somewhere else before typing the name. Rename it in File Explorer, Finder or
  your file manager to `hello-world`, then repeat from step 1.

</details>

<details>
<summary>Going further: create the folder in the terminal</summary>

A new terminal window starts in your home folder (`C:\Users\yourname` on
Windows, `/Users/yourname` on macOS, `/home/yourname` on Linux). This creates
the project folder there.

Windows (PowerShell):

```powershell
mkdir hello-world
```

macOS (Terminal, zsh):

```zsh
mkdir hello-world
```

Linux (bash):

```bash
mkdir hello-world
```

Then open it in opencode with **Add project** as in step 2: in the dialog, go
to your home folder, select `hello-world` and confirm.

</details>

### Next time

The folder stays in the project list. To come back to it later, click the
project name under the text box and choose `hello-world` from the list.

## Ask the first question

In your new project, type a task in the text box and press **Enter**. Start
with a question that changes nothing:

```text
What files are in this folder, and what do they contain?
```

Expected result: within a few seconds the agent lists the files. In an empty
folder it says that the folder is empty.

Useful keys and commands in the text box (type `/` to see them all):

- `/model`: pick another model. The same as clicking the model name under the
  text box, or pressing **Ctrl+'** (macOS: **Cmd+'**).
- `/init`: let the agent write an `AGENTS.md` that describes your project. opencode
  reads this file at the start of every session.
- `/undo`: take back the last message and its file changes.

## Which model

| Model (as shown in opencode) | Model id on llmlab | Notes |
|---|---|---|
| DeepSeek V4.1 Flash (PLGrid) | `deepseek-ai/DeepSeek-V4.1-Flash` | Default. Fast, large context, good at agentic work. **Only some grants can use it.** |
| Gemma 4 31B (PLGrid) | `google/gemma-4-31B` | Fallback. Also used for the short session titles. |
| DeepSeek V4.1 Flash 1017 (PLGrid, backup) | `deepseek-ai/DeepSeek-V4.1-Flash-1017` | Backup. Use it only when the trainers ask. |

If you see the error *"not available for grant 'N'"*, the grant behind your key cannot use the
default model. Pick **Gemma 4 31B (PLGrid)** in the model list, or ask the PLGrid
Helpdesk for access.

> [!IMPORTANT]
> The model list also contains free models run by opencode, among them a
> **DeepSeek V4.1 Flash** without "(PLGrid)". Use only the models in the group
> **PLGrid Forge (Cyfronet)**: their names contain **(PLGrid**.

Only use models marked **FC** (function calling) on <https://llmlab.plgrid.pl>.
An agent needs function calling to run commands and edit files.

## Good habits

- **Check the results yourself.** Models can write code that runs but computes the
  wrong thing, or claim that tests pass when they do not. Look at the numbers and
  plots before you trust them.
- **Watch your credits.** Long agent sessions use many credits. Keep the monthly
  limit on your key.
- **A quiet finish is not a success.** If opencode stops without an error, check
  that the expected files or results actually exist.

<details>
<summary>Going further</summary>

- Ask a helper agent for a side task with `@`, for example
  `@general find where the plots are saved`.
- Test your key without opencode, store it as an environment variable, or use
  the terminal version of opencode: see
  [6. For experts: other ways to set up](06-for-experts.md).

</details>

## Sources

- Model limits in our settings file were taken from the community setup
  <https://github.com/groundnuty/plgrid-llmlab-opencode> (unofficial, checked 2026-11).

---

← Previous: [2. Set up opencode and llmlab](02-setup-opencode-llmlab_a.md) · [Overview](README.md) · Next: [4a. Check Python: let opencode do it →](04-check-python_a.md)
