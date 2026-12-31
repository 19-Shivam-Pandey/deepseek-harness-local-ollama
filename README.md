# Local Ollama setup for DeepSeek Harness

Personal Windows configuration for running DeepSeek Harness with local Ollama models. This repository contains configuration and launcher scripts only; DeepSeek Harness and the model weights are installed separately.

## Models

- **Qwen3.5 4B** is the default for quick tasks in the web and headless profiles.
- **Qwen3 Coder 30B** is available in the web model selector and through the hard-task CLI script. It can be slow on a 6 GB GPU because much of the model remains in system RAM.
- The optional OpenCode config selects Qwen3 Coder 30B by default.

## Requirements

- Windows PowerShell, Ollama, and Node.js 24.22.3 or newer in the supported Node 24 line (or a supported Node 26 version).
- DeepSeek Harness `@deepseek-ai/dsh@0.4.0-rc.2`.
- Ollama models `qwen3.5:4b` and `qwen3-coder:30b`.

The launcher scripts first look for portable Node at `%USERPROFILE%\.local\node24\node_modules\node\bin`. If it is absent, put a supported Node version on `PATH` before launching.

## Install

```powershell
ollama pull qwen3.5:4b
ollama pull qwen3-coder:30b
npm install -g @deepseek-ai/dsh@0.4.0-rc.2

$repo = (Get-Location).Path
New-Item -ItemType Directory -Force -Path "$env:USERPROFILE\.dsh\profiles\web", "$env:USERPROFILE\.dsh\profiles\headless", "$env:USERPROFILE\.dsh\patches", "$env:USERPROFILE\.local\bin" | Out-Null
Copy-Item "$repo\dsh\profiles\web\cordis.patch.yml" "$env:USERPROFILE\.dsh\profiles\web\cordis.patch.yml"
Copy-Item "$repo\dsh\profiles\headless\cordis.patch.yml" "$env:USERPROFILE\.dsh\profiles\headless\cordis.patch.yml"
Copy-Item "$repo\dsh\patches\qwen30b.yml" "$env:USERPROFILE\.dsh\patches\qwen30b.yml"
Copy-Item "$repo\scripts\*.ps1" "$env:USERPROFILE\.local\bin\"
```

Run these commands from the repository directory. Review existing profile files before copying because `Copy-Item` replaces files with the same names.

The value `OLLAMA_LOCAL_API_KEY=ollama` in the scripts is a local placeholder required by the provider interface, not a DeepSeek API key. Ollama must be running at `http://127.0.0.1:11434`.

## Use

```powershell
# Web UI: open the local URL printed by the command.
& "$env:USERPROFILE\.local\bin\Start-DeepSeekHarness.ps1"

# One-shot quick task with Qwen3.5 4B.
& "$env:USERPROFILE\.local\bin\Start-DeepSeekHarnessCLI.ps1" "Explain this code"

# One-shot harder task with Qwen3 Coder 30B.
& "$env:USERPROFILE\.local\bin\Start-DeepSeekHarnessHardCLI.ps1" "Review this code"
```

The installed `dsh headless` command is a one-shot CLI, not an interactive terminal chat. The web profile lets you switch between the two local models. The OpenCode file is an optional example; copy it to `%USERPROFILE%\.config\opencode\opencode.jsonc` only after checking your current OpenCode settings.

## Verification and limits

This configuration was checked with DeepSeek Harness `--dump-config`. A Qwen3.5 4B response completed in both the web UI and headless CLI. A full Qwen3 Coder 30B task was not run. The generated Ollama launch settings file is not included because the active DeepSeek Harness profiles contain the working provider configuration.
