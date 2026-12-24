# NEXUS Autonomous Developer

This is an upgrade of the user's existing NEXUS Python assistant.
It retains the CUDA DLL setup, faster-whisper, Ollama, pyttsx3,
SpeechRecognition, and PyAutoGUI approach.

## Main capabilities

- Hindi, English, and Hinglish voice input using Whisper automatic language detection.
- Local Ollama planner using the configured Llama model.
- Multi-step autonomous development loop (up to 18 tool steps by default).
- Project file inventory, source reading, text search, code generation and patching.
- Unified diff preview and explicit YES approval before each file write.
- Timestamped backups before overwriting an existing file.
- Structured test/check runner: Python compile, pytest, Laravel test, Composer validate,
  npm test/build, Git status and Git diff check.
- Basic Windows app launch, window switching, volume controls, minimize-all, lock screen,
  and browser opening with explicit approval.
- Text mode and continuous wake-word voice mode.

## Safety design

NEXUS is an autonomous coding agent, not an unrestricted administrator agent.
- No arbitrary PowerShell or shell command execution.
- No delete/move/rename tool.
- No administrator elevation, registry/security changes, software installation,
  credential access, browser-cookie access, or external file upload.
- `.env`, private keys, credential files, `.git`, virtual environments, and dependencies
  are excluded from normal file access.
- Writes are limited to the configured workspace and require typed `YES`.
- Test/check commands are fixed and require typed `YES`.
- Desktop actions and opening URLs require typed `YES`.
- Checks run as the current Windows user, not as administrator.

## Install

1. Extract the ZIP into:
   `<NEXUS_PROJECT_FOLDER>`
   (or another folder of your choice).
2. Open PowerShell in that folder.
3. Create and activate a virtual environment:

   ```powershell
   python -m venv .venv
   .\.venv\Scripts\Activate.ps1
   python -m pip install --upgrade pip
   pip install -r requirements.txt
   ```

4. Ensure Ollama for Windows is installed and running.
5. Pull the configured model if it is not already installed:

   ```powershell
   ollama pull llama3.2
   ```

6. Double-click `Start_Nexus.bat`.

## Configure the project folder

Open `nexus_config.json` and change the `workspace` value to the project folder
NEXUS is allowed to inspect and modify.

IMPORTANT: Use a backup or Git working copy of your project. Do not point NEXUS
at your only copy of important research/code. NEXUS itself is outside the default
workspace, so it cannot accidentally rewrite its own launcher or source.

Example:
`"workspace": "C:\\Path\\To\\MyProject_Copy"`

Use a dedicated copy. The configured workspace is the boundary for file operations.

## Voice

At startup choose:
- `1`: Text mode (best for reviewing diffs and approving changes)
- `2`: Continuous voice mode

In voice mode say:
- "Nexus, inspect my project"
- "Nexus, find the login error"
- "Nexus, fix the bug in app.py"
- "Nexus, create a Laravel login controller"
- "Nexus, run the Python tests"
- "Nexus, switch window"

Whisper runs with automatic language detection. Spoken output uses installed Windows
TTS voices. If Windows does not have a Hindi TTS voice installed, Hindi/Hinglish speech
may be spoken with the default system voice; install a Hindi voice in Windows settings
for better Hindi pronunciation.

## RTX 3050

The configured Whisper path is CUDA float16. If it fails, edit `nexus_config.json`
and set:
- `"whisper_device": "cpu"`
- `"whisper_compute_type": "int8"`

Ollama manages its own model runtime. GPU offload and VRAM use depend on the installed
Ollama build, model size, context length, and other GPU workloads.

## Important limitations

- This is a local agent prototype. The LLM can still misunderstand code or propose a bad
  patch; inspect every diff before approving it.
- One tool action is performed per agent step. The agent can chain multiple steps, up to
  the configured step limit.
- It does not guarantee bug-free code or successful tests.
- The fixed test runner does not execute arbitrary user commands.
- Voice wake-word recognition is not a dedicated low-power wake-word engine; Whisper
  periodically transcribes microphone audio and can consume resources.


## Background + Windows auto-start mode

1. Complete the setup above and confirm NEXUS works in normal console mode first.
2. Double-click `Start_Nexus_Background.bat` to run without a console window.
3. NEXUS appears in the Windows system tray. Right-click it for Status, Pause/Resume, or Exit.
4. In background mode, file edits, test runs, app launches, and browser opens still require visible Windows approval dialogs. A declined or closed dialog means no action is approved.
5. To start NEXUS automatically after Windows login, double-click `Install_Autostart.bat` once. This creates a shortcut only in the current user's Startup folder; no administrator access or registry edit is used.
6. To disable auto-start, run `Remove_Autostart.bat`.

The tray mode requires `pystray` and `Pillow` (included in requirements). Keep the laptop microphone available. Windows may ask for microphone permission. The first Whisper model load can take time. Hindi TTS depends on an installed Windows Hindi voice; recognition supports multilingual Whisper detection.

**Important:** This package has been syntax-checked in the build environment only. It has not been tested on your laptop, microphone, CUDA driver, Ollama service, or Windows tray. Test normal mode first, then tray mode. Keep the workspace pointed to a dedicated project copy, not the only copy of important research/code.
