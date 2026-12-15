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

[← Back to Getting started](../README.md) · [Main README](../../README.md)
