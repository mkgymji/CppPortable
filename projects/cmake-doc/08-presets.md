# Krok 8 – CMake Presets (moderní způsob konfigurace)

## Cíl kroku

V tomto kroku:
- poznáme soubor `CMakePresets.json`
- přestaneme psát dlouhé příkazy typu `cmake -S . -B ... -G ... -D...`
- sjednotíme konfiguraci napříč Windows / Linux / macOS
- ukážeme si, jak se presets používají v terminálu i ve VS Code

Navazujeme na Krok 7.

---

## Proč presets

Bez presets to často vypadá takto:

```bash
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Debug
cmake --build build
```

To je v pořádku, ale:
- studenti to píšou pokaždé znovu
- někdo udělá překlep
- každý to začne dělat jinak
- výuka se rozpadá na „u mě to funguje“

Didaktická věta:
Když každý konfiguruje jinak, nemáte jeden kurz, ale deset kurzů.

---

## Co je CMakePresets.json

`CMakePresets.json` je soubor v kořeni projektu, který:
- popisuje „pojmenované konfigurace“
- ukládá volbu generátoru, build adresáře a definice
- umožní spouštět CMake jednoduše přes `--preset`

Didaktická věta:
Preset je pojmenovaný recept na konfiguraci projektu.

---

## Kam se soubor dává

Soubor patří do kořene projektu (vedle `CMakeLists.txt`):

```
projekt/
├── CMakeLists.txt
├── CMakePresets.json
└── ...
```

---

## Minimální CMakePresets.json

Vytvoř soubor `CMakePresets.json` s tímto obsahem:

```json
{
  "version": 3,
  "cmakeMinimumRequired": { "major": 3, "minor": 21, "patch": 0 },
  "configurePresets": [
    {
      "name": "debug",
      "displayName": "Debug (Ninja)",
      "generator": "Ninja",
      "binaryDir": "${sourceDir}/build-debug",
      "cacheVariables": {
        "CMAKE_BUILD_TYPE": "Debug",
        "CMAKE_EXPORT_COMPILE_COMMANDS": "ON"
      }
    },
    {
      "name": "release",
      "displayName": "Release (Ninja)",
      "generator": "Ninja",
      "binaryDir": "${sourceDir}/build-release",
      "cacheVariables": {
        "CMAKE_BUILD_TYPE": "Release"
      }
    }
  ],
  "buildPresets": [
    { "name": "debug", "configurePreset": "debug" },
    { "name": "release", "configurePreset": "release" }
  ]
}
```

Poznámka:
- `CMAKE_EXPORT_COMPILE_COMMANDS=ON` pomáhá editoru (lepší autocomplete a analýza)

---

## Jak presets použít v terminálu

### Konfigurace + build (Debug)

```bash
cmake --preset debug
cmake --build --preset debug
```

### Konfigurace + build (Release)

```bash
cmake --preset release
cmake --build --preset release
```

Didaktická věta:
Presets zkracují příkazy, ale nemění princip – pořád je to Configure → Build.

---

## Kde jsou výsledky

- Debug se buildí do `build-debug/`
- Release se buildí do `build-release/`

Didaktická věta:
Oddělené build adresáře = žádné míchání konfigurací.

---

## Jak zjistit dostupné presets

```bash
cmake --list-presets
```

---

## Presets ve VS Code

V praxi jsou dvě možnosti:

1) Používat pořád tasks.json (Krok 7), ale příkazy zkrátit:
- místo dlouhého configure příkazu použít `cmake --preset debug`

2) Používat CMake Tools rozšíření, které presets přímo podporuje

Didaktická věta:
Presets jsou nezávislé na editoru. Editor je jen umí využít.

---

## Doporučené úlohy (tasks) s presets

Příklad (jen princip):

- Configure:
  `cmake --preset debug`

- Build:
  `cmake --build --preset debug`

---

## Nejčastější chyby

- soubor není v kořeni projektu
- stará verze CMake nepodporuje presets
- ruční mixování build adresářů a presets

Didaktické pravidlo:
Buď používáš presets, nebo ruční příkazy – nemíchej obojí.

---

## Shrnutí kroku

- umíš vytvořit `CMakePresets.json`
- umíš buildit přes `cmake --preset ...`
- umíš mít Debug a Release odděleně a bez zmatků
- presets zjednodušují výuku i spolupráci

Další krok:
větší projekty – více knihoven a C / C++ mix.
