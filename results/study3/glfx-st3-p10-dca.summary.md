# Zestawienie zamówienia `glfx-st3-p10-dca`

Wygenerowano 2026-12-04 22:24. EA `MQL5/Experts/GreenLabFx_MonthlyPurchase.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `ad01292`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 2000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 4/4 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| P10-DCA-map | optimization | 2016-10-09 – 2026-10-09 | `615a58d1` / `a239cd9b` | ZGODNE | 18 przebiegów | — (wynik netto MT5: patrz niżej) | — | — | — | patrz niżej | n/d | n/d |
| P10-DCA-gold | backtest | 2016-10-09 – 2026-10-09 | `2d84feba` / `4fc697e1` | ZGODNE | 27 | 65 557,27 | 65 555,65 | 51 895,42 | 49 161,56 | 30 948,32 (22.42%) | −1,62 (profil tickmill_eu_raw) | −13 660,23 |
| P10-DCA-index | backtest | 2016-10-09 – 2026-10-09 | `a9819233` / `c922dc06` | ZGODNE | 120 | 57 360,47 | 57 360,47 | 36 630,72 | 34 130,27 | 12 557,05 (21.00%) | 0,00 (profil tickmill_eu_raw) | −20 729,75 |
| P10-DCA-both | backtest | 2016-10-09 – 2026-10-09 | `6508a634` / `28ffed41` | ZGODNE | 133 | 61 558,86 | 61 558,08 | 44 508,96 | 41 902,00 | 16 506,38 (15.43%) | −0,78 (profil tickmill_eu_raw) | −17 049,12 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Optymalizacja P10-DCA-map (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. Potwierdzone przez RUN: P10-DCA-both, P10-DCA-gold, P10-DCA-index.

| Ranking MT5 | Przebieg | InpAsset | InpLeverageStep | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|---|
| 1 | 0 | 0 | 0 | 27 | 51 897,04 | 22.4178 | 100.923061 | P10-DCA-gold |
| 2 | 3 | 0 | 1 | 53 | 106 767,59 | 27.3772 | 294.761425 | — |
| 3 | 6 | 0 | 2 | 80 | 160 253,07 | 29.2434 | 170.212893 | — |
| 4 | 9 | 0 | 3 | 108 | 268 098,78 | 31.0604 | 142.387396 | — |
| 5 | 12 | 0 | 4 | 2 | −1 834,30 | 60.1636 | 0 | — |
| 6 | 15 | 0 | 5 | 1 | −1 029,32 | 77.6123 | 0 | — |
| 7 | 1 | 1 | 0 | 120 | 36 630,72 | 21.0021 | 10711.736842 | P10-DCA-index |
| 8 | 4 | 1 | 1 | 120 | 73 283,08 | 32.5500 | 10221.792190 | — |
| 9 | 7 | 1 | 2 | 120 | 109 949,25 | 39.8560 | 10354.036723 | — |
| 10 | 10 | 1 | 3 | 41 | −15 782,16 | 93.7470 | 0 | — |
| 11 | 13 | 1 | 4 | 27 | −9 492,00 | 52.7937 | 0.024615 | — |
| 12 | 16 | 1 | 5 | 1 | −1 010,02 | 55.0469 | 0 | — |
| 13 | 2 | 2 | 0 | 133 | 44 509,74 | 15.4320 | 34239.261538 | P10-DCA-both |
| 14 | 5 | 2 | 1 | 147 | 88 565,52 | 19.6735 | 123.127332 | — |
| 15 | 8 | 2 | 2 | 160 | 134 458,18 | 21.9269 | 185.822241 | — |
| 16 | 11 | 2 | 3 | 187 | 224 956,04 | 23.8723 | 212.206497 | — |
| 17 | 14 | 2 | 4 | 54 | −9 368,45 | 40.7090 | 0.046961 | — |
| 18 | 17 | 2 | 5 | 44 | −6 297,47 | 54.4113 | 0.376926 | — |

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `p10-dca-gold`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2016 | P10-DCA-gold | częściowo | niepełny | 0 | 0,00 | −0,06 | −0,06 | −0,06 |
| 2017 | P10-DCA-gold | tak | tak | 0 | 0,00 | −0,12 | −0,12 | −0,12 |
| 2018 | P10-DCA-gold | tak | tak | 0 | 0,00 | −0,09 | −0,09 | −0,09 |
| 2019 | P10-DCA-gold | tak | tak | 0 | 0,00 | −0,12 | −0,12 | −0,12 |
| 2020 | P10-DCA-gold | tak | tak | 0 | 0,00 | −0,06 | −0,06 | −0,06 |
| 2021 | P10-DCA-gold | tak | tak | 0 | 0,00 | −0,09 | −0,09 | −0,09 |
| 2022 | P10-DCA-gold | tak | tak | 0 | 0,00 | −0,09 | −0,09 | −0,09 |
| 2023 | P10-DCA-gold | tak | tak | 0 | 0,00 | −0,06 | −0,06 | −0,06 |
| 2024 | P10-DCA-gold | tak | tak | 0 | 0,00 | −0,06 | −0,06 | −0,06 |
| 2025 | P10-DCA-gold | tak | tak | 0 | 0,00 | −0,03 | −0,03 | −0,03 |
| 2026 | P10-DCA-gold | częściowo | niepełny | 27 | 65 557,27 | 65 556,43 | 51 896,20 | 49 162,34 |

**Poza okresem optymalizacji: 0 lat.** Na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.
W okresie optymalizacji (nie do oceny): 11 lat; na plusie: spread: 1/11; spread + prowizja: 1/11; spread + prowizja + swap testera: 1/11; spread + prowizja + finansowanie historyczne: 1/11.

### Zestaw `p10-dca-index`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2016 | P10-DCA-index | częściowo | niepełny | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2017 | P10-DCA-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2018 | P10-DCA-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2019 | P10-DCA-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2020 | P10-DCA-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2021 | P10-DCA-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2022 | P10-DCA-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2023 | P10-DCA-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2024 | P10-DCA-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2025 | P10-DCA-index | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2026 | P10-DCA-index | częściowo | niepełny | 120 | 57 360,47 | 57 360,47 | 36 630,72 | 34 130,27 |

**Poza okresem optymalizacji: 0 lat.** Na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.
W okresie optymalizacji (nie do oceny): 11 lat; na plusie: spread: 1/11; spread + prowizja: 1/11; spread + prowizja + swap testera: 1/11; spread + prowizja + finansowanie historyczne: 1/11.

### Zestaw `p10-dca-both`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2016 | P10-DCA-both | częściowo | niepełny | 0 | 0,00 | −0,03 | −0,03 | −0,03 |
| 2017 | P10-DCA-both | tak | tak | 0 | 0,00 | −0,06 | −0,06 | −0,06 |
| 2018 | P10-DCA-both | tak | tak | 0 | 0,00 | −0,06 | −0,06 | −0,06 |
| 2019 | P10-DCA-both | tak | tak | 0 | 0,00 | −0,03 | −0,03 | −0,03 |
| 2020 | P10-DCA-both | tak | tak | 0 | 0,00 | −0,06 | −0,06 | −0,06 |
| 2021 | P10-DCA-both | tak | tak | 0 | 0,00 | −0,03 | −0,03 | −0,03 |
| 2022 | P10-DCA-both | tak | tak | 0 | 0,00 | −0,03 | −0,03 | −0,03 |
| 2023 | P10-DCA-both | tak | tak | 0 | 0,00 | −0,03 | −0,03 | −0,03 |
| 2024 | P10-DCA-both | tak | tak | 0 | 0,00 | −0,03 | −0,03 | −0,03 |
| 2025 | P10-DCA-both | tak | tak | 0 | 0,00 | −0,03 | −0,03 | −0,03 |
| 2026 | P10-DCA-both | częściowo | niepełny | 133 | 61 558,86 | 61 558,47 | 44 509,35 | 41 902,39 |

**Poza okresem optymalizacji: 0 lat.** Na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.
W okresie optymalizacji (nie do oceny): 11 lat; na plusie: spread: 1/11; spread + prowizja: 1/11; spread + prowizja + swap testera: 1/11; spread + prowizja + finansowanie historyczne: 1/11.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- P10-DCA-gold: [saldo](png/P10-DCA-gold/aifactory-56425ac07da2400e8073505acb3814cf.png), [histogram](png/P10-DCA-gold/aifactory-56425ac07da2400e8073505acb3814cf-hst.png), [MFE/MAE](png/P10-DCA-gold/aifactory-56425ac07da2400e8073505acb3814cf-mfemae.png), [czas trzymania](png/P10-DCA-gold/aifactory-56425ac07da2400e8073505acb3814cf-holding.png)
- P10-DCA-index: [saldo](png/P10-DCA-index/aifactory-4811ddc96bed4c67bd0b2e9fb7c3fd5f.png), [histogram](png/P10-DCA-index/aifactory-4811ddc96bed4c67bd0b2e9fb7c3fd5f-hst.png), [MFE/MAE](png/P10-DCA-index/aifactory-4811ddc96bed4c67bd0b2e9fb7c3fd5f-mfemae.png), [czas trzymania](png/P10-DCA-index/aifactory-4811ddc96bed4c67bd0b2e9fb7c3fd5f-holding.png)
- P10-DCA-both: [saldo](png/P10-DCA-both/aifactory-10086717a306400486f1f7f1a41ec277.png), [histogram](png/P10-DCA-both/aifactory-10086717a306400486f1f7f1a41ec277-hst.png), [MFE/MAE](png/P10-DCA-both/aifactory-10086717a306400486f1f7f1a41ec277-mfemae.png), [czas trzymania](png/P10-DCA-both/aifactory-10086717a306400486f1f7f1a41ec277-holding.png)

## Szczegóły kontroli

### P10-DCA-map: ZGODNE

- task `615a58d1-12ff-44fe-90fd-89f038eb8e43`, job `a239cd9bb9d94e818048713bd543b067`, run `31fac5d466c8472b8ec8984bdbe8989a`, COMPLETED / PASSED
- RUN P10-DCA-gold (ZGODNY) potwierdza przebieg InpAsset=0, InpLeverageStep=0 co do centa
- RUN P10-DCA-index (ZGODNY) potwierdza przebieg InpAsset=1, InpLeverageStep=0 co do centa
- RUN P10-DCA-both (ZGODNY) potwierdza przebieg InpAsset=2, InpLeverageStep=0 co do centa
- symbole USA_500_Index_2: log optymalizacji ich nie pokazuje (Factory nie zapisuje linii agentów); ich załadowanie widać tylko w logu RUN-u P10-DCA-both, P10-DCA-gold, P10-DCA-index tego samego przebiegu (potwierdzenie przez RUN, nie dowód z logu optymalizacji)
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; model real_ticks z logu ma RUN P10-DCA-both, P10-DCA-gold, P10-DCA-index tego samego przebiegu (potwierdzenie przez RUN, nie z logu optymalizacji)
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; tryb optymalizacji (evidence i log) i pełna siatka = zamówienie; model tików: patrz notatka wyżej (z RUN-em albo tylko tester.ini).

### P10-DCA-gold: ZGODNE

- task `2d84feba-8c63-4d40-b73e-8e98d72b8d68`, job `4fc697e1bd654c148127b6af0a8942fc`, run `56425ac07da2400e8073505acb3814cf`, COMPLETED / PASSED
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 27 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −16 394,09 zamiast swapu testera −13 660,23
- RUN = przebieg 0 (InpAsset=0, InpLeverageStep=0) optymalizacji P10-DCA-map co do centa (51 897,04, 27 transakcji); to zwycięzca rankingu MT5
- Suma wpłat po depozycie początkowym: 47 600,00 USD
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### P10-DCA-index: ZGODNE

- task `a9819233-44ac-426f-8695-73168f537c9e`, job `c922dc06bc36474eba3760534ef6e25b`, run `4811ddc96bed4c67bd0b2e9fb7c3fd5f`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- finansowanie historyczne: 120 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −23 230,20 zamiast swapu testera −20 729,75
- RUN = przebieg 1 (InpAsset=1, InpLeverageStep=0) optymalizacji P10-DCA-map co do centa (36 630,72, 120 transakcji); to NIE jest zwycięzca rankingu MT5
- Suma wpłat po depozycie początkowym: 47 600,00 USD
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### P10-DCA-both: ZGODNE

- task `6508a634-df58-4e0b-8a13-aa253cdc6ebf`, job `28ffed41ce534e8692f263494eb5fa0b`, run `10086717a306400486f1f7f1a41ec277`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 133 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −19 656,08 zamiast swapu testera −17 049,12
- RUN = przebieg 2 (InpAsset=2, InpLeverageStep=0) optymalizacji P10-DCA-map co do centa (44 509,74, 133 transakcji); to NIE jest zwycięzca rankingu MT5
- Suma wpłat po depozycie początkowym: 47 600,00 USD
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
