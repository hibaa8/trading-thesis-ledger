"""FastAPI entrypoint for the Vercel deployment."""

import os

from ledger.api import create_app
from ledger.config import load_config

load_config()

if not os.getenv("LEDGER_DATABASE_URL"):
    raise RuntimeError("Configure LEDGER_DATABASE_URL before starting Thesis Ledger on Vercel.")
if len(os.getenv("LEDGER_API_TOKEN", "")) < 32:
    raise RuntimeError("Configure LEDGER_API_TOKEN with at least 32 characters.")

# The existing SQLite store still backs disposable caches.
os.environ.setdefault("LEDGER_DATA_DIR", "/tmp/thesis-ledger")
app = create_app(serverless=True)
