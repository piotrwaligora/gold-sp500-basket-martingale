# Zestawienie zamówienia `glfx-s2-bc3`

Wygenerowano 2026-12-05 20:36. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `449346e`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 7/7 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S2C3-A | backtest | 2023-01-01 – 2025-12-31 | `f19cc920` / `fdd537f6` | ZGODNE | 310 | 4 655,10 | 4 644,24 | 3 326,99 | 3 343,38 | 1 120,27 (9.34%) | −10,86 (profil tickmill_eu_raw) | −1 317,25 |
| S2C3-B | backtest | 2023-01-01 – 2025-12-31 | `a60900c1` / `f73aa5df` | ZGODNE | 300 | 6 188,29 | 6 178,15 | 4 588,02 | 4 607,50 | 1 558,15 (12.48%) | −10,14 (profil tickmill_eu_raw) | −1 590,13 |
| S2C3-C | backtest | 2023-01-01 – 2025-12-31 | `09b36de4` / `34ccfa2a` | ZGODNE | 488 | 5 716,33 | 5 700,73 | 4 501,16 | 4 516,18 | 1 690,92 (13.45%) | −15,60 (profil tickmill_eu_raw) | −1 199,57 |
| S2C3-D | backtest | 2023-01-01 – 2025-12-31 | `01f62b3c` / `4bdc5118` | ZGODNE | 198 | 5 347,92 | 5 341,98 | 4 177,21 | 4 200,47 | 1 052,94 (8.69%) | −5,94 (profil tickmill_eu_raw) | −1 164,77 |
| S2C3-E | backtest | 2023-01-01 – 2025-12-31 | `6d3ccb45` / `75074be1` | ZGODNE | 238 | 5 214,98 | 5 207,78 | 4 078,60 | 4 095,63 | 1 089,59 (9.04%) | −7,20 (profil tickmill_eu_raw) | −1 129,18 |
| S2C3-F | backtest | 2023-01-01 – 2025-12-31 | `a1a00b4c` / `ed443295` | ZGODNE | 120 | 4 929,70 | 4 926,10 | 3 802,56 | 3 820,40 | 858,07 (7.19%) | −3,60 (profil tickmill_eu_raw) | −1 123,54 |
| S2C3-G | backtest | 2023-01-01 – 2025-12-31 | `14bd3cdd` / `9c60f9fb` | ZGODNE | 244 | 5 333,19 | 5 325,87 | 4 183,01 | 4 201,59 | 1 038,41 (8.61%) | −7,32 (profil tickmill_eu_raw) | −1 142,86 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `AL1C5`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2023 | S2C3-A | — | tak | 80 | 468,20 | 465,35 | 113,95 | 100,63 |
| 2024 | S2C3-A | — | tak | 84 | 1 903,20 | 1 900,14 | 1 520,46 | 1 498,11 |
| 2025 | S2C3-A | — | tak | 146 | 2 283,70 | 2 278,75 | 1 692,58 | 1 744,64 |

**Poza okresem optymalizacji: 3 lat.** Na plusie: spread: 3/3; spread + prowizja: 3/3; spread + prowizja + swap testera: 3/3; spread + prowizja + finansowanie historyczne: 3/3.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `BL1C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2023 | S2C3-B | — | tak | 68 | 1 181,91 | 1 179,54 | 712,74 | 691,64 |
| 2024 | S2C3-B | — | tak | 108 | 1 881,16 | 1 877,44 | 1 450,19 | 1 425,26 |
| 2025 | S2C3-B | — | tak | 124 | 3 125,22 | 3 121,17 | 2 425,09 | 2 490,60 |

**Poza okresem optymalizacji: 3 lat.** Na plusie: spread: 3/3; spread + prowizja: 3/3; spread + prowizja + swap testera: 3/3; spread + prowizja + finansowanie historyczne: 3/3.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `CL2C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2023 | S2C3-C | — | tak | 138 | 1 249,47 | 1 244,94 | 918,59 | 905,80 |
| 2024 | S2C3-C | — | tak | 138 | 1 700,52 | 1 696,08 | 1 331,60 | 1 313,20 |
| 2025 | S2C3-C | — | tak | 212 | 2 766,34 | 2 759,71 | 2 250,97 | 2 297,18 |

