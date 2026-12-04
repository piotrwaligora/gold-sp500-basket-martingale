# Zestawienie zamówienia `glfx-full1c`

Wygenerowano 2026-12-04 12:40. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `ab8fc09`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 3/3 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F-D26 | backtest | 2013-10-16 – 2026-10-09 | `8ec64168` / `f54f2ad4` | ZGODNE | 686 | 13 350,04 | 13 329,46 | 10 825,59 | 10 588,34 | 3 078,13 (15.42%) | −20,58 (profil tickmill_eu_raw) | −2 503,87 |
| F-E26 | backtest | 2013-10-16 – 2026-10-09 | `de2c042c` / `284d7afd` | ZGODNE | 830 | 13 588,59 | 13 562,85 | 11 072,89 | 10 811,90 | 3 567,25 (17.24%) | −25,74 (profil tickmill_eu_raw) | −2 489,96 |
| F-F26 | backtest | 2013-10-16 – 2026-10-09 | `8806e163` / `349805e7` | ZGODNE | 398 | 10 925,07 | 10 913,13 | 8 459,82 | 8 098,67 | 3 062,03 (16.73%) | −11,94 (profil tickmill_eu_raw) | −2 453,31 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `D26`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | F-D26 | — | niepełny | 6 | 123,60 | 123,36 | 119,83 | 121,57 |
| 2014 | F-D26 | — | tak | 28 | 358,69 | 357,88 | 182,95 | 269,76 |
| 2015 | F-D26 | — | tak | 8 | 109,81 | 109,51 | 51,11 | 79,52 |
| 2016 | F-D26 | — | tak | 30 | 235,21 | 234,34 | 25,63 | 121,23 |
| 2017 | F-D26 | — | tak | 16 | 329,68 | 329,23 | 154,49 | 209,02 |
| 2018 | F-D26 | — | tak | 28 | 203,60 | 202,73 | 96,76 | 101,02 |
| 2019 | F-D26 | — | tak | 34 | 544,93 | 543,94 | 421,24 | 412,83 |
| 2020 | F-D26 | — | tak | 128 | 1 674,37 | 1 670,53 | 1 512,28 | 1 579,00 |
| 2021 | F-D26 | — | tak | 46 | 689,57 | 688,19 | 540,26 | 614,11 |
| 2022 | F-D26 | — | tak | 34 | 518,50 | 517,45 | 197,94 | 223,04 |
| 2023 | F-D26 | — | tak | 54 | 903,68 | 902,09 | 728,52 | 587,07 |
| 2024 | F-D26 | — | tak | 72 | 1 540,26 | 1 538,10 | 1 339,96 | 1 166,71 |
| 2025 | F-D26 | — | tak | 100 | 3 189,84 | 3 186,84 | 2 895,59 | 2 715,84 |
| 2026 | F-D26 | — | niepełny | 102 | 2 928,30 | 2 925,27 | 2 559,03 | 2 387,62 |

**Poza okresem optymalizacji: 14 lat.** Na plusie: spread: 14/14; spread + prowizja: 14/14; spread + prowizja + swap testera: 14/14; spread + prowizja + finansowanie historyczne: 14/14.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `E26`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | F-E26 | — | niepełny | 8 | 114,14 | 113,84 | 110,59 | 112,21 |
| 2014 | F-E26 | — | tak | 24 | 213,86 | 213,17 | 83,98 | 148,09 |
| 2015 | F-E26 | — | tak | 18 | 221,61 | 220,98 | 75,13 | 146,09 |
| 2016 | F-E26 | — | tak | 40 | 428,17 | 426,91 | 326,73 | 370,32 |
| 2017 | F-E26 | — | tak | 18 | 307,97 | 307,46 | 135,42 | 188,93 |
| 2018 | F-E26 | — | tak | 32 | 258,71 | 257,72 | 158,05 | 162,45 |
| 2019 | F-E26 | — | tak | 46 | 564,58 | 563,23 | 439,93 | 431,60 |
| 2020 | F-E26 | — | tak | 158 | 1 821,56 | 1 816,58 | 1 651,25 | 1 720,98 |
| 2021 | F-E26 | — | tak | 58 | 742,06 | 740,32 | 574,77 | 657,37 |
| 2022 | F-E26 | — | tak | 50 | 722,23 | 720,46 | 353,35 | 367,99 |
| 2023 | F-E26 | — | tak | 68 | 946,60 | 944,59 | 765,81 | 617,62 |
| 2024 | F-E26 | — | tak | 76 | 1 426,47 | 1 424,19 | 1 246,74 | 1 090,01 |
| 2025 | F-E26 | — | tak | 126 | 3 180,90 | 3 177,06 | 2 898,63 | 2 725,93 |
| 2026 | F-E26 | — | niepełny | 108 | 2 639,73 | 2 636,34 | 2 252,51 | 2 072,31 |

