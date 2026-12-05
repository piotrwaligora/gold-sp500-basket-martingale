# Zestawienie zamówienia `glfx-s2-full-b`

Wygenerowano 2026-12-05 05:45. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `449346e`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 1/1 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S2F-B | backtest | 2013-10-16 – 2026-10-09 | `a5245ad8` / `0501f6d7` | ZGODNE | 972 | 13 544,88 | 13 510,80 | 10 174,26 | 9 751,07 | 3 752,09 (19.07%) | −34,08 (profil tickmill_eu_raw) | −3 336,54 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `BL1C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | S2F-B | — | niepełny | 22 | 152,66 | 151,79 | 130,90 | 141,33 |
| 2014 | S2F-B | — | tak | 72 | 534,45 | 531,87 | 368,76 | 449,93 |
| 2015 | S2F-B | — | tak | 22 | 174,61 | 173,71 | 94,93 | 133,38 |
| 2016 | S2F-B | — | tak | 46 | 162,34 | 160,78 | −74,40 | 32,38 |
| 2017 | S2F-B | — | tak | 46 | 344,58 | 343,08 | 151,78 | 211,19 |
| 2018 | S2F-B | — | tak | 12 | 132,40 | 131,98 | 125,13 | 126,07 |
| 2019 | S2F-B | — | tak | 38 | 765,82 | 764,56 | 291,01 | 276,48 |
| 2020 | S2F-B | — | tak | 134 | 1 161,69 | 1 157,07 | 926,36 | 1 027,96 |
| 2021 | S2F-B | — | tak | 92 | 975,51 | 972,21 | 762,86 | 867,53 |
| 2022 | S2F-B | — | tak | 36 | 332,62 | 331,24 | 287,46 | 309,13 |
| 2023 | S2F-B | — | tak | 54 | 572,78 | 570,92 | −4,77 | −274,45 |
| 2024 | S2F-B | — | tak | 114 | 1 780,54 | 1 776,64 | 1 557,03 | 1 363,49 |
| 2025 | S2F-B | — | tak | 134 | 3 198,37 | 3 193,93 | 2 827,85 | 2 602,08 |
| 2026 | S2F-B | — | niepełny | 150 | 3 256,51 | 3 251,02 | 2 729,36 | 2 484,57 |

**Poza okresem optymalizacji: 14 lat.** Na plusie: spread: 14/14; spread + prowizja: 14/14; spread + prowizja + swap testera: 12/14; spread + prowizja + finansowanie historyczne: 13/14.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- S2F-B: [saldo](png/S2F-B/aifactory-c6b3137759104a2a80b9aec9e32556c7.png), [histogram](png/S2F-B/aifactory-c6b3137759104a2a80b9aec9e32556c7-hst.png), [MFE/MAE](png/S2F-B/aifactory-c6b3137759104a2a80b9aec9e32556c7-mfemae.png), [czas trzymania](png/S2F-B/aifactory-c6b3137759104a2a80b9aec9e32556c7-holding.png)

## Szczegóły kontroli

### S2F-B: ZGODNE

- task `a5245ad8-fc95-4dfa-be8f-4e9cf6fde88e`, job `0501f6d730dc46b78979ba1f36b5b872`, run `c6b3137759104a2a80b9aec9e32556c7`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 972 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −3 759,73 zamiast swapu testera −3 336,54
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
