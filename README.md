# Agentic Coding for Research

**From reading literature sources to analysing data and building reliable software**

A one-day hands-on training on using AI coding agents in research.

| | |
|---|---|
| **When** | Wednesday 16 December 2026, 11:00–16:00 (Europe/Warsaw) |
| **Where** | Room 0.03a, Faculty of Physics, University of Warsaw |
| **Trainers** | Leszek Grzanka, Klemens Noga (ACC Cyfronet AGH) |
| **Event page** | [events.plgrid.pl/event/169](https://events.plgrid.pl/event/169/) |

## Who it is for

Researchers who already write some code or analyse data. Every exercise has a
quick main path and an advanced extension, so you can go at your own pace.

## What you need

No paid subscription or commercial licence (such as Claude or ChatGPT).
Everything runs on two free tools:

- [OpenCode](https://opencode.ai/) is an open-source agent app. It runs on your
  own laptop, reads and writes files, and runs code.
- [LLMLab](https://llmlab.plgrid.pl/), run by [Cyfronet](https://cyfronet.pl/),
  provides the language models that power the agent.

You do **not** need a PLGrid account: the trainers send each participant a
personal llmlab API key before the training (for example by email). If you
have a [PLGrid](https://plgrid.pl/) account, you can also
[create your own key](01-getting-started/04-configure-llmlab-api-key.md#step-1-get-your-api-key);
researchers at Polish scientific institutions can get one free of charge.

**Before the event:** set up OpenCode on your laptop (Windows, macOS or Linux)
with pages 2–4 in [`01-getting-started/`](01-getting-started/README.md), and
check Python with [this page](02-exercises/00-prerequisites.md). It takes about
20 minutes. On Windows and Linux, after installing the app,
[one command](01-getting-started/03-configure-llmlab-endpoint.md#on-windows-and-linux-one-command-instead-of-pages-3-and-4)
does pages 3 and 4 for you.

## Plan of the day

| Time | Session |
|---|---|
| 11:00–13:00 | **From chatbot to agent: analysing data under control.** Setup, what an agent is, analysing real data through code, controlling what the agent may read and change. |
| 13:00–13:30 | Break |
| 13:30–15:00 | **Literature research with parallel agents.** Wikipedia and arXiv, parallel agents, a knowledge base that outlasts the session. |
| 15:00–15:15 | Break |
| 15:15–16:00 | **Extending agents: skills, MCP, multimodality and commercial tools, followed by Q&A.** Skills, MCP servers, multimodal features (images, plots, PDFs, screenshots), and paid tools such as Claude, compared with the free OpenCode + LLMLab setup. Questions and answers. |

## Contents

The folders are numbered in the order you use them.

1. [`01-getting-started/`](01-getting-started/README.md) — what an agent is, and setting up opencode with llmlab:
   1. [Chatbot or agent](01-getting-started/01-chatbot-or-agent.md)
   2. [Install the opencode app](01-getting-started/02-install-opencode.md)
   3. [Configure opencode for llmlab, part 1: the address](01-getting-started/03-configure-llmlab-endpoint.md)
   4. [Configure opencode for llmlab, part 2: the API key](01-getting-started/04-configure-llmlab-api-key.md)
   5. [First steps in opencode](01-getting-started/05-first-steps.md)
   6. [opencode and Claude Code](01-getting-started/06-opencode-vs-claude-code.md)
   7. [For experts: other ways to set up](01-getting-started/07-for-experts.md)
   8. [Optional: set up llmlab with the PLGrid plugin (if you have Git)](01-getting-started/08-plgrid-plugin.md)
2. [`02-exercises/`](02-exercises/README.md) — hands-on tasks with copy-paste prompts:
   0. [Before the exercises: check that Python is installed](02-exercises/00-prerequisites.md)
   1. [Before each exercise: create a project folder](02-exercises/01-project-folder.md)
   2. [Exercise 1: your first agent session — measuring *g* with a pendulum](02-exercises/02-pendulum.md)
   3. [Learning with an agent: sessions, AGENTS.md and learning mode](02-exercises/03-learning-with-an-agent.md)
   4. [Exercise 2: twenty years of weather in Katowice](02-exercises/04-meteo.md)
   5. [Exercise 3: what the agent may and may not do](02-exercises/05-limits.md)
   6. [Exercise 4: files outside the project folder](02-exercises/06-outside-folder.md)
   7. [Exercise 5: several agents at once](02-exercises/07-parallel.md)
   8. [Exercise 6: measuring things in a photo](02-exercises/08-photo.md)
   9. [Exercise 7: where does the word "regression" come from?](02-exercises/09-literature.md)
   10. [Exercise 8: a wiki that the agent keeps](02-exercises/10-wiki.md)
   11. [Exercise 9: facts with a source](02-exercises/11-registry.md)
   12. [Exercise 10: a second opinion](02-exercises/12-second-opinion.md)
   13. [Exercise 11: rules that run](02-exercises/13-guardrails.md)
   14. [Exercise 12: the agent interviews you](02-exercises/14-interview.md)

The settings file that page 3 downloads is in
[`01-getting-started/config/`](01-getting-started/config/README.md). The
one-step setup scripts for Windows and Linux are in
[`01-getting-started/scripts/`](01-getting-started/scripts/README.md).

## How this repository was made

The materials started as a copy of the lectures
[kisd-2026-agents-coding](https://github.com/grzanka/kisd-2026-agents-coding),
given at IFJ PAN in November 2026, and are adapted for this training. All the
content (pages, prompts and example files) was created by the AI model
**Claude Opus 5.5** (Anthropic), with many iterations and strict guidelines from
Leszek Grzanka. You can read those guidelines in [CLAUDE.md](CLAUDE.md). The
screenshots come from the author's own runs of the exercises.

## For contributors

- [Guidelines for creating content](CLAUDE.md) — audience, copy-paste rules, folder READMEs
- [License](LICENSE)
