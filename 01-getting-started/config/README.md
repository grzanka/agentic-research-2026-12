# Config

A ready-made opencode configuration that connects opencode to PLGrid Forge
(llmlab). How to install it: [2a. The quick way](../02-setup-opencode-llmlab_a.md) (the setup script downloads it) or
[2b. Step by step, stage 2](../02-setup-opencode-llmlab_b.md#stage-2-tell-opencode-where-llmlab-is).

| File | What it does |
|---|---|
| [opencode.json](opencode.json) | Adds the llmlab endpoint with two models: `deepseek-ai/DeepSeek-V4.1-Flash` (default) and `google/gemma-4-31B` (fallback, also used for session titles). Takes the API key from the opencode app, or (for experts) from the `PLGRID_API_KEY` environment variable. |

[← Back to Getting started](../README.md) · [Main README](../../README.md)
