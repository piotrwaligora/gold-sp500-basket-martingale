# Zestawienie zamówienia `glfx-st3-p13-dca`

Wygenerowano 2026-12-04 22:24. EA `MQL5/Experts/GreenLabFx_MonthlyPurchase.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `20dee93`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 2000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 4/4 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| P13-DCA-map | optimization | 2013-10-16 – 2026-10-09 | `25ac7255` / `c06617c3` | ZGODNE | 18 przebiegów | — (wynik netto MT5: patrz niżej) | — | — | — | patrz niżej | n/d | n/d |
| P13-DCA-gold | backtest | 2013-10-16 – 2026-10-09 | `53f15809` / `ea256e3b` | ZGODNE | 39 | 100 654,65 | 100 652,31 | 81 391,63 | 75 976,22 | 45 226,08 (22.72%) | −2,34 (profil tickmill_eu_raw) | −19 260,68 |
| P13-DCA-index | backtest | 2013-10-16 – 2026-10-09 | `255b090d` / `e3ac34ca` | ZGODNE | 156 | 101 120,67 | 101 120,67 | 66 906,64 | 61 667,70 | 19 953,49 (21.58%) | 0,00 (profil tickmill_eu_raw) | −34 214,03 |
| P13-DCA-both | backtest | 2013-10-16 – 2026-10-09 | `93ea77d8` / `ae50c453` | ZGODNE | 175 | 99 126,85 | 99 125,71 | 72 607,22 | 67 353,41 | 23 032,53 (14.86%) | −1,14 (profil tickmill_eu_raw) | −26 518,49 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Optymalizacja P13-DCA-map (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. Potwierdzone przez RUN: P13-DCA-both, P13-DCA-gold, P13-DCA-index.

| Ranking MT5 | Przebieg | InpAsset | InpLeverageStep | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|---|
| 1 | 11 | 2 | 3 | 253 | 373 680,42 | 22.4168 | 438.252571 | — |
| 2 | 6 | 0 | 2 | 114 | 247 773,21 | 28.5919 | 201.887967 | — |
| 3 | 8 | 2 | 2 | 213 | 222 368,90 | 20.6583 | 246.075109 | — |
| 4 | 7 | 1 | 2 | 156 | 200 845,23 | 36.5554 | 20600.510769 | — |
| 5 | 3 | 0 | 1 | 77 | 164 416,82 | 26.8768 | 199.137911 | — |
| 6 | 5 | 2 | 1 | 195 | 148 307,55 | 19.0459 | 1208.126404 | — |
| 7 | 4 | 1 | 1 | 156 | 133 914,00 | 31.1479 | 20229.700906 | — |
| 8 | 0 | 0 | 0 | 39 | 81 393,97 | 22.7233 | 681.210346 | P13-DCA-gold |
| 9 | 2 | 2 | 0 | 175 | 72 608,36 | 14.8583 | 142.743992 | P13-DCA-both |
| 10 | 1 | 1 | 0 | 156 | 66 906,64 | 21.5824 | 20153.602410 | P13-DCA-index |
| 11 | 16 | 1 | 5 | 13 | −3 484,84 | 64.1586 | 0.224015 | — |
| 12 | 10 | 1 | 3 | 78 | −29 137,58 | 86.3105 | 0 | — |
| 13 | 17 | 2 | 5 | 23 | −3 496,04 | 60.9569 | 0.301396 | — |
| 14 | 13 | 1 | 4 | 23 | −8 108,66 | 83.4837 | 0 | — |
| 15 | 14 | 2 | 4 | 46 | −8 163,80 | 41.8635 | 0.042418 | — |
| 16 | 9 | 0 | 3 | 26 | −10 533,48 | 72.3910 | 0 | — |
| 17 | 12 | 0 | 4 | 11 | −4 998,93 | 69.7563 | 0 | — |
| 18 | 15 | 0 | 5 | 2 | −1 283,52 | 71.5851 | 0 | — |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `p13-dca-gold`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | P13-DCA-gold | częściowo | niepełny | 0 | 0,00 | −0,06 | −0,06 | −0,06 |
| 2014 | P13-DCA-gold | tak | tak | 0 | 0,00 | −0,09 | −0,09 | −0,09 |
| 2015 | P13-DCA-gold | tak | tak | 0 | 0,00 | −0,15 | −0,15 | −0,15 |
| 2016 | P13-DCA-gold | tak | tak | 0 | 0,00 | −0,12 | −0,12 | −0,12 |
| 2017 | P13-DCA-gold | tak | tak | 0 | 0,00 | −0,09 | −0,09 | −0,09 |
| 2018 | P13-DCA-gold | tak | tak | 0 | 0,00 | −0,12 | −0,12 | −0,12 |
| 2019 | P13-DCA-gold | tak | tak | 0 | 0,00 | −0,12 | −0,12 | −0,12 |
| 2020 | P13-DCA-gold | tak | tak | 0 | 0,00 | −0,06 | −0,06 | −0,06 |
| 2021 | P13-DCA-gold | tak | tak | 0 | 0,00 | −0,09 | −0,09 | −0,09 |
| 2022 | P13-DCA-gold | tak | tak | 0 | 0,00 | −0,06 | −0,06 | −0,06 |
| 2023 | P13-DCA-gold | tak | tak | 0 | 0,00 | −0,09 | −0,09 | −0,09 |
| 2024 | P13-DCA-gold | tak | tak | 0 | 0,00 | −0,06 | −0,06 | −0,06 |
| 2025 | P13-DCA-gold | tak | tak | 0 | 0,00 | −0,03 | −0,03 | −0,03 |
| 2026 | P13-DCA-gold | częściowo | niepełny | 39 | 100 654,65 | 100 653,45 | 81 392,77 | 75 977,36 |

**Poza okresem optymalizacji: 0 lat.** Na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.
W okresie optymalizacji (nie do oceny): 14 lat; na plusie: spread: 1/14; spread + prowizja: 1/14; spread + prowizja + swap testera: 1/14; spread + prowizja + finansowanie historyczne: 1/14.

### Zestaw `p13-dca-index`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | P13-DCA-index | częściowo | niepełny | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2014 | P13-DCA-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2015 | P13-DCA-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2016 | P13-DCA-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2017 | P13-DCA-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2018 | P13-DCA-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2019 | P13-DCA-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2020 | P13-DCA-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2021 | P13-DCA-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2022 | P13-DCA-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2023 | P13-DCA-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2024 | P13-DCA-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2025 | P13-DCA-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2026 | P13-DCA-index | częściowo | niepełny | 156 | 101 120,67 | 101 120,67 | 66 906,64 | 61 667,70 |

**Poza okresem optymalizacji: 0 lat.** Na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.
W okresie optymalizacji (nie do oceny): 14 lat; na plusie: spread: 1/14; spread + prowizja: 1/14; spread + prowizja + swap testera: 1/14; spread + prowizja + finansowanie historyczne: 1/14.

### Zestaw `p13-dca-both`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | P13-DCA-both | częściowo | niepełny | 0 | 0,00 | −0,03 | −0,03 | −0,03 |
| 2014 | P13-DCA-both | tak | tak | 0 | 0,00 | −0,06 | −0,06 | −0,06 |
| 2015 | P13-DCA-both | tak | tak | 0 | 0,00 | −0,06 | −0,06 | −0,06 |
| 2016 | P13-DCA-both | tak | tak | 0 | 0,00 | −0,06 | −0,06 | −0,06 |
| 2017 | P13-DCA-both | tak | tak | 0 | 0,00 | −0,06 | −0,06 | −0,06 |
| 2018 | P13-DCA-both | tak | tak | 0 | 0,00 | −0,03 | −0,03 | −0,03 |
| 2019 | P13-DCA-both | tak | tak | 0 | 0,00 | −0,06 | −0,06 | −0,06 |
| 2020 | P13-DCA-both | tak | tak | 0 | 0,00 | −0,03 | −0,03 | −0,03 |
| 2021 | P13-DCA-both | tak | tak | 0 | 0,00 | −0,06 | −0,06 | −0,06 |
| 2022 | P13-DCA-both | tak | tak | 0 | 0,00 | −0,03 | −0,03 | −0,03 |
| 2023 | P13-DCA-both | tak | tak | 0 | 0,00 | −0,03 | −0,03 | −0,03 |
| 2024 | P13-DCA-both | tak | tak | 0 | 0,00 | −0,03 | −0,03 | −0,03 |
| 2025 | P13-DCA-both | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2026 | P13-DCA-both | częściowo | niepełny | 175 | 99 126,85 | 99 126,25 | 72 607,76 | 67 353,95 |

**Poza okresem optymalizacji: 0 lat.** Na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.
W okresie optymalizacji (nie do oceny): 14 lat; na plusie: spread: 1/14; spread + prowizja: 1/14; spread + prowizja + swap testera: 1/14; spread + prowizja + finansowanie historyczne: 1/14.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- P13-DCA-gold: [saldo](png/P13-DCA-gold/aifactory-848ccea40c724933a2bbc22ed6346991.png), [histogram](png/P13-DCA-gold/aifactory-848ccea40c724933a2bbc22ed6346991-hst.png), [MFE/MAE](png/P13-DCA-gold/aifactory-848ccea40c724933a2bbc22ed6346991-mfemae.png), [czas trzymania](png/P13-DCA-gold/aifactory-848ccea40c724933a2bbc22ed6346991-holding.png)
- P13-DCA-index: [saldo](png/P13-DCA-index/aifactory-85f481f7f9174bf4bf4b44761aaf197d.png), [histogram](png/P13-DCA-index/aifactory-85f481f7f9174bf4bf4b44761aaf197d-hst.png), [MFE/MAE](png/P13-DCA-index/aifactory-85f481f7f9174bf4bf4b44761aaf197d-mfemae.png), [czas trzymania](png/P13-DCA-index/aifactory-85f481f7f9174bf4bf4b44761aaf197d-holding.png)
- P13-DCA-both: [saldo](png/P13-DCA-both/aifactory-22cdb2df74b14c7b85364cc3d3d5f1ce.png), [histogram](png/P13-DCA-both/aifactory-22cdb2df74b14c7b85364cc3d3d5f1ce-hst.png), [MFE/MAE](png/P13-DCA-both/aifactory-22cdb2df74b14c7b85364cc3d3d5f1ce-mfemae.png), [czas trzymania](png/P13-DCA-both/aifactory-22cdb2df74b14c7b85364cc3d3d5f1ce-holding.png)

## Szczegóły kontroli

### P13-DCA-map: ZGODNE

- task `25ac7255-da80-4f2a-bb45-7cb88ade97e7`, job `c06617c31e8147b1a26f142828d9a8ae`, run `c2c4774d8ea844f085dc99575657a53c`, COMPLETED / PASSED
- RUN P13-DCA-gold (ZGODNY) potwierdza przebieg InpAsset=0, InpLeverageStep=0 co do centa
- RUN P13-DCA-index (ZGODNY) potwierdza przebieg InpAsset=1, InpLeverageStep=0 co do centa
- RUN P13-DCA-both (ZGODNY) potwierdza przebieg InpAsset=2, InpLeverageStep=0 co do centa
- symbole USA_500_Index_2: log optymalizacji ich nie pokazuje (Factory nie zapisuje linii agentów); ich załadowanie widać tylko w logu RUN-u P13-DCA-both, P13-DCA-gold, P13-DCA-index tego samego przebiegu (potwierdzenie przez RUN, nie dowód z logu optymalizacji)
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; model real_ticks z logu ma RUN P13-DCA-both, P13-DCA-gold, P13-DCA-index tego samego przebiegu (potwierdzenie przez RUN, nie z logu optymalizacji)
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; tryb optymalizacji (evidence i log) i pełna siatka = zamówienie; model tików: patrz notatka wyżej (z RUN-em albo tylko tester.ini).

### P13-DCA-gold: ZGODNE

- task `53f15809-a9d5-453f-a8d5-7561d0d4e093`, job `ea256e3b316d41518ffc875e5773b104`, run `848ccea40c724933a2bbc22ed6346991`, COMPLETED / PASSED
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 39 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −24 676,09 zamiast swapu testera −19 260,68
- RUN = przebieg 0 (InpAsset=0, InpLeverageStep=0) optymalizacji P13-DCA-map co do centa (81 393,97, 39 transakcji); to NIE jest zwycięzca rankingu MT5
- Suma wpłat po depozycie początkowym: 62 000,00 USD
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### P13-DCA-index: ZGODNE

- task `255b090d-c105-4037-a6f4-c19aeaf9b815`, job `e3ac34caeed14dd1b17ac6b7e21d03da`, run `85f481f7f9174bf4bf4b44761aaf197d`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- finansowanie historyczne: 156 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −39 452,97 zamiast swapu testera −34 214,03
- RUN = przebieg 1 (InpAsset=1, InpLeverageStep=0) optymalizacji P13-DCA-map co do centa (66 906,64, 156 transakcji); to NIE jest zwycięzca rankingu MT5
- Suma wpłat po depozycie początkowym: 62 000,00 USD
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### P13-DCA-both: ZGODNE

- task `93ea77d8-1996-4a13-9fd1-c27f4b2bc59f`, job `ae50c4530908459cab1b21c0a3ea250e`, run `22cdb2df74b14c7b85364cc3d3d5f1ce`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 175 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −31 772,30 zamiast swapu testera −26 518,49
- RUN = przebieg 2 (InpAsset=2, InpLeverageStep=0) optymalizacji P13-DCA-map co do centa (72 608,36, 175 transakcji); to NIE jest zwycięzca rankingu MT5
- Suma wpłat po depozycie początkowym: 62 000,00 USD
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
