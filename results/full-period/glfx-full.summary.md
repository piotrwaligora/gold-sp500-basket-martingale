# Zestawienie zamówienia `glfx-full`

Wygenerowano 2026-12-04 02:54. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `ab8fc09`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 4/4 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F-BH | backtest | 2013-10-16 – 2026-10-09 | `9ebd6c2c` / `dd3380d3` | ZGODNE | 2 | 7 461,75 | 7 461,69 | 5 119,27 | 5 117,35 | 1 949,79 (12.04%) | −0,06 (profil tickmill_eu_raw) | −2 342,42 |
| F-A26 | backtest | 2013-10-16 – 2026-10-09 | `89b6cc45` / `3b549c83` | ZGODNE | 1468 | 20 204,26 | 20 145,28 | 17 338,84 | 17 037,25 | 10 737,99 (42.39%) | −58,98 (profil tickmill_eu_raw) | −2 806,44 |
| F-B26 | backtest | 2013-10-16 – 2026-10-09 | `37c54f9f` / `17cb5759` | ZGODNE | 1664 | 21 303,98 | 21 237,68 | 17 896,15 | 17 562,16 | 13 156,96 (50.85%) | −66,30 (profil tickmill_eu_raw) | −3 341,53 |
| F-C26 | backtest | 2013-10-16 – 2026-10-09 | `2fc97885` / `bb49088e` | ZGODNE | 1864 | 16 412,21 | 16 349,81 | 13 740,53 | 13 541,03 | 6 194,29 (28.08%) | −62,40 (profil tickmill_eu_raw) | −2 609,28 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `bh`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | F-BH | — | niepełny | 0 | 0,00 | −0,03 | −0,03 | −0,03 |
| 2014 | F-BH | — | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2015 | F-BH | — | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2016 | F-BH | — | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2017 | F-BH | — | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2018 | F-BH | — | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2019 | F-BH | — | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2020 | F-BH | — | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2021 | F-BH | — | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2022 | F-BH | — | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2023 | F-BH | — | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2024 | F-BH | — | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2025 | F-BH | — | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2026 | F-BH | — | niepełny | 2 | 7 461,75 | 7 461,72 | 5 119,30 | 5 117,38 |

**Poza okresem optymalizacji: 14 lat.** Na plusie: spread: 1/14; spread + prowizja: 1/14; spread + prowizja + swap testera: 1/14; spread + prowizja + finansowanie historyczne: 1/14.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `A26`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | F-A26 | — | niepełny | 26 | 181,45 | 180,40 | 157,91 | 169,05 |
| 2014 | F-A26 | — | tak | 58 | 370,95 | 368,79 | 231,91 | 300,15 |
| 2015 | F-A26 | — | tak | 54 | 411,71 | 409,04 | 268,92 | 337,36 |
| 2016 | F-A26 | — | tak | 58 | −194,77 | −197,02 | −470,32 | −352,60 |
| 2017 | F-A26 | — | tak | 28 | 382,64 | 381,74 | 277,56 | 304,11 |
| 2018 | F-A26 | — | tak | 94 | 547,59 | 543,69 | 412,66 | 417,07 |
| 2019 | F-A26 | — | tak | 60 | 756,48 | 754,44 | 638,19 | 631,51 |
| 2020 | F-A26 | — | tak | 336 | 3 221,50 | 3 207,82 | 3 021,92 | 3 098,68 |
| 2021 | F-A26 | — | tak | 80 | 1 030,73 | 1 027,61 | 812,55 | 920,20 |
| 2022 | F-A26 | — | tak | 166 | 1 475,57 | 1 468,31 | 1 183,02 | 1 193,47 |
| 2023 | F-A26 | — | tak | 84 | 1 334,61 | 1 331,37 | 1 116,94 | 934,97 |
| 2024 | F-A26 | — | tak | 82 | 1 787,32 | 1 784,32 | 1 546,24 | 1 335,97 |
| 2025 | F-A26 | — | tak | 146 | 3 940,44 | 3 935,16 | 3 623,83 | 3 433,58 |
| 2026 | F-A26 | — | niepełny | 196 | 4 958,04 | 4 949,61 | 4 517,51 | 4 313,73 |

**Poza okresem optymalizacji: 14 lat.** Na plusie: spread: 13/14; spread + prowizja: 13/14; spread + prowizja + swap testera: 13/14; spread + prowizja + finansowanie historyczne: 13/14.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `B26`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | F-B26 | — | niepełny | 22 | 152,66 | 151,79 | 130,90 | 141,33 |
| 2014 | F-B26 | — | tak | 72 | 534,45 | 531,87 | 368,76 | 449,93 |
| 2015 | F-B26 | — | tak | 42 | 435,06 | 432,93 | 185,90 | 306,28 |
| 2016 | F-B26 | — | tak | 60 | 616,95 | 614,13 | 398,65 | 492,77 |
| 2017 | F-B26 | — | tak | 38 | 478,50 | 477,27 | 245,46 | 320,49 |
| 2018 | F-B26 | — | tak | 90 | 578,12 | 574,34 | 418,76 | 420,48 |
| 2019 | F-B26 | — | tak | 80 | 787,68 | 785,04 | 673,93 | 666,61 |
| 2020 | F-B26 | — | tak | 364 | 2 853,96 | 2 840,04 | 2 672,52 | 2 741,08 |
| 2021 | F-B26 | — | tak | 100 | 1 051,38 | 1 047,72 | 843,53 | 945,20 |
| 2022 | F-B26 | — | tak | 172 | 1 602,22 | 1 593,34 | 1 197,98 | 1 223,44 |
| 2023 | F-B26 | — | tak | 100 | 1 303,79 | 1 300,19 | 1 067,77 | 868,40 |
| 2024 | F-B26 | — | tak | 114 | 1 781,12 | 1 777,16 | 1 569,04 | 1 385,49 |
| 2025 | F-B26 | — | tak | 166 | 3 722,45 | 3 716,45 | 3 318,15 | 3 074,00 |
| 2026 | F-B26 | — | niepełny | 244 | 5 405,64 | 5 395,41 | 4 804,80 | 4 526,66 |

