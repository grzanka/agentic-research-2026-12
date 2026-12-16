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
[create your own key](01-getting-started/02-setup-opencode-llmlab_b.md#31-get-your-api-key);
researchers at Polish scientific institutions can get one free of charge.

**Before the event:** set up OpenCode on your laptop (Windows, macOS or Linux)
with part 2 in [`01-getting-started/`](01-getting-started/README.md), and
check Python with [this page](01-getting-started/04-check-python_a.md). Part 2
comes in two versions with the same result:
[2a, the quick way](01-getting-started/02-setup-opencode-llmlab_a.md), with
one command on Windows and Linux, and
[2b, step by step](01-getting-started/02-setup-opencode-llmlab_b.md), with
every click explained.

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
   2. Set up opencode and llmlab, one of:
      [2a. The quick way](01-getting-started/02-setup-opencode-llmlab_a.md) or
      [2b. Step by step](01-getting-started/02-setup-opencode-llmlab_b.md)
   3. [First steps in opencode](01-getting-started/03-first-steps.md)
   4. Check Python, one of:
      [4a. Let opencode do it](01-getting-started/04-check-python_a.md) or
      [4b. By hand](01-getting-started/04-check-python_b.md)
   5. [opencode and Claude Code](01-getting-started/05-opencode-vs-claude-code.md)
   6. [For experts: other ways to set up](01-getting-started/06-for-experts.md)
   7. [Optional: set up llmlab with the PLGrid plugin (if you have Git)](01-getting-started/07-plgrid-plugin.md)
2. [`02-session-1-data-analysis/`](02-session-1-data-analysis/README.md) — session 1, analysing data under control
   ([create a project folder](01-getting-started/03-first-steps.md#create-a-project-folder) before each exercise, as in part 3):
   [1.1 Pendulum](02-session-1-data-analysis/11-pendulum.md) ·
   [1.2 Learning with an agent](02-session-1-data-analysis/12-learning-with-an-agent.md) ·
   [1.3 Weather in Katowice](02-session-1-data-analysis/13-meteo.md) ·
   [1.4 What the agent may do](02-session-1-data-analysis/14-limits.md)
3. [`03-session-2-literature/`](03-session-2-literature/README.md) — session 2, literature research:
   [2.1 Files outside the project](03-session-2-literature/21-outside-folder.md) ·
   [2.2 Several agents at once](03-session-2-literature/22-parallel.md) ·
   [2.3 Where "regression" comes from](03-session-2-literature/23-literature.md) ·
   [2.4 A wiki the agent keeps](03-session-2-literature/24-wiki.md)
4. [`04-session-3-extending-agents/`](04-session-3-extending-agents/README.md) — session 3, extending agents:
   [3.1 Measuring a photo](04-session-3-extending-agents/31-photo.md) ·
   [3.2 Rules that run](04-session-3-extending-agents/32-guardrails.md)
5. [`05-after-the-training/`](05-after-the-training/README.md) — after the training:
   [Best practices to take home](05-after-the-training/40-best-practices.md) ([slides](05-after-the-training/slides/tools-not-made-for-us.pptx)) ·
   [4.1 Facts with a source](05-after-the-training/41-registry.md) ·
   [4.2 A second opinion](05-after-the-training/42-second-opinion.md) ·
   [4.3 The agent interviews you](05-after-the-training/43-interview.md)

The settings file that part 2 downloads is in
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
