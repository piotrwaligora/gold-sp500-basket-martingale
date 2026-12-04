# Zestawienie zamówienia `glfx-full1cg25`

Wygenerowano 2026-12-04 13:06. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `ab8fc09`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 1/1 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F-G25 | backtest | 2013-10-16 – 2025-12-31 | `2cb59fc4` / `86f60446` | ZGODNE | 652 | 10 050,59 | 10 031,03 | 7 866,52 | 7 698,78 | 2 556,99 (19.36%) | −19,56 (profil tickmill_eu_raw) | −2 164,51 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `G25`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | F-G25 | — | niepełny | 8 | 114,08 | 113,78 | 110,63 | 112,14 |
| 2014 | F-G25 | — | tak | 24 | 212,55 | 211,86 | 87,81 | 147,40 |
| 2015 | F-G25 | — | tak | 8 | 89,57 | 89,24 | 76,53 | 82,56 |
| 2016 | F-G25 | — | tak | 24 | 469,00 | 468,34 | 165,48 | 300,85 |
| 2017 | F-G25 | — | tak | 22 | 276,14 | 275,51 | 108,58 | 157,11 |
| 2018 | F-G25 | — | tak | 32 | 250,78 | 249,79 | 160,22 | 161,63 |
| 2019 | F-G25 | — | tak | 46 | 561,99 | 560,64 | 441,00 | 428,93 |
| 2020 | F-G25 | — | tak | 142 | 1 590,50 | 1 586,24 | 1 427,68 | 1 492,41 |
| 2021 | F-G25 | — | tak | 48 | 628,31 | 626,87 | 487,53 | 555,02 |
| 2022 | F-G25 | — | tak | 26 | 567,15 | 566,34 | 145,80 | 108,71 |
| 2023 | F-G25 | — | tak | 68 | 941,93 | 939,92 | 766,10 | 612,28 |
| 2024 | F-G25 | — | tak | 78 | 1 435,18 | 1 432,84 | 1 261,16 | 1 099,50 |
| 2025 | F-G25 | — | tak | 126 | 2 913,41 | 2 909,66 | 2 628,00 | 2 440,24 |

**Poza okresem optymalizacji: 13 lat.** Na plusie: spread: 13/13; spread + prowizja: 13/13; spread + prowizja + swap testera: 13/13; spread + prowizja + finansowanie historyczne: 13/13.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- F-G25: [saldo](png/F-G25/aifactory-21380f70e8f248babd7faf86d998a650.png), [histogram](png/F-G25/aifactory-21380f70e8f248babd7faf86d998a650-hst.png), [MFE/MAE](png/F-G25/aifactory-21380f70e8f248babd7faf86d998a650-mfemae.png), [czas trzymania](png/F-G25/aifactory-21380f70e8f248babd7faf86d998a650-holding.png)

## Szczegóły kontroli

### F-G25: ZGODNE

- task `2cb59fc4-3673-4f2d-a961-a617ab44bce7`, job `86f60446f1a9474485cd748276c0e83f`, run `21380f70e8f248babd7faf86d998a650`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 652 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −2 332,25 zamiast swapu testera −2 164,51
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
