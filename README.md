# NOVA Desk

A polished Windows desktop workspace with a focus timer, task list, daily overview and quick notes.

## Features
- Dark glass-inspired interface with subtle gradients and animations
- Task list with completion and deletion
- Focus timer with 25 / 15 / 5 minute presets
- Quick notes saved locally on your computer
- Daily progress counters

## Run locally
```bash
npm install
npm start
```

## Build Windows installer
```bash
npm run dist
```

GitHub Actions automatically builds a Windows NSIS installer on every push to `main`. Download the `NOVA-Desk-Windows-Installer` artifact from the Actions run.

All notes and tasks are stored in the app's local storage on the device.