# 2. Exercises

Hands-on tasks for the lectures. In each one you give an AI agent (opencode)
short prompts and watch it read, write and run files on your computer. All
prompts are ready to copy and paste. You do not need to know Python.

The exercises follow the three sessions of the
[plan of the day](../README.md#plan-of-the-day). The first digit of each file
and exercise number is the session; *4* marks what to do after the training.
Times are for the session; most pages have more to do afterwards.

Before each exercise, create a new project folder:
[Create a project folder](10-project-folder.md) (one project = one folder,
created from inside opencode).

### Session 1 · 11:00–13:00 · From chatbot to agent: analysing data under control

| # | Exercise | Min | What you learn |
|---|---|---|---|
| 1.1 | [Your first agent session — measuring *g* with a pendulum](11-pendulum.md) | 30 | How an agent differs from a chat: tool calls, the agentic loop, creating and editing files |
| 1.2 | [Learning with an agent: sessions, AGENTS.md and learning mode](12-learning-with-an-agent.md) | 10 | Why the agent should explain; what a session is and when to start a new one; what AGENTS.md is |
| 1.3 | [Twenty years of weather in Katowice](13-meteo.md) | 30 | Learning mode, a plan in a file, @ for files, checking messy data, CSV versus Parquet |
| 1.4 | [What the agent may and may not do](14-limits.md) | 20 | Rules for the model (`AGENTS.md`) versus permissions for the app (`opencode.json`): allow, ask, deny, and their limits |

The session also starts with a check that everyone's setup works (15 min) and
a short talk on [chatbot or agent](../01-getting-started/01-chatbot-or-agent.md)
(10 min).

### Session 2 · 13:30–15:00 · Literature research with parallel agents

| # | Exercise | Min | What you learn |
|---|---|---|---|
| 2.1 | [Files outside the project folder](21-outside-folder.md) | 15 | What the agent can reach outside the project; read-only access to a data folder; keeping private files out of reach |
| 2.2 | [Several agents at once](22-parallel.md) | 20 | Subagents in parallel: preparing shared things first, one output folder per task, what it costs, checking what no agent compared |
| 2.3 | [Where does the word "regression" come from?](23-literature.md) | 40 | Literature research: memory versus sources, Wikipedia and arXiv with subagents, checking references. In the session parts A to C; parts D to F (paywalls, a scanned paper, a table and a plot) after the training |
| 2.4 | [A wiki that the agent keeps](24-wiki.md) | 15 | Karpathy's LLM wiki: raw sources versus a compiled wiki, ingest; query and lint (part C) after the training if time runs out |

### Session 3 · 15:15–16:00 · Extending agents

| # | Exercise | Min | What you learn |
|---|---|---|---|
| 3.1 | [Measuring things in a photo](31-photo.md) | 15 | Multimodality: a photo as a file, looking versus measuring, photo metadata, a reference of known size, checking a marked image |
| 3.2 | [Rules that run](32-guardrails.md) | 10 | Demo of tests, skills and worktrees in Claude Code; request, permission and check. The exercise part after the training |
| — | [opencode and Claude Code](../01-getting-started/05-opencode-vs-claude-code.md) | 5 | Short talk: the free opencode + llmlab setup compared with paid tools |
| — | Questions and answers | 15 | |

### After the training

| # | Exercise | What you learn |
|---|---|---|
| 4.1 | [Facts with a source](41-registry.md) | Demo of a research project's registry; the labels *basis* and *checked*, a document is not a check, generated files |
| 4.2 | [A second opinion](42-second-opinion.md) | A read-only checker subagent, citations checked page by page, two models compared |
| 4.3 | [The agent interviews you](43-interview.md) | Interview mode on your own project: answers kept verbatim, open questions, draft rules to take home |

Also finish the parts of 2.3, 2.4 and 3.2 that the sessions left out.

## Before you start

Go through [1. Getting started](../01-getting-started/README.md) in order. You need:

- the opencode app installed and connected to llmlab with your API key
  ([2a. The quick way](../01-getting-started/02-setup-opencode-llmlab_a.md) or
  [2b. Step by step](../01-getting-started/02-setup-opencode-llmlab_b.md));
- Python installed ([4. Check that Python is installed](../01-getting-started/04-check-python.md)).

Do the exercises in order. Each one runs in its own new project folder
([how to create one](10-project-folder.md)). Exercise 3.1 needs only 1.1, so
you can do it earlier if you finish a session early.

Screenshots for these pages are in [images/](images/README.md). Files that the
exercises download are in [meteo/](meteo/README.md) (Exercise 1.3),
[limits/](limits/README.md) (Exercise 1.4), [outside/](outside/README.md)
(Exercise 2.1), [parallel/](parallel/README.md) (Exercise 2.2), [photo/](photo/README.md) (Exercise 3.1),
[literature/](literature/README.md) (Exercise 2.3), [wiki/](wiki/README.md) (Exercises 2.4, 3.2, 4.1 and 4.2),
[review/](review/README.md) (Exercise 4.2) and [interview/](interview/README.md) (Exercise 4.3).

[← Back to the main README](../README.md)
