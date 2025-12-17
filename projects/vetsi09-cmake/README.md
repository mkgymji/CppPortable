# projekt09_vetsi

Větší CMake projekt: více knihoven + mix C a C++.

- `lib/math` (C++)
- `lib/io` (C++)
- `c_lib/clib` (C)
- `src/main.cpp` (aplikace `app`)
- `data/` (ukázková data)

## Rychlý start (terminál)
```bash
cmake --preset debug
cmake --build --preset debug
```

Spuštění:
- Windows: `build-debug\app.exe data\sample.txt`
- Linux/macOS: `./build-debug/app data/sample.txt`
