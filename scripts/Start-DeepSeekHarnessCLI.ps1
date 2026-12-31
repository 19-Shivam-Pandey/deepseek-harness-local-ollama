param([Parameter(Mandatory=$true,ValueFromRemainingArguments=$true)][string[]]$Task)
$nodeDir = Join-Path $env:USERPROFILE '.local\node24\node_modules\node\bin'
$env:PATH = "$nodeDir;$env:PATH"
$env:OLLAMA_LOCAL_API_KEY = 'ollama'
dsh headless ($Task -join ' ')