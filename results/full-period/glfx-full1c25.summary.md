# Zestawienie zamówienia `glfx-full1c25`

Wygenerowano 2026-12-04 12:40. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `ab8fc09`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 3/3 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F-D25 | backtest | 2013-10-16 – 2025-12-31 | `8b4de4ad` / `1e11593e` | ZGODNE | 556 | 10 073,24 | 10 056,56 | 7 783,91 | 7 563,96 | 2 792,91 (21.21%) | −16,68 (profil tickmill_eu_raw) | −2 272,65 |
| F-E25 | backtest | 2013-10-16 – 2025-12-31 | `6cd8a2f7` / `b1150006` | ZGODNE | 702 | 10 583,73 | 10 561,95 | 8 470,41 | 8 335,03 | 2 491,16 (21.48%) | −21,78 (profil tickmill_eu_raw) | −2 091,54 |
| F-F25 | backtest | 2013-10-16 – 2025-12-31 | `41038ddf` / `9bc9139e` | ZGODNE | 348 | 8 682,76 | 8 672,32 | 6 668,42 | 6 420,81 | 2 290,43 (18.09%) | −10,44 (profil tickmill_eu_raw) | −2 003,90 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `D25`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | F-D25 | — | niepełny | 6 | 122,30 | 122,06 | 118,91 | 120,42 |
| 2014 | F-D25 | — | tak | 28 | 356,07 | 355,26 | 185,06 | 266,83 |
| 2015 | F-D25 | — | tak | 8 | 105,97 | 105,67 | 50,21 | 76,42 |
| 2016 | F-D25 | — | tak | 30 | 231,88 | 231,01 | 28,70 | 117,94 |
| 2017 | F-D25 | — | tak | 16 | 326,17 | 325,72 | 156,83 | 205,98 |
| 2018 | F-D25 | — | tak | 28 | 204,17 | 203,30 | 101,00 | 102,16 |
| 2019 | F-D25 | — | tak | 34 | 540,65 | 539,66 | 420,60 | 408,44 |
| 2020 | F-D25 | — | tak | 120 | 1 590,50 | 1 586,90 | 1 429,85 | 1 493,54 |
| 2021 | F-D25 | — | tak | 46 | 685,89 | 684,51 | 541,32 | 610,63 |
| 2022 | F-D25 | — | tak | 12 | 176,31 | 175,80 | 116,82 | 145,07 |
| 2023 | F-D25 | — | tak | 56 | 1 260,53 | 1 259,00 | 638,27 | 381,01 |
| 2024 | F-D25 | — | tak | 70 | 1 494,62 | 1 492,52 | 1 310,95 | 1 142,31 |
| 2025 | F-D25 | — | tak | 102 | 2 978,18 | 2 975,15 | 2 685,39 | 2 493,21 |

**Poza okresem optymalizacji: 13 lat.** Na plusie: spread: 13/13; spread + prowizja: 13/13; spread + prowizja + swap testera: 13/13; spread + prowizja + finansowanie historyczne: 13/13.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `E25`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | F-E25 | — | niepełny | 8 | 114,08 | 113,78 | 110,63 | 112,14 |
| 2014 | F-E25 | — | tak | 24 | 212,55 | 211,86 | 87,81 | 147,40 |
| 2015 | F-E25 | — | tak | 18 | 270,38 | 269,69 | 94,48 | 177,07 |
| 2016 | F-E25 | — | tak | 40 | 429,79 | 428,53 | 331,59 | 372,06 |
| 2017 | F-E25 | — | tak | 18 | 304,42 | 303,91 | 137,31 | 185,61 |
| 2018 | F-E25 | — | tak | 32 | 251,03 | 250,04 | 160,47 | 161,88 |
| 2019 | F-E25 | — | tak | 46 | 561,99 | 560,64 | 441,00 | 428,93 |
| 2020 | F-E25 | — | tak | 150 | 1 769,12 | 1 764,38 | 1 596,48 | 1 664,88 |
| 2021 | F-E25 | — | tak | 48 | 628,31 | 626,87 | 487,53 | 555,02 |
| 2022 | F-E25 | — | tak | 44 | 706,01 | 704,42 | 320,08 | 328,58 |
| 2023 | F-E25 | — | tak | 68 | 941,93 | 939,92 | 766,10 | 612,28 |
| 2024 | F-E25 | — | tak | 78 | 1 435,18 | 1 432,84 | 1 261,16 | 1 099,50 |
| 2025 | F-E25 | — | tak | 128 | 2 958,94 | 2 955,07 | 2 675,77 | 2 489,68 |

