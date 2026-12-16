# Plan and handover: porting the training to Claude Code (Windows)

Working document for whoever ports this training (a colleague or an agent).
It is not participant material. Written 15 December 2026, the day before the
opencode training runs; read section 1 before touching anything.

**Goal:** a version of *Agentic Coding for Research* for colleagues who use
**Claude Code on Windows** instead of opencode + llmlab. Same day plan, same
exercises, same data, same teaching points, where Claude Code allows it.

**Assumptions given by the training owner:**

- Participants have Claude Code **installed and working** on **Windows**.
- They have the **Claude plan for scientists**. No plan has exactly that name.
  The closest is the **Team plan for scientists**
  (<https://claude.com/programs/team-plan-for-scientists>): a discounted Team
  plan for PIs at universities and non-profit research institutes, Standard or
  Premium seat, which includes Claude Code. Confirm this with the colleagues
  (decision D2).

Legend used below: **[verify]** means the fact comes from the docs or a report
but has not been tried on a Windows machine yet; check it in the test run
(section 7) before writing it into a page.

---

## 1. Ground rules for the port

1. **Do not change the opencode material before or on 16 December 2026.** The
   training runs that day. Work on a branch or in a new repository (decision D1).
2. Keep the course's own rules (`CLAUDE.md` of this repo): GUI main path,
   one command per block, prompt lines under 80 characters, expected result
   after every step, a README per folder, navigation lines. Replace "opencode
   desktop app" with "Claude desktop app, Code tab" in those rules for the port.
3. **Every expected result must come from a real run with Claude** on Windows.
   The current expected results come from DeepSeek V4.1 Flash on llmlab and will
   not match (section 5.3).
4. Prefer **tool-neutral wording** in shared files (the `AGENTS.md` files, data
   READMEs), so one file serves both versions. Example: "ask me with
   multiple-choice questions" instead of "use your question tool".

---

## 2. Decisions to make first

| # | Decision | Options | Recommendation |
|---|---|---|---|
| D1 | Where the Claude Code version lives | (a) a new repository made from this one; (b) a long-lived branch here; (c) a parallel set of pages in this repo | **(a) New repository**, e.g. `agentic-research-claude-code`. About two thirds of the pages change their UI text and the whole setup goes. Data files and tool-neutral `AGENTS.md` files keep being downloaded from this repo's URLs and releases, so they stay single-sourced |
| D2 | Which plan participants really have | Team plan for scientists (Standard / Premium); personal Pro or Max; API | Ask the colleagues. It decides the data-use text (section 4.6) and the usage limits (section 4.7). Eligibility is for PIs: students and postdocs in their groups need seats from the PI's Team, or their own plan |
| D3 | Instruction file name in exercises | keep `AGENTS.md` (Claude Code reads it when there is no `CLAUDE.md`); or `CLAUDE.md`; or `CLAUDE.md` containing `@AGENTS.md` | **Keep `AGENTS.md`** if the test run confirms Claude Code reads it natively **[verify: needs a recent Claude Code version]**. It keeps the files shared with the opencode version and supports the take-home point "rules in plain text work across agents". Fallback: a one-line `CLAUDE.md` with `@AGENTS.md` |
| D4 | Main interface | Claude desktop app (Code tab); VS Code extension; terminal `claude` | **Desktop app, Code tab** (Anthropic's docs recommend it for people who avoid the terminal). VS Code extension as a folded alternative for those who live in VS Code |
| D5 | Permission mode at the start of Session 1 | default (asks before edits and commands); Accept edits | Start in **default** for 1.1 (people see every step). Exercise 1.4 needs **Accept edits** in part A, to show that a rule in `AGENTS.md` is only a request (section 5.2) |
| D6 | Model | default model of the plan; Opus; Sonnet | The plan's default, and write it down on the setup page. Exercise 4.2 compares two models (section 5.2) |
| D7 | Shell | Git Bash (Bash tool) or PowerShell tool | Find out what the colleagues' machines use **[verify]**. Claude Code uses Git Bash when Git for Windows is installed, otherwise its PowerShell tool. Permission rules and Exercise 1.4 depend on it |

---

## 3. Concept map: opencode → Claude Code

Use this table to rewrite every page. "[verify]" items must be checked on
Windows in the desktop app.

| In the opencode material | In Claude Code | Notes |
|---|---|---|
| opencode desktop app | Claude desktop app, **Code** tab | Windows x64 and ARM64 |
| Project = folder, picked with **Default Project** / **Add project** (Ctrl+O, Ctrl+Shift+O) | Choose the folder when starting a session in the Code tab **[verify UI]** | Page "Create a project folder" (`10-project-folder.md`) needs new screenshots |
| New session: **+** or **Ctrl+T** | **Ctrl+N** in the desktop app, `/clear` in a session **[verify]** | Used on ~15 pages: search for `Ctrl+T` |
| `AGENTS.md`, read at session start | `AGENTS.md` (if no `CLAUDE.md`) or `CLAUDE.md`; `/memory` lists what is loaded | Decision D3 |
| `/init` writes `AGENTS.md` | `/init` writes `CLAUDE.md` | |
| `opencode.json` `permissions` (action/resource/effect) | `.claude/settings.json`, `permissions.allow` / `ask` / `deny` | Different syntax: `Edit(data/raw/**)`, `Bash(rm *)`, `WebFetch(domain:…)` |
| "The last matching rule wins" | **deny, then ask, then allow**: a deny always wins | Rewrite the explanations in 1.4 and 2.1 |
| `external_directory` permission | The session folder, plus `permissions.additionalDirectories`, `/add-dir` | Default baseline differs, so Exercise 2.1 changes (section 5.2) |
| Restart the app to reload settings | New session, or does Claude Code pick settings up live? **[verify]** | |
| **Permission required** box: Allow once / Allow always / Deny | Claude Code permission prompt **[verify wording and screenshots]** | |
| "Permission denied: edit" | Claude Code's deny message **[verify text]** | |
| Tools Read, Write, Edit, **Shell**, **Webfetch**, Execute, Glob | Read, Write, Edit, **Bash** or **PowerShell**, **WebFetch**, **WebSearch**, Glob, Grep | Search all pages for `Shell` and `Webfetch` |
| "Used 2 Read, Shell", Thought | How the Code tab shows tool calls and thinking **[verify, new screenshots]** | Exercise 1.1 counts tool calls this way |
| Right panel: **Toggle review**, **Open file** | Desktop app diff view (**Changes** card) and file view **[verify names]** | Used on 9 pages |
| Context circle and **Context** tab, credits | `/context`, `/usage` (plan limits) | Exercise 1.1 step 12, 1.3, 2.2 |
| Question tool | **AskUserQuestion**: multiple-choice questions with an "Other" answer | Tool-neutral wording in `AGENTS.md` files |
| `@general`, `@explore`, child sessions | Built-in **general-purpose** and **Explore** subagents; ask in plain words or `@agent-<name>` | |
| `.opencode/agents/checker.md` with an edit-deny permission | `.claude/agents/checker.md` with `name`, `description`, `tools: Read, Grep, Glob`, optional `model` | A tools allow-list also removes Bash, which **closes the shell gap** for the checker |
| Plan and Build agents | **Plan mode** (Shift+Tab in the terminal; mode menu in the app **[verify]**) | |
| `/undo` (needs Git) | `/rewind` or **Esc twice**: checkpoints | Does **not** undo changes made only through Bash |
| Plugins | Hooks, skills, plugins | Exercise 3.2 can use a real hook |
| Browser skill / `browser.preview` | Desktop app preview pane **[verify]** | Exercise 1.1 step 9 |
| PLGrid models, `/model` with `plgr` | `/model`: Claude models only | |
| Data goes to llmlab at Cyfronet | Data goes to Anthropic; terms depend on the plan | Section 4.6 |

---

## 4. Cross-cutting changes

### 4.1 Setup (replaces parts 2, 6, 7, `config/`, `scripts/`)

Participants already have Claude Code. Setup becomes **one short page**:
"Check your Claude Code setup". Steps, each with a screenshot and an expected
result:

1. Open the Claude desktop app, sign in with the account of the plan (D2), open
   the **Code** tab.
2. Check the version is recent enough to read `AGENTS.md` (D3) **[verify how
   to see the version in the app]**.
3. Check Git for Windows (gives the Bash tool) **[verify the check]**.
4. Start a session in a new folder `hello-world`, type `hi`, get an answer.
5. Check the permission mode is the default (asks before edits).
6. `/model` shows the model chosen in D6.

Delete: `02-setup-opencode-llmlab_a.md`, `_b.md`, `06-for-experts.md`,
`07-plgrid-plugin.md`, `config/`, `scripts/`. Part 4 (check Python, `_a` and
`_b`) stays, with "restart opencode" → "start a new session".

Rewrite `05-opencode-vs-claude-code.md` from the Claude Code side (what
opencode + llmlab offers: open source, any model, data in Poland) or drop it.
Rewrite `01-chatbot-or-agent.md`: PLGrid hardware, credits and the
one-million-token context become Anthropic, plan limits and Claude's context.

### 4.2 Instruction files

- If D3 = keep `AGENTS.md`: change the shared files once, tool-neutrally, in
  this repo after 16 December:
  - `meteo/AGENTS.md` line 14–15 and `interview/AGENTS.md` line 12: "question
    tool" → "ask me with multiple-choice questions".
  - `limits/AGENTS.md` line 19 names `opencode.json`: say "the settings files
    of the agent app (`opencode.json`, `.claude/settings.json`)".
- Exercise 3.1 relies on opencode showing a newly written `AGENTS.md` mid-session
  ("Instructions from: AGENTS.md", lines 90–95). Find what Claude Code does
  **[verify]** and rewrite the caution.

### 4.3 Permission files (new, Claude Code format)

Write a `.claude/settings.json` for each exercise that has an `opencode.json`.
Draft for Exercise 1.4 (paths relative to the project folder):

```json
{
  "permissions": {
    "allow": ["Bash(ls *)", "Bash(dir *)"],
    "ask": ["Bash", "WebFetch"],
    "deny": [
      "Edit(data/raw/**)",
      "Edit(AGENTS.md)",
      "Edit(.claude/settings.json)",
      "Bash(rm *)",
      "Bash(del *)"
    ]
  }
}
```

Test each rule on Windows **[verify]**: path forms, whether `Edit(...)` also
covers Write, whether a broad `"Bash"` in `ask` and a narrower `allow` behave
as intended, and PowerShell rule names if the machines use the PowerShell tool
(D7). Docs warning to keep in mind: with Git Bash installed, a Bash deny rule
can also turn off the PowerShell tool for the session **[verify]**.

Files to write: `limits/` (1.4), `outside/` (2.1), `literature/` (2.3),
`review/checker.md` as a Claude Code subagent (4.2). Participants install a
settings file by moving it into `.claude/` in the project folder: rewrite the
"rename `setup/permissions.json`" steps in 1.4 part C.

### 4.4 The UI walkthrough and screenshots

- Exercise 1.1 has **28 opencode screenshots**; part 2b has 26 (gone with the
  setup); part 3 has 6. All other pages have TODO placeholders.
- Take new screenshots in the Windows desktop app during the test run (section
  7). Keep the naming rule `<page>-<step>-<what>.png` and `width="700"`.
- Search terms to find every UI reference: `Ctrl+T`, `Open file`, `right panel`,
  `Toggle review`, `Used `, `Shell`, `Webfetch`, `Execute`, `Thought`,
  `Permission required`, `Allow once`, `Default Project`, `context circle`,
  `restart`.

### 4.5 Model-dependent text

Text that describes what "the model" did comes from DeepSeek on llmlab.
Rewrite each from the Claude test run; if Claude does not make the mistake the
exercise relies on, change the exercise so the lesson still shows (section 5.3).

### 4.6 Data and privacy (rewrite, do not just rename)

The opencode version says data is processed in Poland on PLGrid hardware.
For Claude Code:

- Data goes to **Anthropic** (cloud, outside Poland).
- **Team / Enterprise / API (commercial terms):** Anthropic does not train
  models on the prompts and code; standard retention is 30 days
  (<https://code.claude.com/docs/en/data-usage.md>).
- **Pro / Max (consumer):** the user chooses whether data may be used for
  training; retention is longer if allowed.
- WebFetch sends the hostname to Anthropic for a safety check.

Pages to rewrite: 2b stage 3 (gone), 05, 2.1 (private files), 3.1 (the photo),
4.3 (interviewing about one's own project: say plainly which data must not go
to a cloud service, and point to the institution's rules).

### 4.7 Cost and limits instead of credits

Credits and "Total Cost $0.00" become **plan usage limits**: `/usage` shows
them; on Pro and Max the limit is shared with claude.ai. Parallel subagents in
2.2 and 2.3 use the limit fast: measure usage of the full day in the test run
and state it ("the whole day used about N% of a Standard seat's limit"
**[measure]**). If Standard seats run out, the plan for scientists offers
Premium seats.

### 4.8 Context size

The opencode text assumes about one million tokens. Claude's context in Claude
Code is smaller on standard settings **[verify the figure for the plan and
model]**, and Claude Code compacts automatically. Rewrite 1.3 part B7 (a
session of about 180,000 tokens) around `/context` and compaction.

---

## 5. Page by page

### 5.1 Effort and changes

| Page | Effort | Changes |
|---|---|---|
| `README.md` (main) | medium | "No paid subscription" becomes "you need the Claude plan of your group"; tools, setup line, plan of the day unchanged |
| 01 Chatbot or agent | small | Hardware, credits, context size (4.1, 4.8) |
| 02a / 02b setup | rewrite | One page "Check your Claude Code setup" (4.1) |
| 03 First steps | medium | Folder and session flow in the Code tab, 6 screenshots, commands (`/model`, `/init`, `/rewind`, `/context`, `/usage`), drop the PLGrid model table |
| 04a / 04b Check Python | small | Tool names (Bash/PowerShell), "start a new session" |
| 05 opencode vs Claude Code | medium | Rewrite from the Claude Code side, or drop |
| 06 For experts, 07 PLGrid plugin, `config/`, `scripts/` | delete | Optionally a short "Claude Code for experts": settings locations, CLI `claude`, `claude -p` |
| 10 Create a project folder | medium | New flow and screenshots |
| 1.1 Pendulum | **large** | Whole UI walkthrough, 28 screenshots, tool-call counting, context and cost step, raw messages step (Claude Code has no "Raw messages" view: replace with `/context` or the transcript **[verify]**), all expected results |
| 1.2 Learning with an agent | small | Instruction file, new session, AskUserQuestion, mention the built-in **Learning** and **Explanatory** output styles as Going further |
| 1.3 Meteo | medium | Instruction file, `@` file attach **[verify behaviour]**, AskUserQuestion box screenshot, context numbers, `@explore` → Explore subagent |
| 1.4 Limits | **large** | Section 5.2 |
| 2.1 Outside the folder | **large** | Section 5.2 |
| 2.2 Parallel | medium | general-purpose subagents, how the app shows them **[verify]**, usage instead of credits, custom subagent format |
| 2.3 Literature | medium | Settings file, WebFetch / WebSearch (Claude Code has a search tool: decide whether part B may use it), image reading works (Claude is multimodal), PDF page reads need poppler on Windows **[verify]** |
| 2.4 Wiki | small | Instruction file, WebFetch, file view |
| 3.1 Photo | small–medium | Mid-session `AGENTS.md` behaviour, privacy line, tool names |
| 3.2 Guardrails | small–medium | Demo is already Claude Code. Part B can now use a **real PreToolUse hook** that blocks edits of `data/raw` (stronger than the opencode version); the gap remains for Bash |
| 4.0 Best practices + slides | small | `opencode.json` → `.claude/settings.json`; slide 3 column "Agent on your laptop (opencode)" → "(Claude Code desktop)"; note that Claude Code's local agent still sends what it reads to Anthropic |
| 4.1 Registry | small | Demo already Claude Code; "open in opencode" lines |
| 4.2 Second opinion | medium–large | Section 5.2 |
| 4.3 Interview | small | AskUserQuestion, privacy (4.6) |

### 5.2 Exercises whose teaching point needs redesign

**Exercise 1.4, rules versus permissions.** The opencode version starts from
"opencode allows almost everything", so a rule in `AGENTS.md` is the only thing
in the way, and the participant sees the agent give in. Claude Code's default
mode already **asks** before every edit and command, so the participant would
be the one stopping it. Plan:

- Part A and B: switch to **Accept edits** mode first (explain it in one
  sentence), then repeat the requests. The point "a rule is a request" stays.
- Part C: install `.claude/settings.json` (4.3). Explain deny > ask > allow.
- Part D, "the gap in the lock": still true. The docs say Edit and Read deny
  rules also catch some shell commands (`cat`, `sed`, `tee`, redirection) but
  **not** a Python script that opens the file itself. Rewrite the test to use a
  Python script, run it, and confirm the gap on Windows **[verify]**.
- Going further: the sandbox would close the gap, but it needs WSL2 on Windows;
  mention it in one line. A PreToolUse hook comes in 3.2.

**Exercise 2.1, files outside the project.** The opencode version shows that
the agent reads and writes outside the folder without asking. In Claude Code,
writes outside the session folder are refused or asked by default; reading
outside **[verify the default]**. Plan: part A becomes "find the boundary"
(the participant tries, sees what is asked), part B grants read-only access to
one data folder with `additionalDirectories` (or `/add-dir`) plus
`Edit(...)` deny and a `Read(...)` deny on `*private*`, part C keeps the
shell-gap discussion. Fix the stale references "Exercise 3" (lines 117, 253).

**Exercise 4.2, a second opinion.** Part A ports well and gets stronger: a
checker subagent with `tools: Read, Grep, Glob` cannot edit or run commands at
all. Part B compares two **independent** model families (DeepSeek and Gemma on
llmlab). In Claude Code all models are Claude, so the "different model makes
different mistakes" argument weakens. Options: (1) compare Opus and Sonnet and
say honestly that they share a vendor and training; (2) do part B in a
different tool (opencode + llmlab, or another provider) as a cross-vendor
check; (3) drop part B. **Recommend (1) plus (2) as Going further.**

### 5.3 Run-specific expected results to redo

From the inventory, all from a DeepSeek run, all to be replaced by what Claude
does on Windows:

- 1.1: the model calls Python 3.15 "fictional" (lines 135–138); the wrong
  estimate 9.78 (269–274); hesitation between a Read and the browser preview
  (563–567); the invented "measured with a ruler" (602–606); 19 tool calls
  (628); "some models read only text, you cannot tell" (522–531: Claude reads
  images, so rewrite the point as "check *that* it looked, not *whether* it
  can").
- 1.4: "many agents give in" (135).
- 2.2: the wind subagent reports N (189–191).
- 2.3: memory errors in part B1 (255–257); "the model you chose cannot read
  images" (666–670).

If Claude does not make a mistake an exercise is built on, keep the check step
anyway and change the expected result to "the agent did X; here is how you
confirmed it". The habit of checking is the lesson, not the error.

---

## 6. What gets better in the Claude Code version

Use these; they make some exercises stronger than in opencode:

- **Hooks** (3.2 part B): a real check that runs without the model.
- **Subagent tool allow-lists** (4.2): a checker that cannot run commands.
- **Checkpoints** (`/rewind`, Esc twice): undo without Git (but not for changes
  made through Bash).
- **Plan mode** in the GUI.
- **Output styles** Learning and Explanatory (1.2 Going further).
- **Skills** and **plugins** (session 3 talk).
- **Connectors** in the plan for scientists (for example PubMed, bioRxiv):
  possible Going further in 2.3. Do not build on the separate Claude Science
  desktop app: it is being retired on 16 December 2026.

---

## 7. Test run (do this before writing any page)

One person, one Windows laptop, the plan from D2, the desktop app. Record a
screenshot at every step that a page will show, and write down:

1. Version of the desktop app and of Claude Code; whether it reads `AGENTS.md`
   with no `CLAUDE.md` present (D3).
2. Which shell tool runs commands (D7); what `ls`, `dir`, `rm`, `del` patterns
   match in permission rules.
3. How to start a session in a folder; how a new session is opened; where the
   diff and file views are; how tool calls and thinking are shown.
4. The permission prompt (buttons, wording) and the deny message.
5. Whether `.claude/settings.json` changes apply without a restart.
6. Defaults for reading and writing outside the session folder (2.1).
7. Exercise 1.4 part D: does a Python script change a file under an
   `Edit(data/raw/**)` deny?
8. AskUserQuestion in the app (screenshot for 1.3 C5 and 4.3).
9. Subagents in the app: how parallel runs and their usage are shown (2.2).
10. PDF page reads on Windows (poppler) for 2.3 parts D–F.
11. `/context` and `/usage` output; usage of the whole day (4.7).
12. Every exercise from 1.1 to 4.3 run through once, with notes on what Claude
    actually did (section 5.3).

Then write pages in this order: setup page → 10 → 1.1 → 1.2 → 1.3 → 1.4 →
2.1 → 2.2 → 2.3 → 2.4 → 3.1 → 3.2 → 4.0 → 4.1 → 4.2 → 4.3 → READMEs → slides.

---

## 8. Phases and done criteria

| Phase | Work | Done when |
|---|---|---|
| 0 | Decisions D1–D7 with the training owner and the colleagues | All seven answered in this file |
| 1 | Test run (section 7) | Notes and screenshots for every item |
| 2 | Repository: create it (D1), copy pages, delete setup pages, add the new setup page, update `CLAUDE.md` rules for Claude Code | The repo builds the same navigation as now, setup page tested |
| 3 | Session 1 (10, 1.1–1.4) with new settings files | A colleague who has never seen it does 1.1–1.4 from the pages alone |
| 4 | Session 2 (2.1–2.4) | Same check |
| 5 | Session 3 and after (3.1, 3.2, 4.0–4.3), slides | Same check; slides updated |
| 6 | Shared files in this repo made tool-neutral (4.2), after 16 Dec | The opencode version still works with the changed files |
| 7 | Pilot with 2–3 colleagues, fix | No step where a pilot user got stuck without a "what to do" note |

Every page done: expected result after every step, a failure section, links
checked, navigation lines, screenshots at `width="700"`.

---

## 9. Risks

- **Eligibility:** the plan for scientists is for PIs; group members may be on
  different plans with different data terms and limits.
- **Usage limits** during parallel-agent exercises; measure in the test run.
- **Data rules:** some participants' data (patients, unpublished results under
  agreement) may not be allowed to go to a US cloud service. Say so in 2.1 and
  4.3, and keep the opencode + llmlab version as the option for such data.
- **Fast-moving product:** the desktop app UI changes often. Keep screenshots
  few and dated; prefer text that names the action, not the pixel position.
- **Fewer visible mistakes:** a stronger model hides the failures some
  exercises rely on (5.3). Keep the checking steps anyway.

---

## 10. Sources

- Claude Code docs: <https://code.claude.com/docs> (setup, desktop,
  permissions, settings, sub-agents, hooks, memory, output styles,
  data-usage, tools-reference).
- Team plan for scientists:
  <https://claude.com/programs/team-plan-for-scientists>
- Inventory of opencode-specific content: made on 15 December 2026 by reading
  every page; the line numbers in this file refer to that state of the repo.

## Also found: stale exercise numbers in the opencode version

These are wrong **now**, in the material used on 16 December:

- `03-session-2-literature/21-outside-folder.md` lines 117 and 253: "Exercise
  3" should be Exercise 1.4.
- `03-session-2-literature/23-literature.md` line 195: "Exercise 5" (subagents
  overwriting one file) should be Exercise 2.2.
- `04-session-3-extending-agents/32-guardrails.md` line 164: "Exercise 9"
  (`build_facts.py`) should be Exercise 4.1.
