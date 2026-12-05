# Zestawienie zamówienia `glfx-s2-full-d`

Wygenerowano 2026-12-05 11:05. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `449346e`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 1/1 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S2F-D | backtest | 2013-10-16 – 2026-10-09 | `dacfbc49` / `ddc356a1` | ZGODNE | 686 | 13 350,04 | 13 329,46 | 10 825,59 | 10 588,34 | 3 078,13 (15.42%) | −20,58 (profil tickmill_eu_raw) | −2 503,87 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `DL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | S2F-D | — | niepełny | 6 | 123,60 | 123,36 | 119,83 | 121,57 |
| 2014 | S2F-D | — | tak | 28 | 358,69 | 357,88 | 182,95 | 269,76 |
| 2015 | S2F-D | — | tak | 8 | 109,81 | 109,51 | 51,11 | 79,52 |
| 2016 | S2F-D | — | tak | 30 | 235,21 | 234,34 | 25,63 | 121,23 |
| 2017 | S2F-D | — | tak | 16 | 329,68 | 329,23 | 154,49 | 209,02 |
| 2018 | S2F-D | — | tak | 28 | 203,60 | 202,73 | 96,76 | 101,02 |
| 2019 | S2F-D | — | tak | 34 | 544,93 | 543,94 | 421,24 | 412,83 |
| 2020 | S2F-D | — | tak | 128 | 1 674,37 | 1 670,53 | 1 512,28 | 1 579,00 |
| 2021 | S2F-D | — | tak | 46 | 689,57 | 688,19 | 540,26 | 614,11 |
| 2022 | S2F-D | — | tak | 34 | 518,50 | 517,45 | 197,94 | 223,04 |
| 2023 | S2F-D | — | tak | 54 | 903,68 | 902,09 | 728,52 | 587,07 |
| 2024 | S2F-D | — | tak | 72 | 1 540,26 | 1 538,10 | 1 339,96 | 1 166,71 |
| 2025 | S2F-D | — | tak | 100 | 3 189,84 | 3 186,84 | 2 895,59 | 2 715,84 |
| 2026 | S2F-D | — | niepełny | 102 | 2 928,30 | 2 925,27 | 2 559,03 | 2 387,62 |

**Poza okresem optymalizacji: 14 lat.** Na plusie: spread: 14/14; spread + prowizja: 14/14; spread + prowizja + swap testera: 14/14; spread + prowizja + finansowanie historyczne: 14/14.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- S2F-D: [saldo](png/S2F-D/aifactory-c85bacf3935842c59e2ecb1071884cf4.png), [histogram](png/S2F-D/aifactory-c85bacf3935842c59e2ecb1071884cf4-hst.png), [MFE/MAE](png/S2F-D/aifactory-c85bacf3935842c59e2ecb1071884cf4-mfemae.png), [czas trzymania](png/S2F-D/aifactory-c85bacf3935842c59e2ecb1071884cf4-holding.png)

## Szczegóły kontroli

### S2F-D: ZGODNE

- task `dacfbc49-97ae-45d7-9c53-b1fa963b9648`, job `ddc356a10e794430a713a6cf3346fc42`, run `c85bacf3935842c59e2ecb1071884cf4`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 686 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −2 741,12 zamiast swapu testera −2 503,87
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
