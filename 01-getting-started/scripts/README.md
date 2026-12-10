# Setup scripts

Scripts that do the setup of pages 3 and 4 in one step. Page 3 links to it
([On Windows: one command](../03-configure-llmlab-endpoint.md#on-windows-one-command-instead-of-pages-3-and-4)),
with the manual steps as fallback. **Not yet tested on a real Windows
computer.**

| File | What it does |
|---|---|
| [`setup-windows.ps1`](setup-windows.ps1) | Windows (PowerShell 5.1 or 7): writes the llmlab settings file, asks for your API key without showing it, tests the key, and stores it in opencode with the command-line program that comes with the app |

Before participants use it, test it on a clean Windows 11 laptop and on a
university-managed one. Things to check:

- that the app installs the command-line program in
  `%LOCALAPPDATA%\Programs\ai.opencode.desktop\resources\opencode-cli.exe`;
- that `auth import` accepts the key the script sends, and that the app then
  shows the llmlab models;
- that Defender and Group Policy on a managed laptop let it run.

[← Back to Getting started](../README.md) · [Main README](../../README.md)
