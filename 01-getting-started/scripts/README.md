# Setup scripts

Scripts that connect opencode to llmlab in one step, on Windows and on
Linux. Part 2a runs them
([step 2](../02-setup-opencode-llmlab_a.md#step-2-connect-it-to-llmlab)),
and part 2b, stages 2 and 3, gives the manual steps as fallback. Both do the same steps and print the same
messages.

| File | What it does |
|---|---|
| [`setup-windows.ps1`](setup-windows.ps1) | Windows (PowerShell 5.1 or 7): writes the llmlab settings file, asks for your API key without showing it, tests the key, and stores it in opencode with the command-line program that comes with the app |
| [`setup-linux.sh`](setup-linux.sh) | Linux (bash, curl): the same steps, for the .deb, .rpm and AppImage versions of the app. Tested only with the .deb. |

## For the trainers: testing status

You do not need this section to run the scripts.

The Windows script was run once on a Windows 11 laptop (11 December 2026) and
stored the key. Before participants use it, also test it on a
university-managed laptop: check that Defender and Group Policy let it run.

The Linux script was run once on Linux Mint (based on Ubuntu 24.04) with the
.deb, opencode 2.5.1 (11 December 2026). It stored the key, and the app then
started with *PLGrid Forge (Cyfronet) / DeepSeek V4.1 Flash (PLGrid)*
selected. Before participants use it, also test it on Fedora (.rpm) and with
the AppImage. Things to check:

- that the app's command-line program is in
  `~/.config/ai.opencode.desktop/cli/<version>/opencode-cli` after the first
  start, and for .deb and .rpm also in `/opt/<name>/resources/opencode-cli`;
- that the script notices the open app (it looks for its processes with
  `pgrep`);
- that `auth import` accepts the key the script sends, and that the app then
  shows the llmlab models.

[← Back to Getting started](../README.md) · [Main README](../../README.md)
