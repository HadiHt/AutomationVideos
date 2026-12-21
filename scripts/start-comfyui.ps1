$comfyRoot = "C:\Users\hadih\AI\ComfyUI"
$python = Join-Path $comfyRoot "venv312\Scripts\python.exe"

if (!(Test-Path $python)) {
  throw "ComfyUI Python runtime was not found at $python"
}

# Force UTF-8 end-to-end. ComfyUI's progress bars contain block characters that
# crash Python when a redirected Windows console falls back to CP1252.
$env:PYTHONUTF8 = "1"
$env:PYTHONIOENCODING = "utf-8"
$utf8 = [System.Text.UTF8Encoding]::new($false)
[Console]::InputEncoding = $utf8
[Console]::OutputEncoding = $utf8
$OutputEncoding = $utf8

Set-Location $comfyRoot
& $python -X utf8 ".\main.py" --listen 127.0.0.1 --port 8188
