# Report: the tools weren't made for us

Source material for slides on good and bad practice with everyday tools
(browser-first and standalone), and what it means for research and for work
with AI agents. It collects every fact from a working conversation of
14–15 December 2026, in one place, so slides can be made from it.

**How to read the sources.** Facts marked **[check]** were given from memory
or from a single search result. They are well known, but check them against
the original before they go on a slide. Facts with a link were read from that
page on 15 December 2026.

A first version of the deck already exists:
`05-after-the-training/slides/tools-not-made-for-us.pptx` (5 slides, speaker
notes with sources), with the text version
`05-after-the-training/40-best-practices.md`. Section 9 describes it.

---

## 1. The main message

Almost none of the tools researchers use were built for research. Python,
Excel, Git, webmail, cloud drives and coding agents came from business,
teaching or software engineering. They become good research tools when we
**add a layer** that brings in the norms of science:

- raw data stays untouched;
- every number comes from code;
- every claim has a source;
- someone else can repeat the work.

In this training the layer is `AGENTS.md` (rules), `opencode.json`
(permissions), scripts, handover files (`PLAN.md`, `NOTES.md`) and independent
checks.

The risks of browser-first habits come from four confusions:

| People confuse | with |
|---|---|
| **access** | **ownership** |
| **sync** | **backup** |
| **convenience** | **a record** |
| **one account** | **one point of failure** |

---

## 2. Browser-first and standalone tools: good and bad practice

Context: many participants are browser-focused. They prefer webmail (Gmail)
to Thunderbird, Claude in the browser (even when it runs code in the cloud or
connects to their machines), Google Drive to desktop Microsoft Office, and
cloud sync (OneDrive) to backups.

| Area | Good practice | Bad practice |
|---|---|---|
| **Webmail** (Gmail, Outlook on the web) | Two-factor login. Mail in an account you control. A regular export (Google Takeout, PST or mbox export), or an IMAP client that keeps a local copy. | The mailbox is the only copy of everything. Email used as a file store, a to-do list or version control (`final_v3_REALLY_final.docx`). |
| **Local mail client** (Thunderbird) | IMAP, so the server and the laptop each have a copy. Works offline. Easy to export. | POP that deletes mail from the server, so the only copy is on one laptop with no backup. |
| **Google Docs / Sheets** | Live co-editing, comments, version history. Good for drafts and short-lived shared work. | Treating `.gdoc` / `.gsheet` as files: they are **links** to Google's servers and cannot be opened without Google. A spreadsheet used as a database or a lab notebook. "Anyone with the link" sharing for unpublished or personal data. |
| **Desktop Office** | Real files in a format that other programs can read. | Excel changing data silently: gene names turned into dates, leading zeros dropped, long IDs turned into scientific notation (section 3). |
| **Cloud sync** (OneDrive, Google Drive, Dropbox) | Reaching files from several devices, **alongside** a separate backup. | **Sync used as backup.** A deletion, a corrupted file or ransomware is copied to every device within seconds, and the recycle bin keeps files only for a limited time. Conflict copies that nobody notices. A `.git` folder or a Python `.venv` inside the synced folder: file locks and online-only placeholder files break the tools. |
| **Claude / ChatGPT in the browser** | Questions, explanations, drafting text. | Pasting data into the chat: it loses its source, is cut to fit, and may break data-protection rules. The chat history as the only record of an analysis. Asking the model to compute or to cite from memory instead of writing code or reading sources. |
| **Identity** | Separate recovery options. Knowing which services depend on which account. | One account (Google or Microsoft 365) holds mail, files and "Sign in with…" for everything else. A lock-out, or an outage, stops all of it at once. |

