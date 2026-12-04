# Zestawienie zamówienia `glfx-full25`

Wygenerowano 2026-12-04 02:54. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `ab8fc09`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 3/3 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F-A25 | backtest | 2013-10-16 – 2025-12-31 | `01f1fb6b` / `facdf617` | ZGODNE | 1270 | 15 086,73 | 15 036,27 | 12 701,14 | 12 543,92 | 3 185,14 (15.91%) | −50,46 (profil tickmill_eu_raw) | −2 335,13 |
| F-B25 | backtest | 2013-10-16 – 2025-12-31 | `ff528e4f` / `6bb1180a` | ZGODNE | 1484 | 16 080,24 | 16 021,80 | 13 431,15 | 13 293,82 | 2 631,18 (12.69%) | −58,44 (profil tickmill_eu_raw) | −2 590,65 |
| F-C25 | backtest | 2013-10-16 – 2025-12-31 | `a45c3344` / `2195c28c` | ZGODNE | 1610 | 11 954,05 | 11 900,59 | 9 682,54 | 9 596,73 | 1 818,53 (10.42%) | −53,46 (profil tickmill_eu_raw) | −2 218,05 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `A25`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | F-A25 | — | niepełny | 26 | 168,87 | 167,82 | 144,25 | 155,51 |
| 2014 | F-A25 | — | tak | 66 | 501,84 | 499,38 | 386,11 | 440,84 |
| 2015 | F-A25 | — | tak | 56 | 409,71 | 406,98 | 269,24 | 334,33 |
| 2016 | F-A25 | — | tak | 62 | 186,15 | 183,66 | −100,99 | 16,77 |
| 2017 | F-A25 | — | tak | 28 | 379,10 | 378,20 | 277,54 | 300,75 |
| 2018 | F-A25 | — | tak | 94 | 548,98 | 545,08 | 419,06 | 419,73 |
| 2019 | F-A25 | — | tak | 50 | 618,69 | 617,13 | 517,08 | 507,35 |
| 2020 | F-A25 | — | tak | 308 | 3 010,82 | 2 998,22 | 2 792,26 | 2 876,02 |
| 2021 | F-A25 | — | tak | 74 | 972,81 | 969,93 | 765,34 | 864,67 |
| 2022 | F-A25 | — | tak | 176 | 1 500,49 | 1 492,87 | 1 211,25 | 1 215,42 |
| 2023 | F-A25 | — | tak | 90 | 1 380,58 | 1 377,16 | 1 162,09 | 967,55 |
| 2024 | F-A25 | — | tak | 86 | 1 804,68 | 1 801,56 | 1 609,89 | 1 429,28 |
| 2025 | F-A25 | — | tak | 154 | 3 604,01 | 3 598,28 | 3 248,02 | 3 015,70 |

**Poza okresem optymalizacji: 13 lat.** Na plusie: spread: 13/13; spread + prowizja: 13/13; spread + prowizja + swap testera: 12/13; spread + prowizja + finansowanie historyczne: 13/13.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `B25`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | F-B25 | — | niepełny | 22 | 150,75 | 149,88 | 129,65 | 139,38 |
| 2014 | F-B25 | — | tak | 82 | 598,78 | 595,78 | 438,35 | 514,30 |
| 2015 | F-B25 | — | tak | 52 | 484,42 | 481,93 | 242,17 | 355,25 |
| 2016 | F-B25 | — | tak | 64 | 650,92 | 647,92 | 400,85 | 503,84 |
| 2017 | F-B25 | — | tak | 50 | 514,11 | 512,46 | 360,18 | 401,34 |
| 2018 | F-B25 | — | tak | 90 | 577,65 | 573,87 | 423,49 | 420,54 |
| 2019 | F-B25 | — | tak | 80 | 791,72 | 789,08 | 680,92 | 670,23 |
| 2020 | F-B25 | — | tak | 364 | 2 847,39 | 2 833,47 | 2 662,15 | 2 728,44 |
| 2021 | F-B25 | — | tak | 106 | 1 109,54 | 1 105,58 | 900,38 | 999,53 |
| 2022 | F-B25 | — | tak | 192 | 1 685,99 | 1 676,45 | 1 330,72 | 1 336,03 |
| 2023 | F-B25 | — | tak | 100 | 1 296,94 | 1 293,34 | 1 067,61 | 861,01 |
| 2024 | F-B25 | — | tak | 118 | 1 795,43 | 1 791,35 | 1 574,80 | 1 374,41 |
| 2025 | F-B25 | — | tak | 164 | 3 576,60 | 3 570,69 | 3 219,88 | 2 989,52 |

