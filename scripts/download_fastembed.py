"""Download the FastEmbed model into models/fastembed. Run from any directory."""

import os
from pathlib import Path

os.environ.setdefault("HF_HUB_DISABLE_SYMLINKS_WARNING", "1")

from fastembed import TextEmbedding

ROOT = Path(__file__).resolve().parents[1]
CACHE = ROOT / "models" / "fastembed"
CACHE.mkdir(parents=True, exist_ok=True)

TextEmbedding(model_name="BAAI/bge-small-en-v1.5", cache_dir=str(CACHE))
print(f"FastEmbed model is stored in {CACHE}")
