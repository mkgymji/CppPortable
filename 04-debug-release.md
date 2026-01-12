# Krok 4 – Debug vs Release

## Cíl kroku

V tomto kroku:
- pochopíme, co znamenají build konfigurace Debug a Release
- uvidíme, jaký mají vliv na chování programu
- vysvětlíme si rozdíly mezi CMake a IDE (Visual Studio)
- sjednotíme očekávání napříč platformami

Navazujeme na Krok 3.

---

## Proč vůbec existují různé konfigurace

Při vývoji programu chceme:
- ladit chyby
- číst chybová hlášení
- používat debugger

Při finálním překladu chceme:
- rychlý program
- optimalizovaný kód
- žádnou zbytečnou režii

Didaktická věta:
Jeden build nemůže být ideální pro vývoj i pro finální použití.

---

## Co typicky znamená Debug

Debug build:
- obsahuje ladicí symboly
- je méně optimalizovaný
- běží pomaleji
- umožňuje krokování v debuggeru

Didaktická věta:
Debug je pro programátora, ne pro uživatele.

---

## Co typicky znamená Release

Release build:
- je optimalizovaný
- běží rychleji
- neobsahuje ladicí informace
- hůře se v něm hledají chyby

Didaktická věta:
Release je pro uživatele, ne pro ladění.

---

## Jak se to liší podle nástroje

### Single-config generátory (Make, Ninja)

- konfigurace se volí při konfiguraci projektu
- jeden build adresář = jedna konfigurace

Příklad:

```bash
cmake -S . -B build-debug -G Ninja -DCMAKE_BUILD_TYPE=Debug
cmake -S . -B build-release -G Ninja -DCMAKE_BUILD_TYPE=Release
```

Didaktická věta:
U Ninja a Make si konfiguraci vybíráš dopředu.

---

### Multi-config generátory (Visual Studio)

- konfigurace se volí při buildování
- jeden build adresář obsahuje více konfigurací
- vznikají adresáře Debug / Release

Didaktická věta:
Visual Studio vybírá konfiguraci až při překladu.

---

## Co uvidí student na disku

### Ninja / Make

```
build-debug/
build-release/
```

### Visual Studio

```
build/
├── Debug/
└── Release/
```

Didaktická věta:
Rozdílná struktura adresářů neznamená jiný princip.

---

## Doporučený postup pro výuku

Pro multiplatformní výuku:

- používat Ninja
- vytvářet oddělené build adresáře
- pojmenovávat je podle konfigurace

Příklad:

```bash
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Debug
cmake --build build
```

---

## Nejčastější chyby v tomto kroku

- očekávání složky Debug při použití Ninja
- změna CMAKE_BUILD_TYPE bez nové konfigurace
- míchání Debug a Release v jednom build adresáři

Didaktické pravidlo:
Jeden build adresář = jedna konfigurace.

---

## Shrnutí kroku

- Debug a Release mají jiný účel
- způsob volby konfigurace závisí na generátoru
- Ninja a Make jsou single-config
- Visual Studio je multi-config

Další krok:
generátory – Makefiles × Ninja × Visual Studio.