**Outages.** A large Microsoft outage recently took email and OneDrive down
together, for many organisations at once. **[check: add the date and scope
from Microsoft's service-health history or a news report]**

**A risk specific to researchers: the institutional account ends with the
contract.** At the end of a PhD or postdoc, the university's Google or
Microsoft 365 account is deleted, and the mail, the Drive and the "shared with
me" links go with it. People usually notice after it is gone.

**A practical risk for the training day.** On Windows, **Documents and Desktop
are often redirected to OneDrive** without the user knowing (Microsoft calls
this Known Folder Move). Participants who create project folders there get
`.venv` and `data/raw` synced: slow installs, locked files, "file is
online-only" errors. Advice: keep project folders outside OneDrive, for
example in `C:\research\`. Community sources report that OneDrive can corrupt
`.venv` folders; Anthropic's Claude Code documentation does not cover it.
**[check]**

---

## 3. Excel and gene names

### The story

| Year | What happened | Source |
|---|---|---|
| 2004 | First report: Excel's default import turns gene symbols into dates. **SEPT2** (Septin 2) becomes *2-Sep*, **MARCH1** becomes *1-Mar*. RIKEN clone identifiers such as `2310009E13` become numbers like *2.31E+13*. It happens silently on opening; saving makes it permanent. | Zeeberg et al., "Mistaken identifiers: gene name errors can be introduced inadvertently when using Excel in bioinformatics", *BMC Bioinformatics* **[check]** |
| 2016 | Supplementary files of genomics papers 2005–2015 screened: **about one in five** papers with gene lists in Excel had damaged gene names. | Ziemann, Eren, El-Osta, "Gene name errors are widespread in the scientific literature", *Genome Biology* **[check: ~20%]** |
| 2020 | The HGNC, which names human genes, published new guidelines and **renamed the affected genes**, for example **SEPT2 → SEPTIN2**, **MARCH1 → MARCHF1**. Stated reason: to avoid errors from automatic conversion in data software. Geneticists changed their nomenclature because the spreadsheet did not change. | Bruford et al., "Guidelines for human gene nomenclature", *Nature Genetics* **[check: number of genes renamed, reported as about 27]** |
| 2021 | Follow-up: the problem had grown; roughly **30%** of papers with gene lists in Excel were affected. | Abeysooriya et al., "Gene name errors: lessons not learned", *PLOS Computational Biology* **[check: ~31%]** |
| 2023 | Microsoft added an Excel setting to switch off automatic data conversion (dates, leading zeros, long numbers, the letter E between digits). You have to find it and switch it off. | Microsoft 365 release notes **[check]** |

### Other well-known spreadsheet failures

- **Reinhart and Rogoff (2010), "Growth in a Time of Debt".** An influential
  macroeconomics paper whose averaging formula left out several countries.
  Found in 2013 by a graduate student, **Thomas Herndon**, who tried to
  reproduce the result. **[check]**
- **UK COVID-19 testing (2020).** About **16,000** positive cases were left out
  of contact tracing: a pipeline saved data in the old `.xls` format, which
  holds only **65,536 rows**, and extra rows were dropped without a warning.
  **[check]**
- **Statistical accuracy.** McCullough and Wilson published a series of papers
  (from 1999) showing inaccurate statistical functions and a weak random
  number generator in Excel; some have since been fixed. **[check]**

### Why a spreadsheet is a poor primary analysis tool

The point is not that Excel was made for accountants. Python, R and MATLAB
were not made for physics either (section 4). The problem is the way of
working that a spreadsheet invites:

| Spreadsheet habit | What it breaks |
|---|---|
| Data and calculations in the same cells | You cannot tell raw values from derived ones: the `data/raw` principle in reverse |
| Silent type guessing (dates, numbers, leading zeros) | Data changes without anyone deciding to change it |
| Manual steps: sort, copy, paste, drag a formula | Not recorded, not repeatable, easy to apply to the wrong range (Reinhart and Rogoff) |
| Logic hidden in cells | Nobody reviews formulas the way they review a script |
| Meaning in formatting ("red = outlier") | Lost on export to CSV, invisible to programs |
| Limits: 1,048,576 rows, 15 significant digits | Truncation without an error |

### The fair counterpoint: spreadsheets done well

Spreadsheets are good for **entering and looking at data**, and lab
researchers (about one in five of the audience) will keep using them. The
reference: **Broman and Woo, "Data Organization in Spreadsheets", *The
American Statistician* 72 (2018)**:

- one thing per cell; one rectangle of data per sheet;
- ISO dates (`2026-12-16`);
- no empty cells meaning "same as above";
- no meaning in colour;
- a data dictionary on a separate sheet;
- no calculations in the raw-data file;
- save a plain-text CSV copy.

Message for that group: use the spreadsheet to enter and view data, and code
to analyse it.

### What it means for work with an agent

1. **Silent type guessing is not only Excel.** pandas `read_csv` reads the
   strings `NA`, `null` and `nan` as missing values by default, drops leading
   zeros from IDs read as integers, and guesses each column's type. Lesson:
   declare types, then check them. An `AGENTS.md` rule could say: "read ID and
   gene columns as text; report any column whose type was guessed".
2. **Opening an agent's CSV in Excel and pressing Save can undo the work.**
   Excel rewrites dates and IDs on saving. Open to look, close without saving.
3. **The agent replaces the manual steps, not only the formulas.** An agent
   that writes a script turns hand work into code someone can review. An agent
   that edits a spreadsheet cell by cell, or "fixes" data without a script,
   repeats the problem. That is why Exercise 1.4 denies edits to `data/raw`.
4. **Reproduction catches errors.** Herndon found the Reinhart–Rogoff error by
   reproducing it. The agentic version is the second-opinion checker of
   Exercise 4.2: a separate process that re-derives a result instead of
   trusting it.

---

## 4. Where our tools came from

| Tool | Year | Built for | How it became a science tool |
|---|---|---|---|
| **Fortran** | 1957 | **Scientists**: John Backus's team at IBM wanted formulas to be easy to write ("FORmula TRANslation") | Still the language of climate models and many simulation codes |
| **MATLAB** | late 1970s | Teaching numerical linear algebra: Cleve Moler wrote it so his students at the University of New Mexico could use the LINPACK and EISPACK libraries without writing Fortran | Commercialised by MathWorks (1984), adopted by engineering and control (Simulink), then by physics labs |
| **VisiCalc → Excel** | 1979 → 1985 | **Business**: Dan Bricklin thought up VisiCalc as a Harvard MBA student watching a professor redo financial tables by hand | Never designed for science; came in because it was on every computer |
| **C++** | 1979 ("C with Classes") | Systems programming and simulation software (Bjarne Stroustrup, Bell Labs) | The language of high-performance physics codes, Geant4 and ROOT |
| **Python** | 1991 (started Christmas 1989) | A general scripting and "glue" language: Guido van Rossum at CWI Amsterdam, building on ABC, a teaching language | **Scientists built the layer**: Numeric (1995) → **NumPy** (2006); **IPython** (2001, Fernando Pérez, a physics PhD student); **matplotlib** (2003, John Hunter, a neurobiologist, to stop paying for MATLAB to plot EEG data); **pandas** (2008, Wes McKinney at AQR, a **hedge fund**) |
| **R** | 1993 | **Statistics**: Ross Ihaka and Robert Gentleman (Auckland), a free version of **S** (John Chambers' group, Bell Labs, 1976) | Statisticians designed it for statisticians, so programmers find it odd. Biology came through **Bioconductor** (2001) |
| **ROOT** | 1995 | **Particle physics**: René Brun and Fons Rademakers at CERN | The closest fit to one field, and also the most criticised for its API by its own users |
| **Git** | 2005 | The Linux kernel (Linus Torvalds) | Version control for papers, code and data |
| **TeX** | 1978 | Donald Knuth's own books, because he disliked how they were typeset | LaTeX, the standard for physics and maths papers |
| **Coding agents** (opencode, Claude Code) | 2025 | Software engineers | This training |

**[check]** years and names before putting them on a slide; they are
standard history but were given from memory.

### What decides whether a tool fits

Being "made for the field" does not guarantee a good fit (Fortran, ROOT).
Being made for another field does not rule one out (Python, pandas). What
matters is whether the tool has the properties research needs:

| Property | Why research needs it | Python / R | Excel |
|---|---|---|---|
| Steps written down as text | Someone else can rerun and review the analysis | Scripts | Clicks and cells |
| Data kept apart from processing | Raw data stays untouched | Separate files | Same cells |
| Explicit types and failures | No silent changes | Possible (pandas also guesses) | Guesses by default |
| Open format, free software | Outlasts a licence or an employer | Yes | Partly |
| Extensible by the community | A field can build its own layer | NumPy, Bioconductor, Astropy… | Limited |

Python won in science because researchers could **build their own layer** on
a general, open, text-based language. Excel cannot be extended that way, so
its business defaults ("this looks like a date") stay in charge.

---

## 5. Coding agents bring software-engineering habits

Coding agents are built by and tuned for software engineers. Their defaults
are good for software and can hide findings in research:

| Software-engineering default | What research needs |
|---|---|
| A failing step is a problem to make go away | A failing step may be a **finding**: report it |
| Change the input until the code runs | **Never change the data**; change the code, or ask |
| A passing test means success | A plausible number may still be wrong: check it against physics or sources |
| Tidy up and refactor freely | Keep every step and its history traceable |
| Answer confidently | Say how sure you are, and what it rests on |

One-line example for a slide: *an agent that quietly drops "bad" rows so a fit
converges does to your data what Excel did to gene names.*

The answer is the one scientists gave Python: keep the general tool, add a
layer that brings in the field's norms. NumPy was that layer for Python;
`AGENTS.md`, permissions and checks are a small version of it for agents. In
the training: rules in `AGENTS.md` (1.2, 1.3), the deny on `data/raw` in
`opencode.json` (1.4), checks that run without the model (3.2), an independent
agent that re-derives results (4.2).

---

## 6. Browser chat, local agent, cloud agent

Three questions before any analysis: **where does the code run, where does the
data go, and what is the record of the work?**

| | Chat in the browser | Agent on your laptop (opencode) | Agent in the cloud or remote |
|---|---|---|---|
| Code runs | Not at all, or in the vendor's sandbox | On your laptop, in the project folder | On the vendor's machine, or on yours by remote control |
| Your data | Pasted or uploaded, without its source | Stays in files; what the agent reads goes to the model (here: llmlab at Cyfronet) | Copied to the vendor, or reached with your credentials |
| The record | The chat history | Scripts, `AGENTS.md`, `NOTES.md`, git | A branch or pull request, if you ask for one |
| Service down | Nothing to rerun | The scripts still run without the agent | Work and access stop together |
| Good for | Questions, explanations, drafts | Analysis of data you hold | Long tasks on data that may leave your institution |

A cloud or remote agent can do whatever your credentials allow: apply the same
least-privilege thinking as with SSH keys and cluster accounts.

### Facts about Claude and data (read 15 December 2026)

- **Data terms differ by plan** (<https://code.claude.com/docs/en/data-usage.md>):
  - Pro / Max (consumer): the user chooses whether data may be used to improve
    models; retention is longer if allowed (5 years) than if not (30 days).
  - Team, Enterprise, API (commercial terms): Anthropic does not train models
    on prompts and code unless the customer opts in; standard retention 30 days.
  - WebFetch sends the hostname of each fetched page to Anthropic for a safety
    check.
- **Team plan for scientists**
  (<https://claude.com/programs/team-plan-for-scientists>): a discounted Team
  plan for PIs at universities and non-profit research institutes; includes
  Claude Code; "Claude does not train on your conversations, uploaded files,
  or research data". Eligibility is for PIs; students and postdocs need a seat
  from their PI's Team or their own plan. Prices as shown on the page on 15
  December 2026; promotional pricing "not guaranteed".
- **Claude Science desktop app** is being retired; access ends 16 December
  2026 (January 2027 for Enterprise). **[check]**
- **AI for Science program**: API credits for academic and non-profit
  researchers
  (<https://support.claude.com/en/articles/11199177-anthropic-s-ai-for-science-program>).

---

## 7. Everyday lessons translated to research and agents

| Everyday lesson | Research version | Agentic version | Where the training covers it |
|---|---|---|---|
| Sync is not backup | Raw data is never changed, plus a second copy that does not sync | `deny` on `data/raw`; the agent fixes data only with a script | 1.3, 1.4 |
| Export your data / avoid lock-in | Open formats (CSV, Parquet, Markdown, PNG) instead of `.gsheet`, macro-heavy `.xlsx`, proprietary `.mat`; deposit data with a DOI (Zenodo, or RepOD, run by ICM, University of Warsaw) | opencode is open source and the model can be swapped; `AGENTS.md` is plain text other agents also read; rules in files, not in a vendor's "memory" | part 5 (opencode and Claude Code), 1.2 |
| An outage takes everything down | Can the analysis run without the service? | **The agent writes scripts; the scripts run without the agent.** If llmlab or Claude is down you still have code, `requirements.txt`, `.venv`. A result that exists only in a chat cannot be reproduced | 1.1, 1.3 |
| A chat or mailbox is not a record | Lab notebook; git with commit messages instead of automatic version history | Handover files (`PLAN.md`, `NOTES.md`); a new session starts from files, not chat history | 1.2, 1.3 (A6, B7), 2.4 |
| Do not paste into the chat | Data stays where it is, with its source | The agent reads files with tools; large files never go whole into the conversation | 1.3 (B3) |
| Excel as a database | The right tool for the job | The model as a calculator or a source of references is misuse. **Numbers from code, citations from sources** | 1.1, 2.3, 4.2 |
| "Anyone with the link" | Least privilege for collaborators | Permissions in `opencode.json`; nothing outside the project folder; read-only data folders | 1.4, 2.1 |
| A cloud agent on your machine | Who has your SSH key or cluster account? | A remote agent can do what your credentials allow; same `deny` thinking, and know where data goes | 2.1, 3.2 |
| The institutional account ends | A project repository you control; data with a DOI | `AGENTS.md`, scripts and notes travel with the folder, not with a login | 4.3 |

---

## 8. Data folder layout (Cookiecutter Data Science)

Added to Exercise 1.3 on 14 December 2026. The rules of that exercise split
the project by **who makes the files**:

| Folder | What goes in it | In Exercise 1.3 |
|---|---|---|
| `data/raw/` | The data exactly as received. Read it, never change it | The unpacked ZIP |
| `data/` | Derived data, made from `data/raw` by a script | `meteo.csv`, `meteo.parquet` |
| `results/` | Plots and reports | Plots, `report.md` |

A widely used template is **Cookiecutter Data Science**
(<https://cookiecutter-data-science.drivendata.org/#directory-structure>,
version 2). Its main folders:

| Folder | What goes in it |
|---|---|
| `data/raw/` | The original, immutable data dump |
| `data/external/` | Data from third-party sources |
| `data/interim/` | Intermediate data that has been transformed |
| `data/processed/` | The final, canonical data sets for modelling |
| `notebooks/` | Jupyter notebooks, numbered for ordering |
| `references/` | Data dictionaries, manuals, explanatory material |
| `reports/figures/` | Generated analysis and figures |

Its opinions page (<https://cookiecutter-data-science.drivendata.org/opinions/>)
says raw data is immutable (code may read and copy it, never change it in
place; no manual edits, especially in Excel), and treats analysis as a
directed acyclic graph: every output can be recreated by running forward or
traced back to its code and data. The names matter less than using the same
ones in every project and writing them into `AGENTS.md`.

---

## 9. The existing deck (first version)

File: `05-after-the-training/slides/tools-not-made-for-us.pptx`, 16:9, 5
slides. Design: deep green (`1C3A34`) dominant, amber accent (`D9952B`),
teal-green (`2F7466`) for "what research needs", rust (`B5483A`) for risks;
Cambria headings, Calibri text. Motif: rounded cards with icons in coloured
circles. Built with pptxgenjs and checked in LibreOffice only, not in
PowerPoint.

| # | Title | Content |
|---|---|---|
| 1 | The tools weren't made for us | Subtitle "…so add the research layer. Best practices to take home". A stack of three blocks: a tool built for someone else → your layer (AGENTS.md rules · permissions · scripts · independent checks) → research you can trust and repeat |
| 2 | Where our tools came from | Timeline 1957–2025 (Fortran, MATLAB, VisiCalc → Excel, Python, R, ROOT, Git, coding agents); research-built tools in amber. Cards: "Python fits because scientists added a layer" and "Excel kept its business defaults" |
| 3 | Browser chat, local agent, cloud agent | The table of section 6 (four rows) and three lesson cards: sync is not backup; one account holds everything; a `.gdoc` is a link, not a file |
| 4 | Coding agents bring software habits | The five pairs of section 5, and the gene-names line |
| 5 | Take home: add the research layer | The six habits below, each with its exercises |

### The six take-home habits (slide 5)

| Habit | What it means | Practised in |
|---|---|---|
| Raw data is read-only | Originals in `data/raw`, edits denied in `opencode.json`; a script writes the cleaned copy | 1.3, 1.4 |
| Rules live in the project | `AGENTS.md`: plain text, versioned, read by other agents too; not in a vendor's memory | 1.2, 1.3 |
| Numbers from code, claims from sources | The agent writes scripts that run without it; references are checked; a second agent re-derives results | 1.1, 2.3, 4.2 |
| The record is in files | `PLAN.md`, `NOTES.md` and git carry the work between sessions; the chat history does not | 1.3, 2.4 |
| Least privilege | The project folder only; ask before shell commands and downloads; know what leaves your machine | 1.4, 2.1 |
| Own your copy | Open formats, a backup that is not sync, published data deposited with a DOI (Zenodo, RepOD) | 1.3 |

### Ideas not yet in the deck

- A slide on Excel and gene names alone (section 3), with Broman and Woo as
  the positive message for lab researchers.
- The four confusions of section 1 as an opening slide.
- The OneDrive / Known Folder Move warning (section 2) as a practical tip.
- The institutional-account risk (section 2).
- The full translation table (section 7) is too big for one slide; pick three
  or four rows.

---

## 10. References to check before the slides go out

- Zeeberg BR et al. (2004), *BMC Bioinformatics* 5:80.
- Ziemann M, Eren Y, El-Osta A (2016), *Genome Biology* 17:177.
- Bruford EA et al. (2020), *Nature Genetics* 52:754–758.
- Abeysooriya M et al. (2021), *PLOS Computational Biology* 17(8):e1008984.
- Broman KW, Woo KH (2018), *The American Statistician* 72(1):2–10.
- Herndon T, Ash M, Pollin R (2014), *Cambridge Journal of Economics* 38(2).
- McCullough BD, Wilson B (1999), *Computational Statistics & Data Analysis*
  31(1).
- Cookiecutter Data Science: <https://cookiecutter-data-science.drivendata.org/>
- Claude Code data usage: <https://code.claude.com/docs/en/data-usage.md>
- Team plan for scientists: <https://claude.com/programs/team-plan-for-scientists>

The volume and page numbers in this list are from memory. **[check]** each
one; correct any that differ.