**Poza okresem optymalizacji: 13 lat.** Na plusie: spread: 13/13; spread + prowizja: 13/13; spread + prowizja + swap testera: 13/13; spread + prowizja + finansowanie historyczne: 13/13.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `C25`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | F-C25 | — | niepełny | 26 | 145,89 | 144,96 | 125,42 | 134,78 |
| 2014 | F-C25 | — | tak | 56 | 250,74 | 248,88 | 126,42 | 185,58 |
| 2015 | F-C25 | — | tak | 22 | 83,49 | 82,53 | −206,32 | −70,45 |
| 2016 | F-C25 | — | tak | 76 | −41,84 | −44,30 | −229,80 | −153,76 |
| 2017 | F-C25 | — | tak | 74 | 410,90 | 408,62 | 308,96 | 331,90 |
| 2018 | F-C25 | — | tak | 88 | 450,71 | 447,53 | 334,23 | 333,69 |
| 2019 | F-C25 | — | tak | 96 | 625,07 | 622,13 | 518,96 | 508,82 |
| 2020 | F-C25 | — | tak | 414 | 2 569,06 | 2 555,20 | 2 394,87 | 2 459,32 |
| 2021 | F-C25 | — | tak | 108 | 837,96 | 834,36 | 658,35 | 743,64 |
| 2022 | F-C25 | — | tak | 154 | 999,49 | 993,85 | 713,98 | 729,67 |
| 2023 | F-C25 | — | tak | 132 | 980,08 | 975,82 | 768,71 | 585,58 |
| 2024 | F-C25 | — | tak | 150 | 1 664,81 | 1 660,01 | 1 462,59 | 1 278,44 |
| 2025 | F-C25 | — | tak | 214 | 2 977,69 | 2 971,00 | 2 706,17 | 2 529,52 |

**Poza okresem optymalizacji: 13 lat.** Na plusie: spread: 12/13; spread + prowizja: 12/13; spread + prowizja + swap testera: 11/13; spread + prowizja + finansowanie historyczne: 11/13.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- F-A25: [saldo](png/F-A25/aifactory-0485daa5b8074a4ca09d2f5e2ccb2691.png), [histogram](png/F-A25/aifactory-0485daa5b8074a4ca09d2f5e2ccb2691-hst.png), [MFE/MAE](png/F-A25/aifactory-0485daa5b8074a4ca09d2f5e2ccb2691-mfemae.png), [czas trzymania](png/F-A25/aifactory-0485daa5b8074a4ca09d2f5e2ccb2691-holding.png)
- F-B25: [saldo](png/F-B25/aifactory-f1b063c51bc4450b980de9e14d935e4a.png), [histogram](png/F-B25/aifactory-f1b063c51bc4450b980de9e14d935e4a-hst.png), [MFE/MAE](png/F-B25/aifactory-f1b063c51bc4450b980de9e14d935e4a-mfemae.png), [czas trzymania](png/F-B25/aifactory-f1b063c51bc4450b980de9e14d935e4a-holding.png)
- F-C25: [saldo](png/F-C25/aifactory-dc6e3b759ff644b49065408748d2a3a1.png), [histogram](png/F-C25/aifactory-dc6e3b759ff644b49065408748d2a3a1-hst.png), [MFE/MAE](png/F-C25/aifactory-dc6e3b759ff644b49065408748d2a3a1-mfemae.png), [czas trzymania](png/F-C25/aifactory-dc6e3b759ff644b49065408748d2a3a1-holding.png)

## Szczegóły kontroli

### F-A25: ZGODNE

- task `01f1fb6b-ca5c-4d85-bad2-34285dcd7536`, job `facdf617d96947f3b4154f8e0aeed81c`, run `0485daa5b8074a4ca09d2f5e2ccb2691`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 1270 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −2 492,35 zamiast swapu testera −2 335,13
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### F-B25: ZGODNE

- task `ff528e4f-69bd-4954-8384-8b25acb4541e`, job `6bb1180a93fd4c9b946c3abf1b2d3aba`, run `f1b063c51bc4450b980de9e14d935e4a`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 1484 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −2 727,98 zamiast swapu testera −2 590,65
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### F-C25: ZGODNE

- task `a45c3344-4ccb-46b4-ba9c-b5045a1e8e43`, job `2195c28c94f2402f8a8a2225a734e699`, run `dc6e3b759ff644b49065408748d2a3a1`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 1610 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −2 303,86 zamiast swapu testera −2 218,05
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
