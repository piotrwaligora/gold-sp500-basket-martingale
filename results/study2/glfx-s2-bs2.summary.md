# Zestawienie zamówienia `glfx-s2-bs2`

Wygenerowano 2026-12-05 20:15. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `449346e`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 7/7 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S2S2-A | backtest | 2016-01-01 – 2018-12-31 | `aaa65da7` / `89e7be65` | ZGODNE | 144 | 618,95 | 613,79 | 288,36 | 279,48 | 742,39 (6.90%) | −5,16 (profil tickmill_eu_raw) | −325,43 |
| S2S2-B | backtest | 2016-01-01 – 2018-12-31 | `c0efc7f8` / `61bf2d25` | ZGODNE | 120 | 364,67 | 360,65 | −56,83 | −83,23 | 1 097,06 (10.21%) | −4,02 (profil tickmill_eu_raw) | −417,48 |
| S2S2-C | backtest | 2016-01-01 – 2018-12-31 | `e50294c7` / `9bc1b566` | ZGODNE | 236 | 1 071,34 | 1 063,48 | 789,72 | 791,12 | 464,66 (4.46%) | −7,86 (profil tickmill_eu_raw) | −273,76 |
| S2S2-D | backtest | 2016-01-01 – 2018-12-31 | `1f120abc` / `cdeb8136` | ZGODNE | 78 | 861,01 | 858,67 | 600,86 | 603,62 | 315,27 (3.04%) | −2,34 (profil tickmill_eu_raw) | −257,81 |
| S2S2-E | backtest | 2016-01-01 – 2018-12-31 | `7ebd6e2a` / `d92827da` | ZGODNE | 96 | 896,48 | 893,60 | 637,36 | 639,74 | 296,92 (2.87%) | −2,88 (profil tickmill_eu_raw) | −256,24 |
| S2S2-F | backtest | 2016-01-01 – 2018-12-31 | `454e8537` / `9c59f83d` | ZGODNE | 62 | 647,24 | 645,38 | 397,70 | 395,72 | 391,54 (3.69%) | −1,86 (profil tickmill_eu_raw) | −247,68 |
| S2S2-G | backtest | 2016-01-01 – 2018-12-31 | `573d5b50` / `490ab2eb` | ZGODNE | 96 | 896,48 | 893,60 | 637,36 | 639,74 | 296,92 (2.87%) | −2,88 (profil tickmill_eu_raw) | −256,24 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `AL1C5`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2016 | S2S2-A | — | tak | 62 | 402,04 | 399,79 | 302,42 | 326,10 |
| 2017 | S2S2-A | — | tak | 32 | 404,67 | 403,65 | 319,12 | 321,72 |
| 2018 | S2S2-A | — | tak | 50 | −187,76 | −189,65 | −333,18 | −368,34 |

**Poza okresem optymalizacji: 3 lat.** Na plusie: spread: 2/3; spread + prowizja: 2/3; spread + prowizja + swap testera: 2/3; spread + prowizja + finansowanie historyczne: 2/3.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `BL1C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2016 | S2S2-B | — | tak | 58 | 506,05 | 504,04 | 443,16 | 458,24 |
| 2017 | S2S2-B | — | tak | 46 | 316,78 | 315,28 | 169,09 | 184,99 |
| 2018 | S2S2-B | — | tak | 16 | −458,16 | −458,67 | −669,08 | −726,46 |

**Poza okresem optymalizacji: 3 lat.** Na plusie: spread: 2/3; spread + prowizja: 2/3; spread + prowizja + swap testera: 2/3; spread + prowizja + finansowanie historyczne: 2/3.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `CL2C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2016 | S2S2-C | — | tak | 86 | 214,26 | 211,47 | 112,63 | 136,67 |
| 2017 | S2S2-C | — | tak | 64 | 412,22 | 410,24 | 330,74 | 333,31 |
| 2018 | S2S2-C | — | tak | 86 | 444,86 | 441,77 | 346,35 | 321,14 |

