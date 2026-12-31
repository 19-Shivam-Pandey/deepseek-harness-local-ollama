$nodeDir = Join-Path $env:USERPROFILE '.local\node24\node_modules\node\bin'
$env:PATH = "$nodeDir;$env:PATH"
$env:OLLAMA_LOCAL_API_KEY = 'ollama'
ollama launch dsh --model qwen3.5:4b -- --no-open