**Poza okresem optymalizacji: 14 lat.** Na plusie: spread: 14/14; spread + prowizja: 14/14; spread + prowizja + swap testera: 14/14; spread + prowizja + finansowanie historyczne: 14/14.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `C26`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | F-C26 | — | niepełny | 26 | 145,42 | 144,49 | 124,41 | 134,35 |
| 2014 | F-C26 | — | tak | 56 | 249,13 | 247,27 | 120,79 | 183,81 |
| 2015 | F-C26 | — | tak | 22 | 84,88 | 83,92 | −213,69 | −69,00 |
| 2016 | F-C26 | — | tak | 76 | −49,16 | −51,62 | −242,85 | −161,07 |
| 2017 | F-C26 | — | tak | 74 | 410,80 | 408,52 | 305,63 | 331,68 |
| 2018 | F-C26 | — | tak | 88 | 455,26 | 452,08 | 335,08 | 338,04 |
| 2019 | F-C26 | — | tak | 102 | 632,46 | 629,34 | 522,63 | 515,74 |
| 2020 | F-C26 | — | tak | 410 | 2 542,68 | 2 528,94 | 2 369,98 | 2 436,49 |
| 2021 | F-C26 | — | tak | 108 | 846,25 | 842,65 | 660,72 | 751,84 |
| 2022 | F-C26 | — | tak | 170 | 1 032,82 | 1 026,70 | 773,16 | 786,84 |
| 2023 | F-C26 | — | tak | 138 | 968,21 | 963,77 | 751,78 | 576,67 |
| 2024 | F-C26 | — | tak | 150 | 1 665,49 | 1 660,69 | 1 456,96 | 1 278,72 |
| 2025 | F-C26 | — | tak | 218 | 3 333,71 | 3 326,81 | 3 060,22 | 2 894,68 |
| 2026 | F-C26 | — | niepełny | 226 | 4 094,26 | 4 086,25 | 3 715,71 | 3 542,24 |

**Poza okresem optymalizacji: 14 lat.** Na plusie: spread: 13/14; spread + prowizja: 13/14; spread + prowizja + swap testera: 12/14; spread + prowizja + finansowanie historyczne: 12/14.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- F-BH: [saldo](png/F-BH/aifactory-28b834d713b24a62afa70ddacfe26eee.png), [histogram](png/F-BH/aifactory-28b834d713b24a62afa70ddacfe26eee-hst.png), [MFE/MAE](png/F-BH/aifactory-28b834d713b24a62afa70ddacfe26eee-mfemae.png), [czas trzymania](png/F-BH/aifactory-28b834d713b24a62afa70ddacfe26eee-holding.png)
- F-A26: [saldo](png/F-A26/aifactory-21be2f0bccbf4709870d46eee5f87adc.png), [histogram](png/F-A26/aifactory-21be2f0bccbf4709870d46eee5f87adc-hst.png), [MFE/MAE](png/F-A26/aifactory-21be2f0bccbf4709870d46eee5f87adc-mfemae.png), [czas trzymania](png/F-A26/aifactory-21be2f0bccbf4709870d46eee5f87adc-holding.png)
- F-B26: [saldo](png/F-B26/aifactory-0c2d8894da824930a9044873d869fc79.png), [histogram](png/F-B26/aifactory-0c2d8894da824930a9044873d869fc79-hst.png), [MFE/MAE](png/F-B26/aifactory-0c2d8894da824930a9044873d869fc79-mfemae.png), [czas trzymania](png/F-B26/aifactory-0c2d8894da824930a9044873d869fc79-holding.png)
- F-C26: [saldo](png/F-C26/aifactory-c579110ca31742d2ae9d6fd8433c288e.png), [histogram](png/F-C26/aifactory-c579110ca31742d2ae9d6fd8433c288e-hst.png), [MFE/MAE](png/F-C26/aifactory-c579110ca31742d2ae9d6fd8433c288e-mfemae.png), [czas trzymania](png/F-C26/aifactory-c579110ca31742d2ae9d6fd8433c288e-holding.png)

## Szczegóły kontroli

### F-BH: ZGODNE

- task `9ebd6c2c-e34a-4b97-8397-647e8fb24a54`, job `dd3380d36ae94258bf3719c9d39f356f`, run `28b834d713b24a62afa70ddacfe26eee`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 2 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −2 344,34 zamiast swapu testera −2 342,42
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### F-A26: ZGODNE

- task `89b6cc45-18de-4551-9035-ac09c7f87dcf`, job `3b549c83a5094d5f91b712a39023a010`, run `21be2f0bccbf4709870d46eee5f87adc`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 1468 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −3 108,03 zamiast swapu testera −2 806,44
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### F-B26: ZGODNE

- task `37c54f9f-7498-464d-80c7-e865309f40b3`, job `17cb5759319e4e71b4a1aae3cc5d70d6`, run `0c2d8894da824930a9044873d869fc79`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 1664 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −3 675,52 zamiast swapu testera −3 341,53
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### F-C26: ZGODNE

- task `2fc97885-2050-43e4-8860-82553843e7b5`, job `bb49088e745e439db7e155717d5b1a19`, run `c579110ca31742d2ae9d6fd8433c288e`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 1864 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −2 808,78 zamiast swapu testera −2 609,28
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
