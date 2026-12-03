# Zestawienie zamówienia `glfx-c3`

Wygenerowano 2026-12-03 14:50. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `6a19083`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 4/4 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| C3-BH | backtest | 2023-01-01 – 2025-12-31 | `b5845e1c` / `deab2e73` | ZGODNE | 2 | 3 892,57 | 3 892,51 | 2 883,26 | 2 883,96 | 623,76 (5.40%) | −0,06 (profil tickmill_eu_raw) | −1 009,25 |
| C3-A | backtest | 2023-01-01 – 2025-12-31 | `f454e1e7` / `f7c97883` | ZGODNE | 320 | 6 955,83 | 6 943,65 | 5 471,07 | 5 494,94 | 2 842,52 (22.28%) | −12,18 (profil tickmill_eu_raw) | −1 472,58 |
| C3-B | backtest | 2023-01-01 – 2025-12-31 | `a02078df` / `303bc7e3` | ZGODNE | 376 | 7 016,61 | 7 002,75 | 5 485,32 | 5 513,40 | 2 678,97 (20.74%) | −13,86 (profil tickmill_eu_raw) | −1 517,43 |
| C3-C | backtest | 2023-01-01 – 2025-12-31 | `a0795d14` / `ecde0984` | ZGODNE | 488 | 5 716,33 | 5 700,73 | 4 501,16 | 4 516,18 | 1 690,92 (13.45%) | −15,60 (profil tickmill_eu_raw) | −1 199,57 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `bh`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2023 | C3-BH | — | tak | 0 | 0,00 | −0,03 | −0,03 | −0,03 |
| 2024 | C3-BH | — | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2025 | C3-BH | — | tak | 2 | 3 892,57 | 3 892,54 | 2 883,29 | 2 883,99 |

**Poza okresem optymalizacji: 3 lat.** Na plusie: spread: 1/3; spread + prowizja: 1/3; spread + prowizja + swap testera: 1/3; spread + prowizja + finansowanie historyczne: 1/3.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `A`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2023 | C3-A | — | tak | 80 | 1 199,29 | 1 196,08 | 746,29 | 731,93 |
| 2024 | C3-A | — | tak | 94 | 1 973,95 | 1 970,47 | 1 580,76 | 1 559,48 |
| 2025 | C3-A | — | tak | 146 | 3 782,59 | 3 777,10 | 3 144,02 | 3 203,53 |

**Poza okresem optymalizacji: 3 lat.** Na plusie: spread: 3/3; spread + prowizja: 3/3; spread + prowizja + swap testera: 3/3; spread + prowizja + finansowanie historyczne: 3/3.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `B`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2023 | C3-B | — | tak | 104 | 1 459,62 | 1 455,51 | 1 061,65 | 1 046,39 |
| 2024 | C3-B | — | tak | 106 | 1 841,30 | 1 837,58 | 1 425,01 | 1 401,22 |
| 2025 | C3-B | — | tak | 166 | 3 715,69 | 3 709,66 | 2 998,66 | 3 065,79 |

**Poza okresem optymalizacji: 3 lat.** Na plusie: spread: 3/3; spread + prowizja: 3/3; spread + prowizja + swap testera: 3/3; spread + prowizja + finansowanie historyczne: 3/3.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `C`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2023 | C3-C | — | tak | 138 | 1 249,47 | 1 244,94 | 918,59 | 905,80 |
| 2024 | C3-C | — | tak | 138 | 1 700,52 | 1 696,08 | 1 331,60 | 1 313,20 |
| 2025 | C3-C | — | tak | 212 | 2 766,34 | 2 759,71 | 2 250,97 | 2 297,18 |

**Poza okresem optymalizacji: 3 lat.** Na plusie: spread: 3/3; spread + prowizja: 3/3; spread + prowizja + swap testera: 3/3; spread + prowizja + finansowanie historyczne: 3/3.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- C3-BH: [saldo](png/C3-BH/aifactory-e5719a6b67c94c769828ec12036f77dd.png), [histogram](png/C3-BH/aifactory-e5719a6b67c94c769828ec12036f77dd-hst.png), [MFE/MAE](png/C3-BH/aifactory-e5719a6b67c94c769828ec12036f77dd-mfemae.png), [czas trzymania](png/C3-BH/aifactory-e5719a6b67c94c769828ec12036f77dd-holding.png)
- C3-A: [saldo](png/C3-A/aifactory-e1333f4b211342f5b616043eb81f84d3.png), [histogram](png/C3-A/aifactory-e1333f4b211342f5b616043eb81f84d3-hst.png), [MFE/MAE](png/C3-A/aifactory-e1333f4b211342f5b616043eb81f84d3-mfemae.png), [czas trzymania](png/C3-A/aifactory-e1333f4b211342f5b616043eb81f84d3-holding.png)
- C3-B: [saldo](png/C3-B/aifactory-4f9dc8ea2a0147988fcbbc33b7942526.png), [histogram](png/C3-B/aifactory-4f9dc8ea2a0147988fcbbc33b7942526-hst.png), [MFE/MAE](png/C3-B/aifactory-4f9dc8ea2a0147988fcbbc33b7942526-mfemae.png), [czas trzymania](png/C3-B/aifactory-4f9dc8ea2a0147988fcbbc33b7942526-holding.png)
- C3-C: [saldo](png/C3-C/aifactory-38ae469a427e4f6d82ec385b0cc5ee90.png), [histogram](png/C3-C/aifactory-38ae469a427e4f6d82ec385b0cc5ee90-hst.png), [MFE/MAE](png/C3-C/aifactory-38ae469a427e4f6d82ec385b0cc5ee90-mfemae.png), [czas trzymania](png/C3-C/aifactory-38ae469a427e4f6d82ec385b0cc5ee90-holding.png)

## Szczegóły kontroli

### C3-BH: ZGODNE

- task `b5845e1c-c05b-44b5-9371-b62a721d6e4a`, job `deab2e73a6cb47ef9afdfd4cffffdad7`, run `e5719a6b67c94c769828ec12036f77dd`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 2 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −1 008,55 zamiast swapu testera −1 009,25
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### C3-A: ZGODNE

- task `f454e1e7-b945-4fcb-89bd-3a1e6594b23c`, job `f7c97883bd5e431fa83a93e7bff21ae7`, run `e1333f4b211342f5b616043eb81f84d3`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 320 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −1 448,71 zamiast swapu testera −1 472,58
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### C3-B: ZGODNE

- task `a02078df-61fb-47ca-99d0-6e444e56bdfd`, job `303bc7e32e264e75838a26fddf45295b`, run `4f9dc8ea2a0147988fcbbc33b7942526`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 376 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −1 489,35 zamiast swapu testera −1 517,43
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### C3-C: ZGODNE

- task `a0795d14-856d-44c4-9c85-547fe0da1b65`, job `ecde098404544904a682c67bd90fde67`, run `38ae469a427e4f6d82ec385b0cc5ee90`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 488 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −1 184,55 zamiast swapu testera −1 199,57
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
