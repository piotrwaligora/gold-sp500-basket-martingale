# Zestawienie zamówienia `glfx-full1cg`

Wygenerowano 2026-12-04 13:06. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `ab8fc09`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 1/1 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F-G26 | backtest | 2013-10-16 – 2026-10-09 | `613c72a8` / `9a75972c` | ZGODNE | 758 | 12 546,71 | 12 523,97 | 9 958,60 | 9 608,95 | 2 921,23 (14.80%) | −22,74 (profil tickmill_eu_raw) | −2 565,37 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `G26`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | F-G26 | — | niepełny | 8 | 114,14 | 113,84 | 110,59 | 112,21 |
| 2014 | F-G26 | — | tak | 24 | 213,86 | 213,17 | 83,98 | 148,09 |
| 2015 | F-G26 | — | tak | 16 | 197,33 | 196,82 | 59,76 | 126,47 |
| 2016 | F-G26 | — | tak | 38 | 345,54 | 344,40 | 248,00 | 290,04 |
| 2017 | F-G26 | — | tak | 22 | 274,79 | 274,16 | 102,35 | 155,93 |
| 2018 | F-G26 | — | tak | 32 | 259,39 | 258,40 | 159,28 | 163,60 |
| 2019 | F-G26 | — | tak | 46 | 564,47 | 563,12 | 439,82 | 431,49 |
| 2020 | F-G26 | — | tak | 142 | 1 594,60 | 1 590,34 | 1 427,66 | 1 497,03 |
| 2021 | F-G26 | — | tak | 58 | 706,21 | 704,47 | 568,94 | 636,66 |
| 2022 | F-G26 | — | tak | 10 | 156,09 | 155,67 | 89,60 | 122,41 |
| 2023 | F-G26 | — | tak | 62 | 1 178,06 | 1 176,32 | 599,37 | 381,98 |
| 2024 | F-G26 | — | tak | 78 | 1 462,88 | 1 460,54 | 1 272,48 | 1 106,10 |
| 2025 | F-G26 | — | tak | 122 | 3 086,64 | 3 082,98 | 2 802,13 | 2 627,83 |
| 2026 | F-G26 | — | niepełny | 100 | 2 392,71 | 2 389,74 | 1 994,64 | 1 809,11 |

**Poza okresem optymalizacji: 14 lat.** Na plusie: spread: 14/14; spread + prowizja: 14/14; spread + prowizja + swap testera: 14/14; spread + prowizja + finansowanie historyczne: 14/14.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- F-G26: [saldo](png/F-G26/aifactory-cea3983752bd4a5580276850c6d54f1c.png), [histogram](png/F-G26/aifactory-cea3983752bd4a5580276850c6d54f1c-hst.png), [MFE/MAE](png/F-G26/aifactory-cea3983752bd4a5580276850c6d54f1c-mfemae.png), [czas trzymania](png/F-G26/aifactory-cea3983752bd4a5580276850c6d54f1c-holding.png)

## Szczegóły kontroli

### F-G26: ZGODNE

- task `613c72a8-704d-4d04-813b-9ef9464eef8a`, job `9a75972c9e094d0c90ffb956a2b15fe9`, run `cea3983752bd4a5580276850c6d54f1c`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 758 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −2 915,02 zamiast swapu testera −2 565,37
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