**Poza okresem optymalizacji: 3 lat.** Na plusie: spread: 3/3; spread + prowizja: 3/3; spread + prowizja + swap testera: 3/3; spread + prowizja + finansowanie historyczne: 3/3.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `DL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2016 | S2S2-D | — | tak | 28 | 392,97 | 392,07 | 351,64 | 361,73 |
| 2017 | S2S2-D | — | tak | 20 | 295,58 | 295,01 | 161,71 | 176,55 |
| 2018 | S2S2-D | — | tak | 30 | 172,46 | 171,59 | 87,51 | 65,34 |

**Poza okresem optymalizacji: 3 lat.** Na plusie: spread: 3/3; spread + prowizja: 3/3; spread + prowizja + swap testera: 3/3; spread + prowizja + finansowanie historyczne: 3/3.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `EL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2016 | S2S2-E | — | tak | 36 | 376,17 | 375,03 | 338,57 | 347,69 |
| 2017 | S2S2-E | — | tak | 24 | 329,13 | 328,44 | 192,41 | 207,77 |
| 2018 | S2S2-E | — | tak | 36 | 191,18 | 190,13 | 106,38 | 84,28 |

**Poza okresem optymalizacji: 3 lat.** Na plusie: spread: 3/3; spread + prowizja: 3/3; spread + prowizja + swap testera: 3/3; spread + prowizja + finansowanie historyczne: 3/3.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `FL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2016 | S2S2-F | — | tak | 26 | 240,82 | 240,01 | 160,03 | 179,53 |
| 2017 | S2S2-F | — | tak | 16 | 335,04 | 334,56 | 258,71 | 261,51 |
| 2018 | S2S2-F | — | tak | 20 | 71,38 | 70,81 | −21,04 | −45,32 |

**Poza okresem optymalizacji: 3 lat.** Na plusie: spread: 3/3; spread + prowizja: 3/3; spread + prowizja + swap testera: 2/3; spread + prowizja + finansowanie historyczne: 2/3.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `GL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2016 | S2S2-G | — | tak | 36 | 376,17 | 375,03 | 338,57 | 347,69 |
| 2017 | S2S2-G | — | tak | 24 | 329,13 | 328,44 | 192,41 | 207,77 |
| 2018 | S2S2-G | — | tak | 36 | 191,18 | 190,13 | 106,38 | 84,28 |

