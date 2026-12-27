# NOVA Desk 2.0

Native Windows desktop productivity app built with **C++20, Qt 6 Quick and QML**.

## Features
- Native Qt desktop application (not Electron or a browser wrapper)
- Custom dark interface, gradients and animated visual elements
- Task list with completion and deletion
- Focus timer with 25 / 15 / 5 minute presets
- Quick notes saved automatically
- Local JSON persistence in the user's application data folder

## Build
Requires Qt 6.8+, CMake 3.21+ and a C++20 compiler.

```powershell
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build build --config Release
```

GitHub Actions builds the Windows x64 executable and deploys the required Qt runtime libraries. Download the `NOVA-Desk-Windows-x64` artifact from the Actions run, extract the ZIP, and launch `NovaDesk.exe`.
