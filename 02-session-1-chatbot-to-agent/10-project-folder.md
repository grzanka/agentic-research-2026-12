# Before each exercise: create a project folder

An agent works with a **whole folder**, called the **project**. It can read,
create and change every file in that folder. Over an exercise the agent fills it
with the data, a script, a plot and a report.

The rule: **one project = one folder**. Each exercise gets its own new, empty
folder. That keeps the files of different exercises apart.

You create the folder from inside opencode. Here the folder for
[Exercise 1.1](11-pendulum.md) is called `research-pendulum`. Later exercises tell you
the name of their folder; repeat these steps with that name.

<details>
<summary>Explain: a folder instead of a file</summary>

You may be used to working with **one file at a time**: you open a document,
edit it, save it. An agent works differently: it looks at all files in the
project folder, and writes new ones next to them.

The project folder is where the agent works, but it is **not a wall**. With the
default settings, the agent can also read and change files elsewhere on your
computer, without asking you. It does so only when a tool call names such a
file, and every tool call shows in the conversation, so nothing happens
unseen. [Exercise 2.1](../03-session-2-literature/21-outside-folder.md) shows how to make opencode ask you
first.

</details>

## Step 1. Choose a project

Start the opencode app:

| Windows | macOS | Linux |
|---|---|---|
| Press the **Windows** key, type `opencode`, press **Enter**. | Press **Cmd+Space**, type `opencode`, press **Enter**. | Open the applications menu and search for `opencode`. |

Under the text box you see the current project; after installing it is
**Default Project**. Click it, or press **Ctrl+Shift+O** (macOS:
**Cmd+Shift+O**).

![Windows: the project name "Default Project" under the text box, with the tooltip "Choose project Ctrl Shift O"](images/10-project-1-choose-project.png)

## Step 2. Add a project

A list of projects opens. Click **Add project** (or press **Ctrl+O**, macOS:
**Cmd+O**).

![Windows: the project list: Default Project, Other projects, and Add project](images/10-project-2-add-project.png)

## Step 3. Create the folder and select it

A window for choosing a folder opens. It is the usual folder dialog of your
system, so it looks different on each one. Go to the place where you want to
keep your exercises, for example **Documents**, then create a new folder there
called `research-pendulum` and select it.

### Windows

The window looks like File Explorer.

1. Click **This PC** on the left, then **Documents**. Click **New folder** at
   the top.

   <img src="images/10-project-3-new-folder.png" alt="Windows: Open project window with the New folder button at the top highlighted" width="700">

2. A new folder appears, with its name ready to type over. Type
   `research-pendulum` and press **Enter**. (In the picture the folder is called
   `exercise02`; use `research-pendulum`.)

   <img src="images/10-project-4-name-folder.png" alt="Windows: a new folder in the list, its name being typed" width="700">

3. Double-click the new folder to go into it. It is empty, so the window says
   *No items match your search*. That is fine. Click **Select Folder**.

   <img src="images/10-project-5-select-folder.png" alt="Windows: Open project window inside the empty new folder, with the Select Folder button" width="700">

### macOS

The window is a Finder dialog.

1. Click **Documents** in the sidebar on the left. Click **New Folder** at the
   bottom left.
2. Type `research-pendulum` and click **Create**.
3. Check that `research-pendulum` is selected or open in the dialog, then click
   **Open**.

<!-- TODO screenshot: macOS Finder folder dialog with the New Folder button. -->

### Linux

On most desktops (GNOME, Ubuntu) the window is a GTK dialog; on KDE it looks
different but has the same actions.

1. Click **Documents** in the list on the left.
2. Click the create-folder icon (a folder with a plus) at the top, type
   `research-pendulum`, and press **Enter**.
3. Check that `research-pendulum` is selected or open in the dialog, then click the
   button that confirms the choice (**Open** or **Select**).

<!-- TODO screenshot: Linux GTK folder dialog with the create-folder icon. -->

## Step 4. Check the project

Expected result: opencode shows the new project under the text box, with its
full path on the right, ending in `research-pendulum`, and the model
**PLGrid Forge (Cyfronet) / DeepSeek V4.1 Flash (PLGrid)** in the text box.

<img src="images/10-project-6-project-open.png" alt="Windows: opencode with the new project under the text box, its path on the right, and DeepSeek V4.1 Flash (PLGrid) selected" width="700">

If you see a different model, click its name and choose **DeepSeek V4.1 Flash
(PLGrid)**.

<details>
<summary>Errors</summary>

- The path ends in **Documents** instead of `research-pendulum`: you confirmed the
  folder above the new one. Repeat from step 1 and go into, or select,
  `research-pendulum` before you confirm.
- The new folder is called *New folder* or *untitled folder*: you clicked
  somewhere else before typing the name. Rename it in File Explorer, Finder or
  your file manager to `research-pendulum`, then repeat from step 1.

</details>

<details>
<summary>Going further: create the folder in the terminal</summary>

A new terminal window starts in your home folder (`C:\Users\yourname` on
Windows, `/Users/yourname` on macOS, `/home/yourname` on Linux). This creates
the project folder there.

Windows (PowerShell):

```powershell
mkdir research-pendulum
```

macOS (Terminal, zsh):

```zsh
mkdir research-pendulum
```

Linux (bash):

```bash
mkdir research-pendulum
```

Then open it in opencode with **Add project** as in step 2: in the dialog, go
to your home folder, select `research-pendulum` and confirm.

</details>

## Next time

The folder stays in the project list. To come back to it later, click the
project name under the text box and choose `research-pendulum` from the list.

---

← Previous: [4. Check that Python is installed](../01-getting-started/04-check-python.md) · [Overview](README.md) · Next: [Exercise 1.1 →](11-pendulum.md)