**Poza okresem optymalizacji: 3 lat.** Na plusie: spread: 3/3; spread + prowizja: 3/3; spread + prowizja + swap testera: 3/3; spread + prowizja + finansowanie historyczne: 3/3.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- S2S2-A: [saldo](png/S2S2-A/aifactory-7fa98d523c71416f9dcd9e50c98bf614.png), [histogram](png/S2S2-A/aifactory-7fa98d523c71416f9dcd9e50c98bf614-hst.png), [MFE/MAE](png/S2S2-A/aifactory-7fa98d523c71416f9dcd9e50c98bf614-mfemae.png), [czas trzymania](png/S2S2-A/aifactory-7fa98d523c71416f9dcd9e50c98bf614-holding.png)
- S2S2-B: [saldo](png/S2S2-B/aifactory-fd2b3406d013446d81532e7bea3f20fd.png), [histogram](png/S2S2-B/aifactory-fd2b3406d013446d81532e7bea3f20fd-hst.png), [MFE/MAE](png/S2S2-B/aifactory-fd2b3406d013446d81532e7bea3f20fd-mfemae.png), [czas trzymania](png/S2S2-B/aifactory-fd2b3406d013446d81532e7bea3f20fd-holding.png)
- S2S2-C: [saldo](png/S2S2-C/aifactory-77a141e8e201491ea5903470784d8c5c.png), [histogram](png/S2S2-C/aifactory-77a141e8e201491ea5903470784d8c5c-hst.png), [MFE/MAE](png/S2S2-C/aifactory-77a141e8e201491ea5903470784d8c5c-mfemae.png), [czas trzymania](png/S2S2-C/aifactory-77a141e8e201491ea5903470784d8c5c-holding.png)
- S2S2-D: [saldo](png/S2S2-D/aifactory-570a9768f2f84674acfd49a047a1b8be.png), [histogram](png/S2S2-D/aifactory-570a9768f2f84674acfd49a047a1b8be-hst.png), [MFE/MAE](png/S2S2-D/aifactory-570a9768f2f84674acfd49a047a1b8be-mfemae.png), [czas trzymania](png/S2S2-D/aifactory-570a9768f2f84674acfd49a047a1b8be-holding.png)
- S2S2-E: [saldo](png/S2S2-E/aifactory-378cf05df23d4d0c83f310f6c64f9dc3.png), [histogram](png/S2S2-E/aifactory-378cf05df23d4d0c83f310f6c64f9dc3-hst.png), [MFE/MAE](png/S2S2-E/aifactory-378cf05df23d4d0c83f310f6c64f9dc3-mfemae.png), [czas trzymania](png/S2S2-E/aifactory-378cf05df23d4d0c83f310f6c64f9dc3-holding.png)
- S2S2-F: [saldo](png/S2S2-F/aifactory-8c0e9b482b734300babbe9324b03acb6.png), [histogram](png/S2S2-F/aifactory-8c0e9b482b734300babbe9324b03acb6-hst.png), [MFE/MAE](png/S2S2-F/aifactory-8c0e9b482b734300babbe9324b03acb6-mfemae.png), [czas trzymania](png/S2S2-F/aifactory-8c0e9b482b734300babbe9324b03acb6-holding.png)
- S2S2-G: [saldo](png/S2S2-G/aifactory-7efc9dc772f64574b09e997d89264bc8.png), [histogram](png/S2S2-G/aifactory-7efc9dc772f64574b09e997d89264bc8-hst.png), [MFE/MAE](png/S2S2-G/aifactory-7efc9dc772f64574b09e997d89264bc8-mfemae.png), [czas trzymania](png/S2S2-G/aifactory-7efc9dc772f64574b09e997d89264bc8-holding.png)

## Szczegóły kontroli

### S2S2-A: ZGODNE

- task `aaa65da7-04d8-4218-9f9f-2f2308adee4e`, job `89e7be659d7e462a805f1d84969effe2`, run `7fa98d523c71416f9dcd9e50c98bf614`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 144 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −334,31 zamiast swapu testera −325,43
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2S2-B: ZGODNE

- task `c0efc7f8-1106-4ab5-8004-6db922e858b5`, job `61bf2d25520e4b95ae0b3d57556955b3`, run `fd2b3406d013446d81532e7bea3f20fd`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 120 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −443,88 zamiast swapu testera −417,48
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2S2-C: ZGODNE

- task `e50294c7-2c4d-4ff4-b389-a7ca894dc2b7`, job `9bc1b56628774014ba65b2084d20eb33`, run `77a141e8e201491ea5903470784d8c5c`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 236 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −272,36 zamiast swapu testera −273,76
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2S2-D: ZGODNE

- task `1f120abc-3dce-48d9-acc0-8e109ccbdc95`, job `cdeb8136a3d04605bb85da3c6b105a17`, run `570a9768f2f84674acfd49a047a1b8be`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 78 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −255,05 zamiast swapu testera −257,81
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2S2-E: ZGODNE

- task `7ebd6e2a-8c19-4182-a9cd-786bfc6de1d1`, job `d92827daf1e04d9abc5f966dc44ca214`, run `378cf05df23d4d0c83f310f6c64f9dc3`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 96 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −253,86 zamiast swapu testera −256,24
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2S2-F: ZGODNE

- task `454e8537-a7e2-44fb-9140-086f3fe5cd15`, job `9c59f83dfc954e5d83284ac3b4bad88d`, run `8c0e9b482b734300babbe9324b03acb6`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 62 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −249,66 zamiast swapu testera −247,68
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2S2-G: ZGODNE

- task `573d5b50-d39e-4040-b6f2-7a97ed420bb8`, job `490ab2eb1a05411eb7b035a484d6d76f`, run `7efc9dc772f64574b09e997d89264bc8`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 96 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −253,86 zamiast swapu testera −256,24
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
