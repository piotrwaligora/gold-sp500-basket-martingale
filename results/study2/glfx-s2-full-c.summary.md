# Zestawienie zamówienia `glfx-s2-full-c`

Wygenerowano 2026-12-05 08:35. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `449346e`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 1/1 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S2F-C | backtest | 2013-10-16 – 2026-10-09 | `2e71695d` / `7456d84a` | ZGODNE | 1782 | 15 205,70 | 15 146,48 | 12 391,32 | 12 123,76 | 4 983,70 (23.22%) | −59,22 (profil tickmill_eu_raw) | −2 755,16 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `CL2C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | S2F-C | — | niepełny | 26 | 145,42 | 144,49 | 124,41 | 134,35 |
| 2014 | S2F-C | — | tak | 56 | 249,13 | 247,27 | 120,79 | 183,81 |
| 2015 | S2F-C | — | tak | 14 | 77,08 | 76,54 | 65,31 | 70,82 |
| 2016 | S2F-C | — | tak | 60 | −492,89 | −494,81 | −973,07 | −753,13 |
| 2017 | S2F-C | — | tak | 62 | 406,82 | 404,90 | 301,62 | 327,74 |
| 2018 | S2F-C | — | tak | 88 | 455,26 | 452,08 | 335,08 | 338,04 |
| 2019 | S2F-C | — | tak | 102 | 632,46 | 629,34 | 522,63 | 515,74 |
| 2020 | S2F-C | — | tak | 410 | 2 542,68 | 2 528,94 | 2 369,98 | 2 436,49 |
| 2021 | S2F-C | — | tak | 108 | 846,25 | 842,65 | 660,72 | 751,84 |
| 2022 | S2F-C | — | tak | 146 | 898,81 | 893,59 | 631,07 | 640,55 |
| 2023 | S2F-C | — | tak | 138 | 969,11 | 964,67 | 752,68 | 577,57 |
| 2024 | S2F-C | — | tak | 150 | 1 665,49 | 1 660,69 | 1 456,96 | 1 278,72 |
| 2025 | S2F-C | — | tak | 218 | 3 333,71 | 3 326,81 | 3 060,22 | 2 894,68 |
| 2026 | S2F-C | — | niepełny | 204 | 3 476,37 | 3 469,32 | 2 962,92 | 2 726,54 |

**Poza okresem optymalizacji: 14 lat.** Na plusie: spread: 13/14; spread + prowizja: 13/14; spread + prowizja + swap testera: 13/14; spread + prowizja + finansowanie historyczne: 13/14.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- S2F-C: [saldo](png/S2F-C/aifactory-c55568a1f1264f8593c28d42eb5cc244.png), [histogram](png/S2F-C/aifactory-c55568a1f1264f8593c28d42eb5cc244-hst.png), [MFE/MAE](png/S2F-C/aifactory-c55568a1f1264f8593c28d42eb5cc244-mfemae.png), [czas trzymania](png/S2F-C/aifactory-c55568a1f1264f8593c28d42eb5cc244-holding.png)

## Szczegóły kontroli

### S2F-C: ZGODNE

- task `2e71695d-fc1c-4beb-8e0a-a6e68d828758`, job `7456d84a21e946519610229071877ada`, run `c55568a1f1264f8593c28d42eb5cc244`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 1782 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −3 022,72 zamiast swapu testera −2 755,16
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
