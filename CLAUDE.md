# Guidelines for creating content in this repo

This repo holds materials for a one-day hands-on training, **Agentic Coding for
Research**, using **opencode** and **llmlab at Cyfronet**. It takes place on
16 December 2026 at the Faculty of Physics, University of Warsaw. The materials
started as a copy of the KISD lectures (`kisd-2026-agents-coding`) and are
adapted for this audience.

## 1. Audience

Researchers who already write some code or analyse data: mostly physicists,
plus chemists, biologists and geoscientists from Warsaw institutes. The range:

- Most do computational work regularly: Python, C++, ROOT, MATLAB, R,
  simulations, often on Linux or a computing cluster. Many use Git.
- About one in five are lab researchers who mostly use GUI tools and rarely open
  a terminal.
- Expect a mix of **Windows, macOS and Linux** laptops, with a larger share of
  macOS and Linux than in a typical doctoral-school course.

Write so that both groups are served:

- **The main path uses the opencode desktop app (GUI)**, not the terminal
  interface. Keep terminal steps few, and say where to open the terminal on each
  system.
- **Do not explain basics in the main path.** Keep it short. Put background
  (what a terminal is, what PATH is, what a virtual environment is) in
  collapsible "Explain" sections and extras in "Going further" sections, so
  experienced readers can skip them and the others can open them.
- **Treat Windows, macOS and Linux as equals.** Where steps differ, give each
  system its own clearly labelled variant (for example a small table, or one
  short subsection per system), in the order Windows, macOS, Linux. Do not hide
  macOS and Linux in a footnote. On Windows use PowerShell (WSL only as an
  option); on macOS the Terminal app with zsh; on Linux bash.
- Define jargon on first use (agent, token, prompt, repo, environment).
- State the expected output after each step, so a beginner can tell whether it worked.
- Say what to do when a step fails: the most common errors and their fixes.

## 2. Copy-paste blocks

- **One command per code block.** Never put two commands in one block, even when
  they belong together. Each block is copied and pasted on its own.
- Put the explanation **outside** the block, before or after it.
- Do not include prompt characters (`$`, `>`, `PS>`) inside the block. They break copy-paste.
- Do not include output in the same block as the command. Show the expected
  output as a **screenshot** of the terminal or app, not as a code block: a code
  block gets a copy button on GitHub and invites copying the output.
- Do not use line continuations (`\`, `` ` ``) to make one long command look like
  several. Prefer a single line, or a script file.
- Label the shell above each block when it matters (PowerShell, bash).
- Prompts meant for the agent follow the same rule: one prompt per block.
- **Keep lines in prompt blocks under 80 characters.** GitHub does not wrap code
  blocks, so a long line is cut off and the reader cannot see the whole prompt
  before pasting it. Break a prompt at the end of a sentence or clause; the
  agent reads line breaks as spaces. Commands cannot be broken this way (no line
  continuations), so a long command line is an exception. So is a long web
  address inside a prompt: put it on its own line.

Example of the right form:

Create the project folder:

```powershell
mkdir research-demo
```

Go into it:

```powershell
cd research-demo
```

## 3. Folder READMEs

- **Every folder has a short `README.md`** that says what is in it and in what
  order to read it. Keep it short: one or two sentences, then a table of the
  files with one line each.
- When you add, rename or remove a file, update the README of its folder and the
  main `README.md`.
- End each folder README with a link back to the main README.

## 4. Order of pages

- Top-level folders have a two-digit prefix in the order participants use them:
  `01-getting-started/`, then one folder per session of the plan of the day
  (`02-session-1-data-analysis/`, `03-session-2-literature/`, `04-session-3-extending-agents/`) and
  `05-after-the-training/`. Files that pages show or download
  (screenshots, settings files) go in an unnumbered subfolder of the folder that
  uses them: `01-getting-started/images/`, `01-getting-started/config/`.
- Pages in every top-level folder have a two-digit prefix in reading order:
  `01-chatbot-or-agent.md`, `03-first-steps.md`, … One page covers one
  stage of the setup or one exercise.
- The setup is the exception: parts 2 and 4 are each a pair of parallel pages
  with the same number and the same result. The `_a` page is the preferred,
  short way, where a script or the agent does the work
  (`02-setup-opencode-llmlab_a.md`, `04-check-python_a.md`); the `_b` page does
  the same by hand, step by step (`02-setup-opencode-llmlab_b.md`,
  `04-check-python_b.md`). Keep each pair in step: a change to what one does
  goes into both.
- In the text, call the numbered pages of `01-getting-started/` **parts**
  ("part 2 of Getting started", "part 2b, step 3.2"). The three sections of
  part 2b are **stages** ("part 2b, stage 2"), so they are not mixed up with
  the parts.
- On page `02-setup-opencode-llmlab_b.md` Windows is the main path, with Windows screenshots; macOS
  and Linux get folded sections under each step. This is the only place where
  the systems are not treated as equals.
- Exercise pages are numbered by session: the first digit is the session (1
  to 3, or 4 for after the training), the second the order within it: `11-pendulum.md`, `23-literature.md`. The
  exercise label matches the file: *Exercise 2.3*. Keep the table in each session folder's
  `README.md` and the main `README.md` in step. A data folder used by several
  sessions (such as `wiki/`) lives in the first session that uses it.
- Images in `01-getting-started/images/` start with the number of the page that uses them,
  then the step: `02-endpoint-2-mkdir.png`.
- Embed wide screenshots (browser pages, app windows) with
  `<img src="..." alt="..." width="700">`, so they line up with the tables
  instead of filling the whole page width.
- End each page with a navigation line after `---`:
  `← Previous: [..] · [Overview](README.md) · Next: [.. →]`.
- When you insert, remove or reorder a page, renumber the files and fix every
  link to them, including the previous/next lines.
