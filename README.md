# AI-assistant-RAG

This project answers a medical question from one NASA PDF. It builds a local Chroma store with FastEmbed and retrieves an answer through LangChain and Ollama.

The notebook is `notebooks/AI-assistant-RAG.ipynb`. The model name in the notebook is `llama2:7b`.

## What a reviewer needs

- Windows 11
- Python 3.12 available as `python` in the command window
- Ollama installed from https://ollama.com/download
- This project folder
- The NASA venous thromboembolism PDF in `data\nasa_pdf`

The original PDF used with this project is:

`venous-thromboembolism-vte-report-rev1-april-2025 (1).pdf`

## First-time setup

Open PowerShell in the project folder (the folder that contains `requirements.txt`) and run:

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\setup_windows.ps1
```

That script does four things:

1. Installs the pinned Python packages in `requirements.txt`.
2. Downloads the FastEmbed model `BAAI/bge-small-en-v1.5` into `models\fastembed`. Later notebook runs read that folder only and do not call Hugging Face.
3. Creates `data\nasa_pdf` for the NASA PDF, and `data\sql_chroma_db` for the vector store. The notebook rebuilds the vector store from the PDF when it answers a question.
4. Prints the Ollama pull command and the notebook run command.

If `data\nasa_pdf` has no PDF yet, copy the NASA file into that folder before the run.

Pull the chat model once:

```bat
ollama pull llama2:7b
```

## Run

Open a command window in the project folder and run:

```bat
python -m jupyter nbconvert --to notebook --execute --inplace --ExecutePreprocessor.kernel_name=python3 --ExecutePreprocessor.timeout=1800 notebooks\AI-assistant-RAG.ipynb
```

The question that runs is: "What are the adverse effects of Apixaban for astronauts in space?" The answer is written back into the notebook.

The pip cells inside the notebook are comments. Use `requirements.txt` instead of those cells.

A commented cell at the end can delete `data\sql_chroma_db` after a session. Leave it commented unless you mean to clear the store.
