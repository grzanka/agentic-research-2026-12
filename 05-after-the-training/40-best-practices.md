# Best practices to take home: the tools weren't made for us

Almost none of the tools we use in research were built for research. Python,
Excel, Git, webmail, cloud drives and coding agents all came from business,
teaching or software engineering. They become good research tools when you add
a layer that brings in the norms of science: raw data stays untouched, every
number comes from code, every claim has a source, and someone else can repeat
the work. In this training that layer is `AGENTS.md`, the permissions in
`opencode.json`, scripts, handover files and independent checks.

Slides (5, PowerPoint): [tools-not-made-for-us.pptx](slides/tools-not-made-for-us.pptx).
The speaker notes have the sources.

## Six habits

| Habit | What it means | Where you practised it |
|---|---|---|
| **Raw data is read-only** | Keep originals in `data/raw` and deny edits to it in `opencode.json`. A script writes the cleaned copy. | [1.3](../02-session-1-data-analysis/13-meteo.md), [1.4](../02-session-1-data-analysis/14-limits.md) |
| **Rules live in the project** | Write them in `AGENTS.md`: plain text, versioned with the project, read by other agents too. Not in a vendor's "memory". | [1.2](../02-session-1-data-analysis/12-learning-with-an-agent.md), [1.3](../02-session-1-data-analysis/13-meteo.md) |
| **Numbers from code, claims from sources** | The agent writes scripts that run without it. References are checked; a second agent re-derives results. | [1.1](../02-session-1-data-analysis/11-pendulum.md), [2.3](../03-session-2-literature/23-literature.md), [4.2](42-second-opinion.md) |
| **The record is in files** | `PLAN.md`, `NOTES.md` and git carry the work between sessions. The chat history does not. | [1.3](../02-session-1-data-analysis/13-meteo.md), [2.4](../03-session-2-literature/24-wiki.md) |
| **Least privilege** | The agent works in the project folder only and asks before shell commands and downloads. You know what leaves your machine. | [1.4](../02-session-1-data-analysis/14-limits.md), [2.1](../03-session-2-literature/21-outside-folder.md) |
| **Own your copy** | Open formats (CSV, Parquet, Markdown, PNG), a backup that is not sync, and published data deposited with a DOI (for example Zenodo or RepOD). | [1.3](../02-session-1-data-analysis/13-meteo.md) |

## Browser chat, local agent, cloud agent

Before an analysis, ask three questions: where does the code run, where does
the data go, and what is the record of the work?

| | Chat in the browser | Agent on your laptop (opencode) | Agent in the cloud or remote |
|---|---|---|---|
| Code runs | Not at all, or in the vendor's sandbox | On your laptop, in the project folder | On the vendor's machine, or on yours by remote control |
| Your data | Pasted or uploaded, without its source | Stays in files; what the agent reads goes to the model | Copied to the vendor, or reached with your credentials |
| The record | The chat history | Scripts, `AGENTS.md`, `NOTES.md`, git | A branch or pull request, if you ask for one |
| Service down | Nothing to rerun | The scripts still run without the agent | Work and access stop together |

Lessons from webmail, Google Drive and OneDrive:

- **Sync is not backup.** A deletion or a corrupted file reaches every device
  within seconds. Keep raw data read-only, plus one copy that does not sync.
- **One account holds everything.** An outage or a lock-out stops mail, files
  and logins at once. A university account ends with the contract: keep your
  work in a repository you control.
- **A `.gdoc` is a link, not a file.** Keep work in formats you can open
  without the service.
- **On Windows, Documents and Desktop are often synced to OneDrive.** Keep
  project folders with `.venv` and `data/raw` outside them, for example in
  `C:\research\`.

<details>
<summary>Explain: where the tools came from, and what Excel did to gene names</summary>

| Year | Tool | Built for |
|---|---|---|
| 1957 | Fortran | Scientists writing formulas |
| late 1970s | MATLAB | Teaching numerical linear algebra |
| 1979 / 1985 | VisiCalc, then Excel | Business tables |
| 1991 | Python | General scripting |
| 1993 | R | Statistics |
| 1995 | ROOT | Particle physics, at CERN |
| 2005 | Git | The Linux kernel |
| 2025 | Coding agents (opencode, Claude Code) | Software engineers |

Python fits science because scientists added a layer on top: NumPy, IPython
(started by a physics PhD student), matplotlib (by a neurobiologist), pandas
(written at a hedge fund). Excel kept its business defaults. It turns the gene
symbols SEPT2 and MARCH1 into the dates 2-Sep and 1-Mar. This was reported in
2004 (Zeeberg et al., *BMC Bioinformatics*). In 2016 it was found in about one
in five genomics papers with gene lists in Excel (Ziemann et al., *Genome
Biology*), and in 2020 the genes were renamed SEPTIN2 and MARCHF1 (Bruford et
al., *Nature Genetics*).

Coding agents bring the habits of software engineering: make a failing step go
away, change the input until the code runs, answer confidently. In research a
failing step may be the finding, the data must not change, and an answer needs
to say how sure it is. An agent that quietly drops "bad" rows so a fit
converges does to your data what Excel did to gene names.

If you collect data in spreadsheets, read Broman and Woo, "Data Organization in
Spreadsheets", *The American Statistician* 72 (2018): one thing per cell, ISO
dates, no meaning in colour, no calculations in the raw-data file.

</details>

---

← Previous: [Exercise 3.2](../04-session-3-extending-agents/32-guardrails.md) · [Overview](README.md) · Next: [Exercise 4.1 →](41-registry.md)