**Poza okresem optymalizacji: 3 lat.** Na plusie: spread: 3/3; spread + prowizja: 3/3; spread + prowizja + swap testera: 3/3; spread + prowizja + finansowanie historyczne: 3/3.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `DL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2023 | S2C3-D | — | tak | 44 | 916,23 | 914,88 | 632,06 | 623,47 |
| 2024 | S2C3-D | — | tak | 58 | 1 465,59 | 1 463,85 | 1 109,32 | 1 091,00 |
| 2025 | S2C3-D | — | tak | 96 | 2 966,10 | 2 963,25 | 2 435,83 | 2 486,00 |

**Poza okresem optymalizacji: 3 lat.** Na plusie: spread: 3/3; spread + prowizja: 3/3; spread + prowizja + swap testera: 3/3; spread + prowizja + finansowanie historyczne: 3/3.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `EL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2023 | S2C3-E | — | tak | 56 | 946,33 | 944,62 | 652,45 | 642,86 |
| 2024 | S2C3-E | — | tak | 70 | 1 411,70 | 1 409,60 | 1 124,04 | 1 103,42 |
| 2025 | S2C3-E | — | tak | 112 | 2 856,95 | 2 853,56 | 2 302,11 | 2 349,35 |

**Poza okresem optymalizacji: 3 lat.** Na plusie: spread: 3/3; spread + prowizja: 3/3; spread + prowizja + swap testera: 3/3; spread + prowizja + finansowanie historyczne: 3/3.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `FL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2023 | S2C3-F | — | tak | 28 | 876,57 | 875,70 | 587,97 | 578,36 |
| 2024 | S2C3-F | — | tak | 34 | 1 355,30 | 1 354,28 | 1 067,31 | 1 047,14 |
| 2025 | S2C3-F | — | tak | 58 | 2 697,83 | 2 696,12 | 2 147,28 | 2 194,90 |

**Poza okresem optymalizacji: 3 lat.** Na plusie: spread: 3/3; spread + prowizja: 3/3; spread + prowizja + swap testera: 3/3; spread + prowizja + finansowanie historyczne: 3/3.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `GL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2023 | S2C3-G | — | tak | 56 | 946,33 | 944,62 | 652,45 | 642,86 |
| 2024 | S2C3-G | — | tak | 70 | 1 411,70 | 1 409,60 | 1 124,04 | 1 103,42 |
| 2025 | S2C3-G | — | tak | 118 | 2 975,16 | 2 971,65 | 2 406,52 | 2 455,31 |

