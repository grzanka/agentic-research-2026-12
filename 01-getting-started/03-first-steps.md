# 3. First steps in opencode

## Open a project folder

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

For real work, use a separate folder for each task: one project = one folder.
Click the project name under the text box (or press **Ctrl+Shift+O**; macOS:
**Cmd+Shift+O**), then **Add project**, and choose or create your folder. The
exercises show this step by step, with pictures:
[Create a project folder](../02-session-1-chatbot-to-agent/10-project-folder.md).

## Ask the first question

Type a task in the text box and press **Enter**. Start with a question that
changes nothing:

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

If you see the error *"not available for grant 'N'"*, the grant behind your key cannot use the
default model. Pick **Gemma 4 31B (PLGrid)** in the model list, or ask the PLGrid
Helpdesk for access.

> [!IMPORTANT]
> The model list also contains free models run by opencode, among them a
> **DeepSeek V4.1 Flash** without "(PLGrid)". Use only the models that end with
> **(PLGrid)**.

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

← Previous: [2. Set up opencode and llmlab](02-setup-opencode-llmlab_a.md) · [Overview](README.md) · Next: [4. Check that Python is installed →](04-check-python.md)
