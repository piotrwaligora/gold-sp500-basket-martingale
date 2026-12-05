# Zestawienie zamówienia `glfx-s2-full-e`

Wygenerowano 2026-12-05 13:29. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `449346e`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 1/1 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S2F-E | backtest | 2013-10-16 – 2026-10-09 | `93b39c13` / `cff2a7bc` | ZGODNE | 830 | 13 588,59 | 13 562,85 | 11 072,89 | 10 811,90 | 3 567,25 (17.24%) | −25,74 (profil tickmill_eu_raw) | −2 489,96 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `EL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | S2F-E | — | niepełny | 8 | 114,14 | 113,84 | 110,59 | 112,21 |
| 2014 | S2F-E | — | tak | 24 | 213,86 | 213,17 | 83,98 | 148,09 |
| 2015 | S2F-E | — | tak | 18 | 221,61 | 220,98 | 75,13 | 146,09 |
| 2016 | S2F-E | — | tak | 40 | 428,17 | 426,91 | 326,73 | 370,32 |
| 2017 | S2F-E | — | tak | 18 | 307,97 | 307,46 | 135,42 | 188,93 |
| 2018 | S2F-E | — | tak | 32 | 258,71 | 257,72 | 158,05 | 162,45 |
| 2019 | S2F-E | — | tak | 46 | 564,58 | 563,23 | 439,93 | 431,60 |
| 2020 | S2F-E | — | tak | 158 | 1 821,56 | 1 816,58 | 1 651,25 | 1 720,98 |
| 2021 | S2F-E | — | tak | 58 | 742,06 | 740,32 | 574,77 | 657,37 |
| 2022 | S2F-E | — | tak | 50 | 722,23 | 720,46 | 353,35 | 367,99 |
| 2023 | S2F-E | — | tak | 68 | 946,60 | 944,59 | 765,81 | 617,62 |
| 2024 | S2F-E | — | tak | 76 | 1 426,47 | 1 424,19 | 1 246,74 | 1 090,01 |
| 2025 | S2F-E | — | tak | 126 | 3 180,90 | 3 177,06 | 2 898,63 | 2 725,93 |
| 2026 | S2F-E | — | niepełny | 108 | 2 639,73 | 2 636,34 | 2 252,51 | 2 072,31 |

**Poza okresem optymalizacji: 14 lat.** Na plusie: spread: 14/14; spread + prowizja: 14/14; spread + prowizja + swap testera: 14/14; spread + prowizja + finansowanie historyczne: 14/14.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- S2F-E: [saldo](png/S2F-E/aifactory-f6c24aeae11d4ac59d8a8ca669f87eb3.png), [histogram](png/S2F-E/aifactory-f6c24aeae11d4ac59d8a8ca669f87eb3-hst.png), [MFE/MAE](png/S2F-E/aifactory-f6c24aeae11d4ac59d8a8ca669f87eb3-mfemae.png), [czas trzymania](png/S2F-E/aifactory-f6c24aeae11d4ac59d8a8ca669f87eb3-holding.png)

## Szczegóły kontroli

### S2F-E: ZGODNE

- task `93b39c13-a886-4f90-bb72-b76b23e87d99`, job `cff2a7bc6dc54c2ba19b972f574c0f47`, run `f6c24aeae11d4ac59d8a8ca669f87eb3`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 830 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −2 750,95 zamiast swapu testera −2 489,96
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