**Poza okresem optymalizacji: 3 lat.** Na plusie: spread: 3/3; spread + prowizja: 3/3; spread + prowizja + swap testera: 3/3; spread + prowizja + finansowanie historyczne: 3/3.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- S2C3-A: [saldo](png/S2C3-A/aifactory-532824ad578a488f933a36ff5bbbddd3.png), [histogram](png/S2C3-A/aifactory-532824ad578a488f933a36ff5bbbddd3-hst.png), [MFE/MAE](png/S2C3-A/aifactory-532824ad578a488f933a36ff5bbbddd3-mfemae.png), [czas trzymania](png/S2C3-A/aifactory-532824ad578a488f933a36ff5bbbddd3-holding.png)
- S2C3-B: [saldo](png/S2C3-B/aifactory-5d667609d7e544f9b41aa8195c7717f8.png), [histogram](png/S2C3-B/aifactory-5d667609d7e544f9b41aa8195c7717f8-hst.png), [MFE/MAE](png/S2C3-B/aifactory-5d667609d7e544f9b41aa8195c7717f8-mfemae.png), [czas trzymania](png/S2C3-B/aifactory-5d667609d7e544f9b41aa8195c7717f8-holding.png)
- S2C3-C: [saldo](png/S2C3-C/aifactory-91d0746bfc0f4810b81984cdb7f93601.png), [histogram](png/S2C3-C/aifactory-91d0746bfc0f4810b81984cdb7f93601-hst.png), [MFE/MAE](png/S2C3-C/aifactory-91d0746bfc0f4810b81984cdb7f93601-mfemae.png), [czas trzymania](png/S2C3-C/aifactory-91d0746bfc0f4810b81984cdb7f93601-holding.png)
- S2C3-D: [saldo](png/S2C3-D/aifactory-b700861ad72e44eb9f1233e4d81b2fcf.png), [histogram](png/S2C3-D/aifactory-b700861ad72e44eb9f1233e4d81b2fcf-hst.png), [MFE/MAE](png/S2C3-D/aifactory-b700861ad72e44eb9f1233e4d81b2fcf-mfemae.png), [czas trzymania](png/S2C3-D/aifactory-b700861ad72e44eb9f1233e4d81b2fcf-holding.png)
- S2C3-E: [saldo](png/S2C3-E/aifactory-5ae43220d8604f5db0d3faeb1b5e52d6.png), [histogram](png/S2C3-E/aifactory-5ae43220d8604f5db0d3faeb1b5e52d6-hst.png), [MFE/MAE](png/S2C3-E/aifactory-5ae43220d8604f5db0d3faeb1b5e52d6-mfemae.png), [czas trzymania](png/S2C3-E/aifactory-5ae43220d8604f5db0d3faeb1b5e52d6-holding.png)
- S2C3-F: [saldo](png/S2C3-F/aifactory-56cf2d5aa1984933b58072ab7a079c9b.png), [histogram](png/S2C3-F/aifactory-56cf2d5aa1984933b58072ab7a079c9b-hst.png), [MFE/MAE](png/S2C3-F/aifactory-56cf2d5aa1984933b58072ab7a079c9b-mfemae.png), [czas trzymania](png/S2C3-F/aifactory-56cf2d5aa1984933b58072ab7a079c9b-holding.png)
- S2C3-G: [saldo](png/S2C3-G/aifactory-cf0c3d420165413baa41a34ed05e2c75.png), [histogram](png/S2C3-G/aifactory-cf0c3d420165413baa41a34ed05e2c75-hst.png), [MFE/MAE](png/S2C3-G/aifactory-cf0c3d420165413baa41a34ed05e2c75-mfemae.png), [czas trzymania](png/S2C3-G/aifactory-cf0c3d420165413baa41a34ed05e2c75-holding.png)

## Szczegóły kontroli

### S2C3-A: ZGODNE

- task `f19cc920-db26-4b53-85df-36fe0bbeaf6b`, job `fdd537f6a34b441db3f41332b5ec7091`, run `532824ad578a488f933a36ff5bbbddd3`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 310 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −1 300,86 zamiast swapu testera −1 317,25
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2C3-B: ZGODNE

- task `a60900c1-f013-4061-82f6-c56de8969be9`, job `f73aa5dfcfeb4324a5d257d356b3e732`, run `5d667609d7e544f9b41aa8195c7717f8`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 300 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −1 570,65 zamiast swapu testera −1 590,13
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2C3-C: ZGODNE

- task `09b36de4-0cdc-4ce1-8af0-a45c74488256`, job `34ccfa2adb2641198c9dc34df6792838`, run `91d0746bfc0f4810b81984cdb7f93601`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 488 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −1 184,55 zamiast swapu testera −1 199,57
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2C3-D: ZGODNE

- task `01f62b3c-bc04-4949-8428-929c148e9ca1`, job `4bdc511844254099971a7bae74f9170b`, run `b700861ad72e44eb9f1233e4d81b2fcf`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 198 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −1 141,51 zamiast swapu testera −1 164,77
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2C3-E: ZGODNE

- task `6d3ccb45-a4e0-4512-b09d-2b3a94b08983`, job `75074be1e8304a88b5219674d9f7b77d`, run `5ae43220d8604f5db0d3faeb1b5e52d6`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 238 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −1 112,15 zamiast swapu testera −1 129,18
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2C3-F: ZGODNE

- task `a1a00b4c-e7c8-4cfb-992d-35f1be92917c`, job `ed44329502254aa29ecd0e3d91a76556`, run `56cf2d5aa1984933b58072ab7a079c9b`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 120 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −1 105,70 zamiast swapu testera −1 123,54
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2C3-G: ZGODNE

- task `14bd3cdd-4aa0-4c0d-92c9-558f8fdf2bb4`, job `9c60f9fbde7744c7822e3fd92698538a`, run `cf0c3d420165413baa41a34ed05e2c75`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 244 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −1 124,28 zamiast swapu testera −1 142,86
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