**Poza okresem optymalizacji: 14 lat.** Na plusie: spread: 14/14; spread + prowizja: 14/14; spread + prowizja + swap testera: 14/14; spread + prowizja + finansowanie historyczne: 14/14.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `F26`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | F-F26 | — | niepełny | 4 | 93,75 | 93,60 | 92,01 | 92,78 |
| 2014 | F-F26 | — | tak | 10 | 156,35 | 156,05 | 38,14 | 96,57 |
| 2015 | F-F26 | — | tak | 14 | 198,65 | 198,20 | 74,29 | 134,74 |
| 2016 | F-F26 | — | tak | 24 | 317,76 | 317,04 | 195,00 | 247,26 |
| 2017 | F-F26 | — | tak | 18 | 318,62 | 318,11 | 206,07 | 236,45 |
| 2018 | F-F26 | — | tak | 20 | 237,46 | 236,83 | 164,67 | 169,74 |
| 2019 | F-F26 | — | tak | 32 | 471,92 | 470,99 | 332,91 | 323,85 |
| 2020 | F-F26 | — | tak | 62 | 1 274,12 | 1 272,26 | 1 116,19 | 1 181,55 |
| 2021 | F-F26 | — | tak | 22 | 551,32 | 550,66 | 405,20 | 477,61 |
| 2022 | F-F26 | — | tak | 12 | 86,72 | 86,24 | 24,86 | 55,43 |
| 2023 | F-F26 | — | tak | 38 | 1 161,61 | 1 160,59 | 598,35 | 378,44 |
| 2024 | F-F26 | — | tak | 36 | 1 292,26 | 1 291,18 | 1 139,75 | 1 002,45 |
| 2025 | F-F26 | — | tak | 62 | 2 971,02 | 2 969,16 | 2 669,96 | 2 481,18 |
| 2026 | F-F26 | — | niepełny | 44 | 1 793,51 | 1 792,22 | 1 402,42 | 1 220,62 |

**Poza okresem optymalizacji: 14 lat.** Na plusie: spread: 14/14; spread + prowizja: 14/14; spread + prowizja + swap testera: 14/14; spread + prowizja + finansowanie historyczne: 14/14.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- F-D26: [saldo](png/F-D26/aifactory-9f859034a47d49a1bd0ae5b3caeac258.png), [histogram](png/F-D26/aifactory-9f859034a47d49a1bd0ae5b3caeac258-hst.png), [MFE/MAE](png/F-D26/aifactory-9f859034a47d49a1bd0ae5b3caeac258-mfemae.png), [czas trzymania](png/F-D26/aifactory-9f859034a47d49a1bd0ae5b3caeac258-holding.png)
- F-E26: [saldo](png/F-E26/aifactory-81e3601dfc7a41d59425dfda96b3f966.png), [histogram](png/F-E26/aifactory-81e3601dfc7a41d59425dfda96b3f966-hst.png), [MFE/MAE](png/F-E26/aifactory-81e3601dfc7a41d59425dfda96b3f966-mfemae.png), [czas trzymania](png/F-E26/aifactory-81e3601dfc7a41d59425dfda96b3f966-holding.png)
- F-F26: [saldo](png/F-F26/aifactory-5dba340357b44e2b80adbfc75b7ca924.png), [histogram](png/F-F26/aifactory-5dba340357b44e2b80adbfc75b7ca924-hst.png), [MFE/MAE](png/F-F26/aifactory-5dba340357b44e2b80adbfc75b7ca924-mfemae.png), [czas trzymania](png/F-F26/aifactory-5dba340357b44e2b80adbfc75b7ca924-holding.png)

## Szczegóły kontroli

### F-D26: ZGODNE

- task `8ec64168-40c7-491d-a3a8-23cf12b63305`, job `f54f2ad433d34688b30535d43987e005`, run `9f859034a47d49a1bd0ae5b3caeac258`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 686 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −2 741,12 zamiast swapu testera −2 503,87
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### F-E26: ZGODNE

- task `de2c042c-885c-4b7e-a33b-8cd1cfb12e25`, job `284d7afd42c342339e6eb5eb31f8c156`, run `81e3601dfc7a41d59425dfda96b3f966`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 830 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −2 750,95 zamiast swapu testera −2 489,96
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### F-F26: ZGODNE

- task `8806e163-2a83-47ec-ad26-e88ca8b6afff`, job `349805e7087647f2817137606b51e5e4`, run `5dba340357b44e2b80adbfc75b7ca924`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 398 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −2 814,46 zamiast swapu testera −2 453,31
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
