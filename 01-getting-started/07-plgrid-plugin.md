# 7. Optional: set up llmlab with the PLGrid plugin

Cyfronet publishes an opencode **plugin** for llmlab:
[cyfronet/opencode-plugin-plgrid](https://github.com/cyfronet/opencode-plugin-plgrid).
It replaces the settings file from
[part 2](02-setup-opencode-llmlab_b.md#stage-2-tell-opencode-where-llmlab-is). That file lists a fixed set of
models; the plugin asks llmlab for the current list each time opencode starts,
so new models show up without downloading a new file.

| | Settings file (part 2) | PLGrid plugin (this page) |
|---|---|---|
| Model list | Fixed: the models in the file | Fetched from llmlab at every start |
| New models | Download a new file | Appear after the next restart |
| Needs | Nothing extra | **git** on your computer, opencode 2 |
| API key | Pasted in the app, or stored by the setup script ([part 2](02-setup-opencode-llmlab_a.md)) | The same |

Use this page if you have git installed, or can install it. Otherwise stay with
part 2: for the training both give the same result.

- **opencode 2 only.** The desktop app from <https://opencode.ai/> is
  opencode 2. The plugin does not work with opencode 1.x.
- **No Node.js needed.** The plugin's own description asks for Node.js 18 or
  newer, but opencode runs plugins in its own built-in JavaScript runtime.
- **Did part 2 already?** Your key from part 2 stays valid; the plugin uses
  it.

There are two ways to set it up. Both end with the same result:

- **[The short way](#the-short-way-two-commands):** two commands in a terminal.
  You need git and the terminal version of opencode.
- **[Step by step](#step-1-check-that-git-is-installed):** you write the
  settings file yourself and paste the key in the app. You need only git.

<details>
<summary>Explain: what is a plugin, and what is git?</summary>

A **plugin** is a small add-on program that opencode loads when it starts. This
one does four things: it adds *PLGrid Forge (Cyfronet)* to the list of
services you can connect, reads your API key, asks llmlab
(`https://llmlab.plgrid.pl/api/v1/models/opencode-config`) which models your
key can use, and adds them to the model list.

**git** is the standard tool for keeping versions of code. The plugin is
published as a git repository (repo: a project folder with its history),
so opencode calls git to download it. You do not need to know git yourself.

</details>

## The short way: two commands

You need:

- **git** (check it with `git --version`, as in
  [step 1](#step-1-check-that-git-is-installed));
- **the terminal version of opencode**, the `opencode` command
  ([part 6](06-for-experts.md#the-terminal-version-of-opencode)). Check it with
  `opencode --version`.

Quit the opencode app first (on macOS: **Cmd+Q**), and open a terminal
(Windows: PowerShell; macOS: Terminal; Linux: your usual terminal).

**Followed part 2?** Then your settings file has a `provider` section that
would hide the plugin's model list
([why](#step-2-write-the-settings-file)). Move that file aside first; it stays
as a backup.

Windows (PowerShell):

```powershell
Move-Item -Force "$HOME\.config\opencode\opencode.json" "$HOME\.config\opencode\opencode.json.bak"
```

macOS (zsh) and Linux (bash):

```bash
mv ~/.config/opencode/opencode.json ~/.config/opencode/opencode.json.bak
```

Did not follow part 2? Skip this; *Cannot find path* or *No such file or
directory* here means the same.

Now the two commands. They are the same on all three systems.

Add the plugin. opencode downloads it with git and adds it to `plugins` in
your settings file:

```bash
opencode plugin add https://github.com/cyfronet/opencode-plugin-plgrid.git
```

Store your API key. The command asks for it: paste it (nothing appears while
you paste) and press **Enter**:

```bash
opencode auth login plgrid
```

Followed part 2? Your key is already stored, so you can skip this command.

Then restart opencode's background service, so the plugin fetches the model
list ([step 4](#step-4-restart-opencodes-background-service) says why):

```bash
opencode service restart
```

Expected result: `opencode plugin list` shows the plugin, and `opencode models`
lists models that start with `plgrid/`. Then check the app as in
[step 5](#step-5-check-that-it-works).

<!-- TODO verify: that `opencode plugin add` creates ~/.config/opencode/opencode.json when there is none, and the exact output of the three commands -->

## Step 1. Check that git is installed

Open a terminal:

| System | How to open it | Shell |
|---|---|---|
| Windows | Press the **Windows** key, type `PowerShell` (or `Terminal`), press **Enter** | PowerShell |
| macOS | Press **Cmd+Space**, type `Terminal`, press **Enter** | zsh |
| Linux | Your usual terminal; on Ubuntu press **Ctrl+Alt+T** | bash |

The command is the same on all three systems:

```bash
git --version
```

Expected result: one line such as `git version 2.47.1` (on Windows
`git version 2.47.1.windows.1`). Any version works.

- **Windows:** *git is not recognized as the name of a cmdlet* means git is
  missing.
- **macOS:** a window asks you to install the *command line developer tools*.
  That means git is missing: click **Install**, wait until it finishes, and run
  `git --version` again.
- **Linux:** *command not found* means git is missing.

<details>
<summary>Going further: install git</summary>

| System | How |
|---|---|
| Windows | Download the installer from <https://git-scm.com/downloads/win> and keep the default options. Or, in PowerShell: `winget install --id Git.Git -e` |
| macOS | Accept the *command line developer tools* window above, or run `xcode-select --install`. With Homebrew: `brew install git` |
| Linux | Ubuntu, Debian, Mint: `sudo apt install git`. Fedora, RHEL: `sudo dnf install git` |

Then open a **new** terminal window and run `git --version` again. If opencode
was running, restart its background service afterwards (step 4): it looks for
git only when it starts.

</details>

## Step 2. Write the settings file

Your settings file `~/.config/opencode/opencode.json` (where `~` is your home
folder; see [part 2b, stage 2](02-setup-opencode-llmlab_b.md#stage-2-tell-opencode-where-llmlab-is)) should contain only
this:

```json
{ "$schema": "https://opencode.ai/config.json", "plugins": ["https://github.com/cyfronet/opencode-plugin-plgrid.git"], "model": "plgrid/deepseek-ai/DeepSeek-V4.1-Flash" }
```

- `plugins`: the plugins opencode loads. opencode downloads this one with git
  the first time.
- `model`: the model opencode picks by default, as in part 2.
- There is **no** `provider` section. If you followed part 2, the commands
  below replace that file.

<!-- TODO: verify with a real key that the gateway's opencode-config lists the model ID deepseek-ai/DeepSeek-V4.1-Flash (same as /models); if not, change "model" above and in the commands below. -->

<details>
<summary>Explain: why not keep the provider section from part 2?</summary>

Both the plugin and part 2's file define the same provider, `plgrid`. That is
not an error, but opencode applies the plugin first and the settings file
after it, so the file wins:

- the fixed models from the file stay in the list, even when llmlab no longer
  offers them, and their names and limits replace the ones llmlab sends;
- the file switches the provider back to another connection package;
- if the plugin fails (no key, no network), you still see the old list, and
  cannot tell that the plugin is not working.

So you keep the work of updating the file and lose what the plugin gives you.

Part 2's file also set `small_model`, the model that writes session titles.
opencode 2 picks the title model from the same provider as your chat model, so
the titles stay on llmlab without it.

</details>

First quit opencode (on macOS: **Cmd+Q**). Then follow the steps for your
system.

### Windows (PowerShell)

Keep a copy of your current file, so you can go back to part 2's file later. If you
never had one, this says *Cannot find path*; that is fine, go on:

```powershell
Copy-Item "$HOME\.config\opencode\opencode.json" "$HOME\.config\opencode\opencode.json.bak"
```

Make sure the folder exists:

```powershell
mkdir -Force "$HOME\.config\opencode"
```

Write the new file:

```powershell
Set-Content -Path "$HOME\.config\opencode\opencode.json" -Value '{ "$schema": "https://opencode.ai/config.json", "plugins": ["https://github.com/cyfronet/opencode-plugin-plgrid.git"], "model": "plgrid/deepseek-ai/DeepSeek-V4.1-Flash" }'
```

Expected result: no output, the cursor just returns. Keep the single quotes
`'…'`: with double quotes PowerShell would remove `$schema`.

Check it:

```powershell
Get-Content "$HOME\.config\opencode\opencode.json"
```

Expected result: the one line from the start of this step.

### macOS (Terminal, zsh)

Keep a copy of your current file. If you never had one, this says *No such
file or directory*; that is fine, go on:

```bash
cp ~/.config/opencode/opencode.json ~/.config/opencode/opencode.json.bak
```

Make sure the folder exists:

```bash
mkdir -p ~/.config/opencode
```

Write the new file:

```bash
echo '{ "$schema": "https://opencode.ai/config.json", "plugins": ["https://github.com/cyfronet/opencode-plugin-plgrid.git"], "model": "plgrid/deepseek-ai/DeepSeek-V4.1-Flash" }' > ~/.config/opencode/opencode.json
```

Expected result: no output. Check it:

```bash
cat ~/.config/opencode/opencode.json
```

Expected result: the one line from the start of this step.

### Linux (bash)

Keep a copy of your current file. If you never had one, this says *No such
file or directory*; that is fine, go on:

```bash
cp ~/.config/opencode/opencode.json ~/.config/opencode/opencode.json.bak
```

Make sure the folder exists:

```bash
mkdir -p ~/.config/opencode
```

Write the new file:

```bash
echo '{ "$schema": "https://opencode.ai/config.json", "plugins": ["https://github.com/cyfronet/opencode-plugin-plgrid.git"], "model": "plgrid/deepseek-ai/DeepSeek-V4.1-Flash" }' > ~/.config/opencode/opencode.json
```

Expected result: no output. Check it:

```bash
cat ~/.config/opencode/opencode.json
```

Expected result: the one line from the start of this step.

<details>
<summary>Going further: other ways to add the plugin</summary>

- **Your own settings file.** If you keep other settings in `opencode.json`,
  edit it in a text editor instead: add the `plugins` line, and delete the
  `provider` → `plgrid` section if you have one. The key is `plugins`
  (plural); opencode 2 still accepts the old `plugin`, but `plugins` is the
  current name.
- **The terminal version:** `opencode plugin add`, as in
  [the short way](#the-short-way-two-commands). It does **not** remove
  part 2's `provider` section: move the file aside first, or delete that
  section by hand. `opencode plugin list` shows the installed plugins.

</details>

## Step 3. Give opencode your API key

**If you did [part 2](02-setup-opencode-llmlab_a.md):** nothing to do. The
key you pasted there is stored for *PLGrid Forge (Cyfronet)*, and the plugin
reads it from there.

**If not:** get a key as in
[part 2b, step 3.1](02-setup-opencode-llmlab_b.md#31-get-your-api-key). Then
start opencode and paste the key as in
[part 2b, step 3.2](02-setup-opencode-llmlab_b.md#32-give-the-key-to-opencode):
type `/connect`, search for `cyfron`, click **PLGrid Forge (Cyfronet)**,
paste the key, click **Continue**.

The window that follows may show **no models**. That is expected: the plugin
fetches the model list only when opencode's background service starts, and at
that moment it had no key yet. Step 4 fixes this.

<!-- TODO screenshot: 08-plugin-3-connected-no-models.png, the Connected window right after pasting the key with the plugin (confirm it shows no models) -->

<details>
<summary>Going further: the key from the terminal or an environment variable</summary>

With the terminal version, this stores the key in the same place as the app
does. It asks for the key; paste it and press **Enter**:

```bash
opencode auth login plgrid
```

The environment variable `PLGRID_API_KEY`
([part 6](06-for-experts.md#give-opencode-the-key-as-an-environment-variable))
is **not enough on its own** with the file from step 2. The plugin uses it to
fetch the model list, so the models appear. But the plugin does not tell
opencode to send that variable with your messages, so a chat ends with
*Not authenticated*. Store the key with `/connect` or `opencode auth login
plgrid` as well. (If both are set, the plugin uses the variable for the model
list and opencode uses the stored key for chats.)

<!-- TODO: confirmed from the opencode source (the plugin registers only a key method, no env method), not tested with a real key. -->

</details>

## Step 4. Restart opencode's background service

opencode runs a background service that the app talks to, and by default it
keeps running after you quit the app. The plugin fetches the model list only
when that service starts. Restart it in one of these ways:

| | How |
|---|---|
| All systems | Restart your computer. |
| All systems, without a restart | In the app open **Settings** (**Ctrl+,**; macOS: **Cmd+,**), and under **General** turn off **Keep running in the background**. Quit the app (macOS: **Cmd+Q**) and start it again. You can turn the setting back on afterwards. |
| Terminal version | Run `opencode service restart`. On macOS you get the terminal version from the app's menu, **Install CLI…** ([part 6](06-for-experts.md#the-terminal-version-of-opencode)). |

The first start after step 2 takes a little longer: opencode downloads the
plugin with git.

## Step 5. Check that it works

Start opencode. Click the model name under the text box (or press **Ctrl+'**;
macOS: **Cmd+'**) and type `plgr` in the search box.

Expected result: the group **PLGrid Forge (Cyfronet)** with the models llmlab
offers to your key today. Their names come from llmlab, so they may differ
from part 2, and there may be more of them. The terminal version lists them as
`plgrid/<model-id>`, for example `plgrid/deepseek-ai/DeepSeek-V4.1-Flash`,
with `opencode models`.

<!-- TODO screenshot: 08-plugin-5a-search-plgr.png, the model list searched for "plgr" with the plugin's models -->

Pick DeepSeek V4.1 Flash, type `hi` and press **Enter**. Expected result: a
short answer, as on [part 2a, step 3](02-setup-opencode-llmlab_a.md#step-3-check-that-it-works).

To see that the plugin itself is loaded: **Settings** → **Extensions** →
**Plugins** lists it. A **Failed** label there has a **Show details** link
with the reason.

<!-- TODO screenshot: 08-plugin-5b-settings-plugins.png, Settings → Extensions → Plugins with the PLGrid plugin; check how the row is named (plgrid or the package name) -->

<details>
<summary>Errors and fixes</summary>

- **Settings → Extensions → Plugins shows the plugin as Failed, and the
  details mention git** (for example *No git binary found in $PATH*): git is
  missing, or the background service started before you installed it. Do
  step 1, then step 4.
- **The plugin does not appear in Settings → Extensions → Plugins at all:**
  opencode did not read the new file. Repeat the check at the end of step 2.
  On Windows, make sure the file is not called `opencode.json.txt`. Then do
  step 4 again.
- **No *PLGrid Forge (Cyfronet)* group in the model list, but the plugin is
  loaded:** the plugin found no key, or llmlab refused it. Do step 3 (paste
  the key again if it may be wrong, expired or archived), then step 4. The
  plugin also gives up after 10 seconds without an answer from llmlab: check
  your network, then do step 4 again.
- **You see names ending in *(PLGrid)*, exactly as in part 2:** part 2's
  `provider` section is still in effect. Check that `opencode.json` has no
  `provider` section, and that there is no `opencode.jsonc` next to it with
  one: opencode reads both files.
- ***Not authenticated* when you chat:** opencode has no stored key. Do step 3
  with `/connect`; an environment variable alone is not enough (see step 3).

</details>

### Go back to the settings file from part 2

If the plugin does not work for you, go back. Your key stays stored and works
with both.

Windows (PowerShell):

```powershell
Copy-Item "$HOME\.config\opencode\opencode.json.bak" "$HOME\.config\opencode\opencode.json"
```

macOS (zsh) and Linux (bash):

```bash
cp ~/.config/opencode/opencode.json.bak ~/.config/opencode/opencode.json
```

No copy? Download the file again:
[part 2b, step 2.3](02-setup-opencode-llmlab_b.md#23-download-the-settings-file).
Then restart the background service (step 4).

## Sources

- The plugin, with its README: <https://github.com/cyfronet/opencode-plugin-plgrid>
- opencode plugins: <https://opencode.ai/docs/plugins/>
- opencode settings file: <https://opencode.ai/docs/config/>
- opencode source code, for how the plugin and the settings file combine and
  how plugins are installed: <https://github.com/anomalyco/opencode>
  (`packages/core/src/config/plugin/provider.ts`,
  `packages/core/src/plugin/supervisor.ts`, `packages/util/src/npm.ts`)

---

← Previous: [6. For experts: other ways to set up](06-for-experts.md) · [Overview](README.md)
