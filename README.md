# JARVIS Dynamic Island (Windows)

A polished React + Tauri 2 desktop assistant starter with an animated island shell, live Rust-backed CPU/RAM/disk telemetry, focus timer, clipboard read-on-demand, quick-control UI, media panel, settings and integration points.

## Run

Requirements: Windows 10/11, Node.js 20+, npm, Rust stable with MSVC build tools, and WebView2 Runtime.

```powershell
npm install
npm run tauri dev
```

Build a Windows installer:

```powershell
npm run tauri build
```

Installers are written under `src-tauri/target/release/bundle/`.

## Included and integration status

### AI provider routing

EDDIE can route chat to the Gemini API first, then Groq, then local Ollama/Qwen. Cloud providers are optional and require their own API keys; consumer AI subscriptions do not configure API access. Use **AI provider keys** in the chat panel to save cloud keys in Windows Credential Manager. The UI does not store keys in browser storage, and the status endpoint only reports whether a provider is configured. If the vault is unavailable, backend environment variables `GEMINI_API_KEY` and `GROQ_API_KEY` remain supported. Set `AI_PRIMARY_PROVIDER=gemini`, `groq`, or `ollama` to select the first attempt. Automatic chat tries the remaining providers if one fails.

Optional `backend/.env` settings:

```dotenv
AI_PRIMARY_PROVIDER=gemini
GEMINI_API_KEY=
GROQ_API_KEY=
```

The app writes keys directly to Windows Credential Manager, and the backend reads them from the same Windows account. No Python credential package is required. Environment key values remain available as a fallback and are plain local configuration; prefer entering keys in the app. The environment file is excluded from Git.

- **Working:** expandable island layout, animated UI, live CPU/RAM/disk usage, local clock, focus timer, accent themes, clipboard read only after pressing its button.
- **Windows controls:** volume uses the Windows Core Audio endpoint API. Brightness, Wi-Fi, Bluetooth, microphone privacy, battery, focus and power actions open their matching Windows Settings pages; they do not toggle devices silently. Direct brightness control depends on the display hardware and remains a Settings shortcut.
- **Needs Windows-specific implementation/provider:** battery and charging state, GPU/temperature, network throughput, toast notifications, device arrival events, download progress, FPS/game capture, and launch-at-login. Hardware and Windows permissions affect availability.
- **EDDIE:** provider-routed chat with SQLite history, installed local-model selection, Windows Credential Manager integration, push-to-talk and hands-free voice conversation, optional local faster-whisper transcription, and local system speech playback. The Whisper model loads only when transcribing and unloads after two idle minutes. Wake phrase listening is not enabled.
- **Desktop actions:** fixed allowlist opens Notepad, Calculator, File Explorer, and specific Windows Settings pages from Tools or exact chat commands such as `open calculator`. Device settings are not toggled automatically and free-form shell commands are not accepted.
- **Error assistant:** accepts pasted page console/build errors for explanation. For a project you own, it has a native folder picker and can read one selected source file, send it and the error to the configured AI provider through a non-persistent endpoint, show a complete suggested replacement for review, and apply it only after confirmation with a timestamped backup. After applying, a second confirmation runs the declared `npm run build` script with a 120 second limit and displays its output. The build script can execute project-defined steps. It does not attach to another browser's console automatically.

### Local Whisper setup (optional)

EDDIE only reads Whisper model files from disk and never downloads a model automatically. Install Python 3.12, then from the project folder run:

```powershell
cd backend
python -m venv .venv-voice
.\.venv-voice\Scripts\python.exe -m pip install -r requirements.txt
.\.venv-voice\Scripts\hf.exe download Systran/faster-whisper-small --local-dir models/faster-whisper-small
```

Set `EDDIE_WHISPER_MODEL_PATH` in `backend/.env` to the full path of that model folder (for example, `C:/Users/YourName/Documents/Codex/GPT ISLAND/backend/models/faster-whisper-small`), then restart the app. The first transcription loads the local model on CPU; recordings stay on this device. The model download is about 500 MB.

Create the configuration file before editing it if needed:

```powershell
if (!(Test-Path .env)) { Copy-Item .env.example .env }
notepad .env
```

This is a complete extensible starter project, not a claim that privileged Windows or external AI integrations already work. See `FEATURES.md` for an implementation matrix.
