# Krok 5 – Generátory (Makefiles × Ninja × Visual Studio)

## Cíl kroku

V tomto kroku:
- pochopíme, co je to generátor v CMake
- vysvětlíme rozdíl mezi Makefiles, Ninja a Visual Studio
- sjednotíme chování napříč platformami
- ujasníme si, proč ve výuce preferujeme Ninja

Navazujeme na Krok 4.

---

## Co je generátor v CMake

CMake sám nepřekládá program.
CMake **generuje soubory pro jiný nástroj**, který překlad provede.

Tento „jiný nástroj“ se volí pomocí **generátoru**.

Didaktická věta:
Generátor určuje, *jaký build nástroj* CMake vytvoří.

---

## Přehled nejčastějších generátorů

- **Unix Makefiles**
- **Ninja**
- **Visual Studio**

Každý z nich:
- používá jiný build nástroj
- má jiné chování
- má jiné výhody a nevýhody

---

## Unix Makefiles

- generuje klasický Makefile
- používá nástroj `make`
- historicky velmi rozšířený

Vlastnosti:
- single-config (Debug nebo Release)
- pomalejší při větších projektech
- jednoduchý, ale křehčí

Didaktická věta:
Makefile je srozumitelný, ale špatně se škáluje.

---

## Ninja

- generuje soubory pro nástroj Ninja
- navržený speciálně pro CMake
- velmi rychlý

Vlastnosti:
- single-config
- minimální výstup
- ideální pro terminál a skripty

Didaktická věta:
Ninja dělá jednu věc – a dělá ji rychle.

---

## Visual Studio

- generuje projekt pro Visual Studio
- používá MSBuild
- typický svět Windows

Vlastnosti:
- multi-config
- vznikají složky Debug / Release
- silná vazba na IDE

Didaktická věta:
Visual Studio skrývá build proces za IDE.

---

## Srovnání generátorů

| Generátor        | Typ           | Build adresář | Rychlost | Výuka |
|-----------------|---------------|---------------|----------|-------|
| Unix Makefiles | single-config | 1 = 1 config  | střední  | ⚠️ |
| Ninja           | single-config | 1 = 1 config  | vysoká   | ✅ |
| Visual Studio   | multi-config  | více v jednom | střední  | ⚠️ |

---

## Jak zvolit generátor

Generátor se volí **při konfiguraci projektu**:

```bash
cmake -S . -B build -G Ninja
```

Změna generátoru:
- znamená **nový build adresář**
- nelze ji provést „za běhu“

Didaktická věta:
Změnil jsem generátor → nový build adresář.

---

## Proč ve výuce volíme Ninja

- stejné chování na Windows / Linux / macOS
- žádná vazba na konkrétní IDE
- rychlá odezva
- jednoduchý mentální model

Didaktická věta:
Ve výuce chceme stejné chování, ne stejné nástroje.

---

## Nejčastější chyby v tomto kroku

- míchání různých generátorů v jednom build adresáři
- očekávání Debug/Release složek u Ninja
- změna generátoru bez smazání build adresáře

Didaktické pravidlo:
Jeden build adresář = jeden generátor.

---

## Shrnutí kroku

- generátor určuje, jaký build nástroj CMake vytvoří
- Make, Ninja a Visual Studio se chovají rozdílně
- Ninja je nejvhodnější pro multiplatformní výuku

Další krok:
doporučená struktura projektu.
