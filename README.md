# NEXUSS

NEXUSS is a self-hosted, model-independent personal AI agent starter. It connects to any OpenAI-compatible chat-completions endpoint, stores conversations in SQLite, and exposes a browser chat interface.

## Features in this starter
- Configurable model provider and model name (OpenAI-compatible API).
- Persistent conversation history in SQLite.
- Bounded tool-calling loop.
- Safe calculator tool and workspace-confined file tools.
- Browser UI served by FastAPI.
- No credentials committed to source control.

## Run locally
Requires Python 3.11+.

```bash
python -m venv .venv
# Windows: .venv\Scripts\activate
# macOS/Linux:
source .venv/bin/activate
cp .env.example .env
# Edit .env and set NEXUSS_API_KEY and NEXUSS_MODEL.
pip install -r requirements.txt
uvicorn app.main:app --reload --host 127.0.0.1 --port 8000
```

Open http://127.0.0.1:8000.

## Configuration
- `NEXUSS_API_KEY`: provider key; leave blank only if your endpoint requires no key.
- `NEXUSS_BASE_URL`: defaults to `https://api.openai.com/v1`. For Ollama, try `http://localhost:11434/v1`.
- `NEXUSS_MODEL`: model identifier supported by your provider.
- `NEXUSS_DATABASE`: SQLite path, defaults to `data/nexuss.db`.
- `NEXUSS_WORKSPACE`: allowed file-tool directory, defaults to `workspace`.
- `NEXUSS_MAX_TOOL_ROUNDS`: maximum tool cycles per turn (default 4).
- `NEXUSS_MAX_HISTORY`: number of recent messages sent to the model (default 30).

For a local Ollama endpoint, the model must already be installed. A cloud deployment cannot automatically reach `localhost` on your personal computer.

## Security
This is an early single-user starter, not a hardened public service. Do not expose it directly to the internet. Add authentication, HTTPS, rate limits, and per-user data isolation before public deployment. Never commit `.env` or API keys. NEXUSS deliberately does not run arbitrary shell commands. File tools are restricted to the configured workspace.

## Project structure
```text
app/
  main.py       API routes and static UI
  agent.py      provider request and bounded tool loop
  config.py     environment configuration
  database.py  SQLite persistence
  tools.py      explicit tools with workspace path checks
  static/index.html
```

## Roadmap
Authentication; streaming; configurable tool permissions; semantic memory retrieval; scheduled tasks; provider adapters; automated tests; deployment health checks.