**Poza okresem optymalizacji: 13 lat.** Na plusie: spread: 13/13; spread + prowizja: 13/13; spread + prowizja + swap testera: 13/13; spread + prowizja + finansowanie historyczne: 13/13.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `F25`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | F-F25 | — | niepełny | 4 | 93,75 | 93,60 | 92,04 | 92,78 |
| 2014 | F-F25 | — | tak | 10 | 154,29 | 153,99 | 39,32 | 94,36 |
| 2015 | F-F25 | — | tak | 14 | 195,73 | 195,28 | 75,63 | 132,14 |
| 2016 | F-F25 | — | tak | 24 | 150,45 | 149,76 | 23,77 | 75,07 |
| 2017 | F-F25 | — | tak | 16 | 353,27 | 352,79 | 256,74 | 278,89 |
| 2018 | F-F25 | — | tak | 14 | 113,45 | 113,00 | 43,51 | 46,19 |
| 2019 | F-F25 | — | tak | 28 | 538,82 | 538,01 | 396,71 | 382,90 |
| 2020 | F-F25 | — | tak | 70 | 1 398,95 | 1 396,85 | 1 228,87 | 1 297,53 |
| 2021 | F-F25 | — | tak | 22 | 499,17 | 498,51 | 373,09 | 433,68 |
| 2022 | F-F25 | — | tak | 12 | 154,65 | 154,17 | 98,94 | 125,60 |
| 2023 | F-F25 | — | tak | 38 | 1 144,51 | 1 143,49 | 597,93 | 361,22 |
| 2024 | F-F25 | — | tak | 36 | 1 290,25 | 1 289,17 | 1 142,37 | 1 000,72 |
| 2025 | F-F25 | — | tak | 60 | 2 595,47 | 2 593,70 | 2 299,50 | 2 099,73 |

**Poza okresem optymalizacji: 13 lat.** Na plusie: spread: 13/13; spread + prowizja: 13/13; spread + prowizja + swap testera: 13/13; spread + prowizja + finansowanie historyczne: 13/13.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- F-D25: [saldo](png/F-D25/aifactory-557575d92f384d5a84667fe51560aac5.png), [histogram](png/F-D25/aifactory-557575d92f384d5a84667fe51560aac5-hst.png), [MFE/MAE](png/F-D25/aifactory-557575d92f384d5a84667fe51560aac5-mfemae.png), [czas trzymania](png/F-D25/aifactory-557575d92f384d5a84667fe51560aac5-holding.png)
- F-E25: [saldo](png/F-E25/aifactory-1b106866544447029f53694b29f62a71.png), [histogram](png/F-E25/aifactory-1b106866544447029f53694b29f62a71-hst.png), [MFE/MAE](png/F-E25/aifactory-1b106866544447029f53694b29f62a71-mfemae.png), [czas trzymania](png/F-E25/aifactory-1b106866544447029f53694b29f62a71-holding.png)
- F-F25: [saldo](png/F-F25/aifactory-6241ca1f075344019248032f877df799.png), [histogram](png/F-F25/aifactory-6241ca1f075344019248032f877df799-hst.png), [MFE/MAE](png/F-F25/aifactory-6241ca1f075344019248032f877df799-mfemae.png), [czas trzymania](png/F-F25/aifactory-6241ca1f075344019248032f877df799-holding.png)

## Szczegóły kontroli

### F-D25: ZGODNE

- task `8b4de4ad-8c17-470b-b095-68be29529faa`, job `1e11593ea457490db10954b5cb042c7e`, run `557575d92f384d5a84667fe51560aac5`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 556 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −2 492,60 zamiast swapu testera −2 272,65
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### F-E25: ZGODNE

- task `6cd8a2f7-9a1a-4143-8a22-bec184224f87`, job `b1150006adf64c5c8d355217ff364d34`, run `1b106866544447029f53694b29f62a71`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 702 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −2 226,92 zamiast swapu testera −2 091,54
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### F-F25: ZGODNE

- task `41038ddf-0f36-4c84-8ba5-58339ed79fc0`, job `9bc9139ea0c9442d8290a43e922998e7`, run `6241ca1f075344019248032f877df799`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 348 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −2 251,51 zamiast swapu testera −2 003,90
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
