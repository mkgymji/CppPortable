# projekt07_greet

Minimalní CMake projekt s knihovnou `greet` a aplikací `app`.

## Struktura
- `src/` – aplikace
- `lib/greet/` – knihovna (include/src)
- `.vscode/` – tasks pro Configure/Build/Run/Clean
- `CMakePresets.json` – Debug/Release konfigurace (Ninja)

## Rychlý start (terminál)
```bash
cmake --preset debug
cmake --build --preset debug
```

Spuštění:
- Windows: `build-debug\app.exe`
- Linux/macOS: `./build-debug/app`
