# Zestawienie zamówienia `glfx-s2-map-f`

Wygenerowano 2026-12-05 15:57. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `449346e`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 0/5 przebiegów ZGODNYCH.** <span style="color:red">Niezgodne lub niepotwierdzone: S2F-L0, S2F-L1, S2F-L2, S2F-L3, S2F-L4 (nie wchodzą do wniosków).</span>

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S2F-L0 | optimization | 2013-10-16 – 2026-10-09 | `c8a5c3e5` / `c01d606d` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2F-L1 | optimization | 2013-10-16 – 2026-10-09 | `2d366a21` / `777bebe5` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2F-L2 | optimization | 2013-10-16 – 2026-10-09 | `c62a6bef` / `f0d1d276` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2F-L3 | optimization | 2013-10-16 – 2026-10-09 | `4a7cb0bb` / `bbd63efa` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2F-L4 | optimization | 2013-10-16 – 2026-10-09 | `eba4e971` / `ce12e665` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Optymalizacja S2F-L0 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">398</span> | <span style="color:red">8 471,76</span> | <span style="color:red">16.7305</span> | <span style="color:red">1.950756</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">398</span> | <span style="color:red">8 471,76</span> | <span style="color:red">16.7305</span> | <span style="color:red">1.950756</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">398</span> | <span style="color:red">8 471,76</span> | <span style="color:red">16.7305</span> | <span style="color:red">1.950756</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">398</span> | <span style="color:red">8 471,76</span> | <span style="color:red">16.7305</span> | <span style="color:red">1.950756</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">488</span> | <span style="color:red">5 044,69</span> | <span style="color:red">13.6811</span> | <span style="color:red">1.421158</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">464</span> | <span style="color:red">4 184,41</span> | <span style="color:red">16.7752</span> | <span style="color:red">1.302712</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">470</span> | <span style="color:red">4 791,40</span> | <span style="color:red">19.4216</span> | <span style="color:red">1.363054</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Optymalizacja S2F-L1 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">386</span> | <span style="color:red">7 271,18</span> | <span style="color:red">13.0101</span> | <span style="color:red">1.836848</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">386</span> | <span style="color:red">7 271,18</span> | <span style="color:red">13.0101</span> | <span style="color:red">1.836848</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">386</span> | <span style="color:red">7 271,18</span> | <span style="color:red">13.0101</span> | <span style="color:red">1.836848</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">386</span> | <span style="color:red">7 271,18</span> | <span style="color:red">13.0101</span> | <span style="color:red">1.836848</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">386</span> | <span style="color:red">7 271,18</span> | <span style="color:red">13.0101</span> | <span style="color:red">1.836848</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">468</span> | <span style="color:red">4 884,74</span> | <span style="color:red">13.7695</span> | <span style="color:red">1.402286</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">448</span> | <span style="color:red">4 636,98</span> | <span style="color:red">19.4147</span> | <span style="color:red">1.357721</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Optymalizacja S2F-L2 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">368</span> | <span style="color:red">8 028,70</span> | <span style="color:red">17.1455</span> | <span style="color:red">2.040754</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">368</span> | <span style="color:red">8 028,70</span> | <span style="color:red">17.1455</span> | <span style="color:red">2.040754</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">368</span> | <span style="color:red">8 028,70</span> | <span style="color:red">17.1455</span> | <span style="color:red">2.040754</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">368</span> | <span style="color:red">8 028,70</span> | <span style="color:red">17.1455</span> | <span style="color:red">2.040754</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">488</span> | <span style="color:red">5 044,69</span> | <span style="color:red">13.6811</span> | <span style="color:red">1.421158</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">446</span> | <span style="color:red">4 073,94</span> | <span style="color:red">16.7941</span> | <span style="color:red">1.300248</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">468</span> | <span style="color:red">4 895,75</span> | <span style="color:red">19.4165</span> | <span style="color:red">1.372646</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Optymalizacja S2F-L3 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">402</span> | <span style="color:red">8 432,55</span> | <span style="color:red">16.7664</span> | <span style="color:red">1.974833</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">402</span> | <span style="color:red">8 432,55</span> | <span style="color:red">16.7664</span> | <span style="color:red">1.974833</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">402</span> | <span style="color:red">8 432,55</span> | <span style="color:red">16.7664</span> | <span style="color:red">1.974833</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">402</span> | <span style="color:red">8 432,55</span> | <span style="color:red">16.7664</span> | <span style="color:red">1.974833</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">488</span> | <span style="color:red">5 044,69</span> | <span style="color:red">13.6811</span> | <span style="color:red">1.421158</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">464</span> | <span style="color:red">4 184,41</span> | <span style="color:red">16.7752</span> | <span style="color:red">1.302712</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">470</span> | <span style="color:red">4 791,40</span> | <span style="color:red">19.4216</span> | <span style="color:red">1.363054</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Optymalizacja S2F-L4 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">398</span> | <span style="color:red">8 471,76</span> | <span style="color:red">16.7305</span> | <span style="color:red">1.950756</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">398</span> | <span style="color:red">8 471,76</span> | <span style="color:red">16.7305</span> | <span style="color:red">1.950756</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">398</span> | <span style="color:red">8 471,76</span> | <span style="color:red">16.7305</span> | <span style="color:red">1.950756</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">398</span> | <span style="color:red">8 471,76</span> | <span style="color:red">16.7305</span> | <span style="color:red">1.950756</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">488</span> | <span style="color:red">5 044,69</span> | <span style="color:red">13.6811</span> | <span style="color:red">1.421158</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">464</span> | <span style="color:red">4 184,41</span> | <span style="color:red">16.7752</span> | <span style="color:red">1.302712</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">470</span> | <span style="color:red">4 791,40</span> | <span style="color:red">19.4216</span> | <span style="color:red">1.363054</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

<span style="color:red">Brak ZGODNYCH backtestów: nie ma czego zestawić.</span>

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.


## Szczegóły kontroli

### S2F-L0: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `c8a5c3e5-d120-4e95-8a17-591c9c93e192`, job `c01d606d1d474b77abc670b156143d99`, run `382f681ffc76466c8bdd3292cd4f3606`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### S2F-L1: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `2d366a21-e50d-4a1b-8f56-5545b1e90341`, job `777bebe58c6e45d18ae402d6a06484c1`, run `48bd2c68810d4ec2879d98fd85fb0ad1`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### S2F-L2: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `c62a6bef-9a17-42f2-a9aa-a3c4a7a14cae`, job `f0d1d2769c6548d9b994a590f21ca1c6`, run `be4038b6361d4c079e7e79022f389ab5`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### S2F-L3: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `4a7cb0bb-98ce-4bae-b2c7-480d23b4b23d`, job `bbd63efa9933482aaec97ae1c59b014b`, run `dbc5b4a43f88404c8ea8d5e1910c2668`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### S2F-L4: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `eba4e971-e107-494b-9700-eb15abaae71a`, job `ce12e66549cd4d4d8760e3b4bd2bb648`, run `2a74004ba1324638860ce0631b8ba0ee`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)
