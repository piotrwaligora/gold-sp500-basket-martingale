# Zestawienie zamówienia `glfx-s2-full-a`

Wygenerowano 2026-12-05 05:45. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `449346e`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 1/1 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S2F-A | backtest | 2013-10-16 – 2026-10-09 | `d62c7de1` / `242c4b87` | ZGODNE | 1288 | 8 840,40 | 8 793,48 | 6 337,56 | 6 071,35 | 2 302,30 (18.50%) | −46,92 (profil tickmill_eu_raw) | −2 455,92 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `AL1C5`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | S2F-A | — | niepełny | 26 | 181,45 | 180,40 | 157,91 | 169,05 |
| 2014 | S2F-A | — | tak | 58 | 370,95 | 368,79 | 231,91 | 300,15 |
| 2015 | S2F-A | — | tak | 50 | −120,53 | −122,45 | −239,48 | −182,46 |
| 2016 | S2F-A | — | tak | 60 | −210,34 | −212,32 | −390,55 | −313,86 |
| 2017 | S2F-A | — | tak | 28 | 394,35 | 393,45 | 288,14 | 314,88 |
| 2018 | S2F-A | — | tak | 50 | −191,02 | −192,94 | −377,56 | −370,10 |
| 2019 | S2F-A | — | tak | 54 | 726,32 | 724,52 | 607,75 | 600,96 |
| 2020 | S2F-A | — | tak | 240 | 1 161,50 | 1 152,80 | 976,61 | 1 053,12 |
| 2021 | S2F-A | — | tak | 84 | 1 000,75 | 997,57 | 809,15 | 903,38 |
| 2022 | S2F-A | — | tak | 130 | −952,08 | −957,00 | −1 135,46 | −1 116,78 |
| 2023 | S2F-A | — | tak | 80 | 608,47 | 605,65 | 407,99 | 243,76 |
| 2024 | S2F-A | — | tak | 86 | 1 809,54 | 1 806,42 | 1 608,70 | 1 433,81 |
| 2025 | S2F-A | — | tak | 146 | 2 585,93 | 2 580,89 | 2 270,91 | 2 076,43 |
| 2026 | S2F-A | — | niepełny | 196 | 1 475,11 | 1 467,70 | 1 121,54 | 959,01 |

**Poza okresem optymalizacji: 14 lat.** Na plusie: spread: 10/14; spread + prowizja: 10/14; spread + prowizja + swap testera: 10/14; spread + prowizja + finansowanie historyczne: 10/14.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- S2F-A: [saldo](png/S2F-A/aifactory-47c80d29a09246f59381901e42deada7.png), [histogram](png/S2F-A/aifactory-47c80d29a09246f59381901e42deada7-hst.png), [MFE/MAE](png/S2F-A/aifactory-47c80d29a09246f59381901e42deada7-mfemae.png), [czas trzymania](png/S2F-A/aifactory-47c80d29a09246f59381901e42deada7-holding.png)

## Szczegóły kontroli

### S2F-A: ZGODNE

- task `d62c7de1-9754-4358-b57f-94d490970f39`, job `242c4b876536459f85628a37afc9f161`, run `47c80d29a09246f59381901e42deada7`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 1288 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −2 722,13 zamiast swapu testera −2 455,92
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
