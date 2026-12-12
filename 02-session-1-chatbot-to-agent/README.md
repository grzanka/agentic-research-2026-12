# Session 1 · 11:00–13:00 · From chatbot to agent: analysing data under control

What an agent is, analysing real data through code, and controlling what the
agent may read and change. The first digit of each file and exercise number
is the session. Times are for the session; most pages have more to do
afterwards.

## Before you start

Go through [1. Getting started](../01-getting-started/README.md) at home. You
need:

- the opencode app installed and connected to llmlab with your API key
  ([2a. The quick way](../01-getting-started/02-setup-opencode-llmlab_a.md) or
  [2b. Step by step](../01-getting-started/02-setup-opencode-llmlab_b.md));
- Python installed ([4. Check that Python is installed](../01-getting-started/04-check-python.md)).

The session starts with a check that everyone's setup works (15 min) and a
short talk on [chatbot or agent](../01-getting-started/01-chatbot-or-agent.md)
(10 min).

## Pages

Before each exercise, in this session and the next ones, create a new project
folder: [Create a project folder](10-project-folder.md) (one project = one
folder, created from inside opencode).

| # | Exercise | Min | What you learn |
|---|---|---|---|
| 1.1 | [Your first agent session — measuring *g* with a pendulum](11-pendulum.md) | 30 | How an agent differs from a chat: tool calls, the agentic loop, creating and editing files |
| 1.2 | [Learning with an agent: sessions, AGENTS.md and learning mode](12-learning-with-an-agent.md) | 10 | Why the agent should explain; what a session is and when to start a new one; what AGENTS.md is |
| 1.3 | [Twenty years of weather in Katowice](13-meteo.md) | 30 | Learning mode, a plan in a file, @ for files, checking messy data, CSV versus Parquet |
| 1.4 | [What the agent may and may not do](14-limits.md) | 20 | Rules for the model (`AGENTS.md`) versus permissions for the app (`opencode.json`): allow, ask, deny, and their limits |

Files that the exercises download are in [meteo/](meteo/README.md)
(Exercise 1.3) and [limits/](limits/README.md) (Exercise 1.4). Screenshots are
in [images/](images/README.md).

Next session: [2. Literature research with parallel agents →](../03-session-2-literature/README.md)

[← Back to the main README](../README.md)
