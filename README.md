# CppPortable – popis instalovaných nástrojů

Tento balíček obsahuje **portable (přenosné) vývojové prostředí pro C/C++**
určené pro školní počítače s Windows 11 **bez nutnosti admin práv**.

Všechny nástroje jsou:
- oficiální binární distribuce
- zdarma / open-source
- pouze rozbalené do uživatelského adresáře
- **neinstalují se do systému**

---

## Struktura balíčku
```
CppPortable/
├── cmake/       – CMake (build systém)
├── compiler/    – C/C++ kompilátor (GCC / MinGW-w64)
├── ninja/       – Ninja (build backend)
├── projects/    – testovací projekty 
├── projects/cmake-doc/  – MarkDown kurz CMake
├── vscode/      – editor (Visual Studio Code)
├── start_dev.bat
└── INSTALL.md
```

---

## Použité nástroje

### Visual Studio Code (editor)

- Role: editor zdrojového kódu, terminál, debug
- Typ: portable ZIP verze
- Licence: MIT
- Oficiální zdroj:
  https://code.visualstudio.com/

(aktuálně: `VSCode-win32-x64-1.107.0.zip`)

Visual Studio Code je použit bez instalace – je pouze rozbalený
do složky `vscode/`.

---

### GCC / G++ (kompilátor C/C++)

- Role: překlad C a C++ programů
- Distribuce: MinGW-w64 (Windows port GCC)
- Licence: GNU GPL
- Oficiální buildy:
  https://winlibs.com/

aktuálně: `winlibs-x86_64-posix-seh-gcc-14.2.0-mingw-w64ucrt-12.0.0-r3.zip`

Obsahuje:
- gcc, g++ – kompilátor
- gdb – debugger
- binární nástroje (ld, objdump, …)

Umístění:
`compiler/bin`

---

### CMake (build systém)

- Role: generování build systému (Makefiles / Ninja)
- Licence: BSD
- Oficiální zdroj:
  https://cmake.org/

aktuálně: `cmake-4.2.0-windows-x86_64.zip`

Použita je ZIP verze pro Windows, bez instalace.
Spustitelný soubor:
`cmake/bin/cmake.exe`

---

### Ninja (build backend)

- Role: rychlý build nástroj (backend pro CMake)
- Licence: Apache 2.0
- Oficiální zdroj:
  https://github.com/ninja-build/ninja

aktuálně: `ninja-win.zip`

Použit je jediný soubor:
`ninja/ninja.exe`

---

## Spuštění prostředí

Soubor start_dev.bat:
- dočasně nastaví proměnnou `PATH`
- zpřístupní kompilátor, CMake a Ninja
- spustí Visual Studio Code

Změny platí pouze po dobu běhu VS Code.
Po jeho zavření zůstává systém beze změn.

---

## Ověření funkčnosti

Po spuštění start_dev.bat otevři terminál ve VS Code a zadej:

```
g++ --version
cmake --version
ninja --version
```

Pokud se vypíšou verze, je prostředí správně nastavené.

---

## Licence a poznámka

Všechny použité nástroje jsou open-source,
stažené z oficiálních zdrojů
a používány v souladu s jejich licencemi.

Balíček je určen pro výukové účely.

---
(C) 2025 - Michal Kočer kocer@jirovcovka.cz