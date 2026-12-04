# Zestawienie zamówienia `glfx-st3-p10-lump`

Wygenerowano 2026-12-04 22:24. EA `MQL5/Experts/GreenLabFx_MonthlyPurchase.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `ad01292`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 4/4 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| P10-LUMP-map | optimization | 2016-10-09 – 2026-10-09 | `442efbe6` / `1a7b224a` | ZGODNE | 18 przebiegów | — (wynik netto MT5: patrz niżej) | — | — | — | patrz niżej | n/d | n/d |
| P10-LUMP-gold | backtest | 2016-10-09 – 2026-10-09 | `ff230cb5` / `2295b2aa` | ZGODNE | 1 | 20 527,65 | 20 527,23 | 15 567,30 | 15 561,03 | 11 995,27 (33.20%) | −0,42 (profil tickmill_eu_raw) | −4 959,93 |
| P10-LUMP-index | backtest | 2016-10-09 – 2026-10-09 | `c72a322f` / `70774b94` | ZGODNE | 1 | 25 997,56 | 25 997,56 | 16 126,89 | 16 118,59 | 6 894,32 (37.30%) | 0,00 (profil tickmill_eu_raw) | −9 870,67 |
| P10-LUMP-both | backtest | 2016-10-09 – 2026-10-09 | `fad45f95` / `dafd8a5a` | ZGODNE | 2 | 21 749,94 | 21 749,76 | 14 699,37 | 14 692,54 | 5 908,18 (21.09%) | −0,18 (profil tickmill_eu_raw) | −7 050,39 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Optymalizacja P10-LUMP-map (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. Potwierdzone przez RUN: P10-LUMP-both, P10-LUMP-gold, P10-LUMP-index.

| Ranking MT5 | Przebieg | InpAsset | InpLeverageStep | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|---|
| 1 | 0 | 0 | 0 | 1 | 15 567,72 | 33.1993 | 0 | P10-LUMP-gold |
| 2 | 1 | 1 | 0 | 1 | 16 126,89 | 37.2967 | 0 | P10-LUMP-index |
| 3 | 2 | 2 | 0 | 2 | 14 699,55 | 21.0862 | 0 | P10-LUMP-both |
| 4 | 3 | 0 | 1 | 1 | 33 359,80 | 38.9484 | 0 | — |
| 5 | 4 | 1 | 1 | 1 | 32 253,89 | 51.1260 | 0 | — |
| 6 | 5 | 2 | 1 | 2 | 31 651,84 | 26.7744 | 0 | — |
| 7 | 6 | 0 | 2 | 1 | 51 152,02 | 41.1150 | 0 | — |
| 8 | 7 | 1 | 2 | 1 | 48 381,05 | 58.3354 | 0 | — |
| 9 | 8 | 2 | 2 | 2 | 48 569,79 | 29.0048 | 0 | — |
| 10 | 9 | 0 | 3 | 1 | 86 736,01 | 42.9534 | 0 | — |
| 11 | 10 | 1 | 3 | 1 | −9 973,73 | 99.9060 | 0 | — |
| 12 | 11 | 2 | 3 | 2 | 82 474,58 | 30.9304 | 0 | — |
| 13 | 12 | 0 | 4 | 1 | −7 785,52 | 86.1183 | 0 | — |
| 14 | 13 | 1 | 4 | 1 | −7 889,93 | 95.4025 | 0 | — |
| 15 | 14 | 2 | 4 | 2 | −7 530,73 | 93.1462 | 0.274428 | — |
| 16 | 15 | 0 | 5 | 1 | −5 117,66 | 77.7877 | 0 | — |
| 17 | 16 | 1 | 5 | 1 | −5 050,11 | 55.0471 | 0 | — |
| 18 | 17 | 2 | 5 | 2 | −5 103,76 | 65.5029 | 0.174387 | — |

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `p10-lump-gold`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2016 | P10-LUMP-gold | częściowo | niepełny | 0 | 0,00 | −0,21 | −0,21 | −0,21 |
| 2017 | P10-LUMP-gold | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2018 | P10-LUMP-gold | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2019 | P10-LUMP-gold | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2020 | P10-LUMP-gold | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2021 | P10-LUMP-gold | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2022 | P10-LUMP-gold | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2023 | P10-LUMP-gold | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2024 | P10-LUMP-gold | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2025 | P10-LUMP-gold | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2026 | P10-LUMP-gold | częściowo | niepełny | 1 | 20 527,65 | 20 527,44 | 15 567,51 | 15 561,24 |

**Poza okresem optymalizacji: 0 lat.** Na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.
W okresie optymalizacji (nie do oceny): 11 lat; na plusie: spread: 1/11; spread + prowizja: 1/11; spread + prowizja + swap testera: 1/11; spread + prowizja + finansowanie historyczne: 1/11.

### Zestaw `p10-lump-index`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2016 | P10-LUMP-index | częściowo | niepełny | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2017 | P10-LUMP-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2018 | P10-LUMP-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2019 | P10-LUMP-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2020 | P10-LUMP-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2021 | P10-LUMP-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2022 | P10-LUMP-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2023 | P10-LUMP-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2024 | P10-LUMP-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2025 | P10-LUMP-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2026 | P10-LUMP-index | częściowo | niepełny | 1 | 25 997,56 | 25 997,56 | 16 126,89 | 16 118,59 |

**Poza okresem optymalizacji: 0 lat.** Na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.
W okresie optymalizacji (nie do oceny): 11 lat; na plusie: spread: 1/11; spread + prowizja: 1/11; spread + prowizja + swap testera: 1/11; spread + prowizja + finansowanie historyczne: 1/11.

### Zestaw `p10-lump-both`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2016 | P10-LUMP-both | częściowo | niepełny | 0 | 0,00 | −0,09 | −0,09 | −0,09 |
| 2017 | P10-LUMP-both | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2018 | P10-LUMP-both | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2019 | P10-LUMP-both | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2020 | P10-LUMP-both | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2021 | P10-LUMP-both | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2022 | P10-LUMP-both | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2023 | P10-LUMP-both | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2024 | P10-LUMP-both | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2025 | P10-LUMP-both | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2026 | P10-LUMP-both | częściowo | niepełny | 2 | 21 749,94 | 21 749,85 | 14 699,46 | 14 692,63 |

**Poza okresem optymalizacji: 0 lat.** Na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.
W okresie optymalizacji (nie do oceny): 11 lat; na plusie: spread: 1/11; spread + prowizja: 1/11; spread + prowizja + swap testera: 1/11; spread + prowizja + finansowanie historyczne: 1/11.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- P10-LUMP-gold: [saldo](png/P10-LUMP-gold/aifactory-852ac4c0423f406484faa279f086e0f8.png), [histogram](png/P10-LUMP-gold/aifactory-852ac4c0423f406484faa279f086e0f8-hst.png), [MFE/MAE](png/P10-LUMP-gold/aifactory-852ac4c0423f406484faa279f086e0f8-mfemae.png), [czas trzymania](png/P10-LUMP-gold/aifactory-852ac4c0423f406484faa279f086e0f8-holding.png)
- P10-LUMP-index: [saldo](png/P10-LUMP-index/aifactory-152f569465334bc6ab7e063cb05b9f2f.png), [histogram](png/P10-LUMP-index/aifactory-152f569465334bc6ab7e063cb05b9f2f-hst.png), [MFE/MAE](png/P10-LUMP-index/aifactory-152f569465334bc6ab7e063cb05b9f2f-mfemae.png), [czas trzymania](png/P10-LUMP-index/aifactory-152f569465334bc6ab7e063cb05b9f2f-holding.png)
- P10-LUMP-both: [saldo](png/P10-LUMP-both/aifactory-266ea6b649e741aba31a4ba34b140ff5.png), [histogram](png/P10-LUMP-both/aifactory-266ea6b649e741aba31a4ba34b140ff5-hst.png), [MFE/MAE](png/P10-LUMP-both/aifactory-266ea6b649e741aba31a4ba34b140ff5-mfemae.png), [czas trzymania](png/P10-LUMP-both/aifactory-266ea6b649e741aba31a4ba34b140ff5-holding.png)

## Szczegóły kontroli

### P10-LUMP-map: ZGODNE

- task `442efbe6-2add-40cc-8a12-b9b27c51cfcb`, job `1a7b224a8f514f98a303adc30f290719`, run `7836c7e3b08548299639b017e5c9bbea`, COMPLETED / PASSED
- RUN P10-LUMP-gold (ZGODNY) potwierdza przebieg InpAsset=0, InpLeverageStep=0 co do centa
- RUN P10-LUMP-index (ZGODNY) potwierdza przebieg InpAsset=1, InpLeverageStep=0 co do centa
- RUN P10-LUMP-both (ZGODNY) potwierdza przebieg InpAsset=2, InpLeverageStep=0 co do centa
- symbole USA_500_Index_2: log optymalizacji ich nie pokazuje (Factory nie zapisuje linii agentów); ich załadowanie widać tylko w logu RUN-u P10-LUMP-both, P10-LUMP-gold, P10-LUMP-index tego samego przebiegu (potwierdzenie przez RUN, nie dowód z logu optymalizacji)
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; model real_ticks z logu ma RUN P10-LUMP-both, P10-LUMP-gold, P10-LUMP-index tego samego przebiegu (potwierdzenie przez RUN, nie z logu optymalizacji)
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; tryb optymalizacji (evidence i log) i pełna siatka = zamówienie; model tików: patrz notatka wyżej (z RUN-em albo tylko tester.ini).

### P10-LUMP-gold: ZGODNE

- task `ff230cb5-6c02-48ce-b8d2-380f945389d4`, job `2295b2aa365a47e5a4f02b58fe7f8ddb`, run `852ac4c0423f406484faa279f086e0f8`, COMPLETED / PASSED
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 1 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −4 966,20 zamiast swapu testera −4 959,93
- RUN = przebieg 0 (InpAsset=0, InpLeverageStep=0) optymalizacji P10-LUMP-map co do centa (15 567,72, 1 transakcji); to zwycięzca rankingu MT5
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### P10-LUMP-index: ZGODNE

- task `c72a322f-c19c-4905-b3da-cfb22f843fb2`, job `70774b94559c4f11851e1bbc21aacdb0`, run `152f569465334bc6ab7e063cb05b9f2f`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- finansowanie historyczne: 1 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −9 878,97 zamiast swapu testera −9 870,67
- RUN = przebieg 1 (InpAsset=1, InpLeverageStep=0) optymalizacji P10-LUMP-map co do centa (16 126,89, 1 transakcji); to NIE jest zwycięzca rankingu MT5
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### P10-LUMP-both: ZGODNE

- task `fad45f95-029b-4a68-aec8-cc5d30b66ffe`, job `dafd8a5a5672444e9938e7680f4c8a75`, run `266ea6b649e741aba31a4ba34b140ff5`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 2 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −7 057,22 zamiast swapu testera −7 050,39
- RUN = przebieg 2 (InpAsset=2, InpLeverageStep=0) optymalizacji P10-LUMP-map co do centa (14 699,55, 2 transakcji); to NIE jest zwycięzca rankingu MT5
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
