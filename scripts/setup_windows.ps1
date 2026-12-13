# Windows 11 setup for AI-assistant-RAG.
# Open PowerShell in the project folder and run:
#   powershell -ExecutionPolicy Bypass -File .\scripts\setup_windows.ps1

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
Set-Location $Root

New-Item -ItemType Directory -Force -Path "data\nasa_pdf", "data\sql_chroma_db", "models\fastembed" | Out-Null

Write-Host "Installing Python packages from requirements.txt"
python -m pip install -r requirements.txt

Write-Host "Downloading the FastEmbed model into models\fastembed"
python .\scripts\download_fastembed.py

$pdfs = @(Get-ChildItem -Path "data\nasa_pdf\*.pdf" -ErrorAction SilentlyContinue)
if ($pdfs.Count -eq 0) {
    Write-Host ""
    Write-Host "The folder data\nasa_pdf is ready. Copy the NASA venous thromboembolism PDF into it before running the notebook."
} else {
    Write-Host "NASA PDF folder contains: $($pdfs.Name -join ', ')"
}

Write-Host ""
Write-Host "Ollama is separate from the Python packages. Install it from https://ollama.com/download, then run:"
Write-Host "  ollama pull llama2:7b"
Write-Host ""
Write-Host "From this same folder, run the notebook with:"
Write-Host "  python -m jupyter nbconvert --to notebook --execute --inplace --ExecutePreprocessor.kernel_name=python3 --ExecutePreprocessor.timeout=1800 notebooks\AI-assistant-RAG.ipynb"
