# Krok 7 – VS Code a CMake (Configure / Build / Run / Clean)

## Cíl kroku

V tomto kroku:
- se naučíme pracovat s CMake projektem ve VS Code krok za krokem
- vysvětlíme základní části IDE pro úplné začátečníky
- vytvoříme úlohy (tasks) pro Configure, Build, Run a Clean
- naučíme se řešit problémy pomocí „soft“ a „hard“ clean

Tento krok je psaný **pro začátečníky v IDE VS Code**.

---

## Co je Visual Studio Code (a co není)

Visual Studio Code:
- je editor zdrojového kódu
- není to kompilátor
- není to CMake

Didaktická věta:
VS Code je pracovní stůl. Nástroje (CMake, compiler) leží kolem něj.

---

## Základní části VS Code

Po otevření projektu ve VS Code uvidíš:

- **Explorer (levý panel)** – soubory projektu
- **Editor (střed)** – otevřené soubory
- **Spodní panel** – terminál, výstup, chyby
- **Horní menu** – File, Edit, View, Terminal…

Didaktická věta:
Když něco nevidíš, hledej to v menu View.

---

## Otevření projektu

1. Klikni na **File → Open Folder**
2. Vyber **kořen projektu** (složku s `CMakeLists.txt`)
3. Potvrď otevření

Didaktická věta:
Projekt je vždy složka, ne jednotlivý soubor.

---

## Integrovaný terminál

Terminál otevřeš:
- menu **Terminal → New Terminal**
- nebo klávesou `Ctrl + \``

Terminál:
- je běžná příkazová řádka
- pracuje v kořeni projektu

Didaktická věta:
Terminál ve VS Code je stejný jako terminál mimo VS Code.

---

## Co je úloha (task)

Úloha (task):
- je pojmenovaný příkaz
- který VS Code spustí za tebe
- typicky konfigurace, build nebo spuštění

Didaktická věta:
Task je tlačítko na příkaz, který bys jinak psal ručně.

---

## Soubor tasks.json

Úlohy jsou uložené v souboru:

.vscode/tasks.json

Tento soubor:
- patří k projektu
- není součástí CMake
- je určený pouze pro VS Code

---

## Doporučené úlohy (tasks)

### 1) Configure

```json
{
    "label": "Configure",
    "type": "shell",
    "command": "cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Debug",
    "group": "build"
}
```

Didaktická věta:
Configure rozhoduje, *jak* se bude projekt překládat.

---

### 2) Build

```json
{
    "label": "Build",
    "type": "shell",
    "command": "cmake --build build",
    "dependsOn": "Configure"
}
```

Didaktická věta:
Build překládá podle poslední konfigurace.

---

### 3) Run

```json
{
    "label": "Run",
    "type": "shell",
    "command": "build\\app.exe",
    "dependsOn": "Build",
    "options": {
        "cwd": "${workspaceFolder}"
    }
}
```

Didaktická věta:
Program se spouští z kořene projektu, aby fungovaly relativní cesty k datům.

---

### 4) Clean (soft clean)

```json
{
    "label": "Clean",
    "type": "shell",
    "command": "cmake --build build --target clean"
}
```

Didaktická věta:
Clean smaže výsledky překladu, ale ne konfiguraci.

---

## Hard clean – když je něco rozbité

Hard clean znamená **smazání celého adresáře `build/`**.

Didaktická věta:
Build adresář je cache. Cache se může beztrestně smazat.

### Hard clean v terminálu

#### Windows (PowerShell)

```powershell
Remove-Item -Recurse -Force build
```

nebo v CMD:

```bat
rmdir /s /q build
```

#### Linux / macOS

```bash
rm -rf build
```

Po hard cleanu je nutné znovu:

```bash
cmake -S . -B build -G Ninja
cmake --build build
```

Didaktická věta:
Hard clean znamená: zapomeň všechno a začni znovu.

---

## .gitignore (důležité)

Build adresář **nepatří do Gitu**.

Do souboru `.gitignore` přidej:

```
build/
```

Didaktická věta:
Do Gitu patří zdrojové kódy, ne výsledky překladu.

---

## Nejčastější problémy

- zapomenutý krok Configure
- špatný pracovní adresář při spuštění
- build adresář v Gitu
- snaha opravovat rozbitý build ručně

Didaktické pravidlo:
Když nevíš, co se pokazilo, začni cleanem.

---

## Shrnutí kroku

- umíš používat VS Code s CMake projektem
- rozlišuješ Configure / Build / Run / Clean
- víš, kdy použít soft clean a kdy hard clean
- rozumíš roli terminálu i IDE

Další krok:
CMake Presets (moderní způsob konfigurace).
