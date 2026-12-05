# Zestawienie zamówienia `glfx-s2-map-e`

Wygenerowano 2026-12-05 13:29. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `449346e`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 0/5 przebiegów ZGODNYCH.** <span style="color:red">Niezgodne lub niepotwierdzone: S2E-L0, S2E-L1, S2E-L2, S2E-L3, S2E-L4 (nie wchodzą do wniosków).</span>

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S2E-L0 | optimization | 2013-10-16 – 2026-10-09 | `b6da6c00` / `e877bbe2` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2E-L1 | optimization | 2013-10-16 – 2026-10-09 | `f30334f9` / `fab33d66` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2E-L2 | optimization | 2013-10-16 – 2026-10-09 | `ff28af5a` / `3ff25d7e` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2E-L3 | optimization | 2013-10-16 – 2026-10-09 | `ea12a5be` / `2b1974f3` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2E-L4 | optimization | 2013-10-16 – 2026-10-09 | `9f1cedd0` / `e38fd187` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Optymalizacja S2E-L0 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">980</span> | <span style="color:red">6 090,20</span> | <span style="color:red">10.7453</span> | <span style="color:red">1.353389</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">830</span> | <span style="color:red">11 098,63</span> | <span style="color:red">17.2428</span> | <span style="color:red">1.813568</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">830</span> | <span style="color:red">11 098,63</span> | <span style="color:red">17.2428</span> | <span style="color:red">1.813568</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">830</span> | <span style="color:red">11 098,63</span> | <span style="color:red">17.2428</span> | <span style="color:red">1.813568</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">844</span> | <span style="color:red">8 830,40</span> | <span style="color:red">19.3660</span> | <span style="color:red">1.575474</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">916</span> | <span style="color:red">6 222,09</span> | <span style="color:red">17.8808</span> | <span style="color:red">1.344064</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">912</span> | <span style="color:red">4 523,52</span> | <span style="color:red">18.5765</span> | <span style="color:red">1.249546</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Optymalizacja S2E-L1 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">654</span> | <span style="color:red">7 970,41</span> | <span style="color:red">13.2297</span> | <span style="color:red">1.823456</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">654</span> | <span style="color:red">7 970,41</span> | <span style="color:red">13.2297</span> | <span style="color:red">1.823456</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">654</span> | <span style="color:red">7 970,41</span> | <span style="color:red">13.2297</span> | <span style="color:red">1.823456</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">654</span> | <span style="color:red">7 970,41</span> | <span style="color:red">13.2297</span> | <span style="color:red">1.823456</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">654</span> | <span style="color:red">7 970,41</span> | <span style="color:red">13.2297</span> | <span style="color:red">1.823456</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">956</span> | <span style="color:red">6 118,00</span> | <span style="color:red">11.1316</span> | <span style="color:red">1.366989</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">804</span> | <span style="color:red">6 433,55</span> | <span style="color:red">12.5728</span> | <span style="color:red">1.482969</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Optymalizacja S2E-L2 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">980</span> | <span style="color:red">6 090,20</span> | <span style="color:red">10.7453</span> | <span style="color:red">1.353389</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">738</span> | <span style="color:red">9 785,29</span> | <span style="color:red">17.2568</span> | <span style="color:red">1.838923</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">738</span> | <span style="color:red">9 785,29</span> | <span style="color:red">17.2568</span> | <span style="color:red">1.838923</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">738</span> | <span style="color:red">9 785,29</span> | <span style="color:red">17.2568</span> | <span style="color:red">1.838923</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">738</span> | <span style="color:red">9 785,29</span> | <span style="color:red">17.2568</span> | <span style="color:red">1.838923</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">874</span> | <span style="color:red">5 912,22</span> | <span style="color:red">17.9259</span> | <span style="color:red">1.337654</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">906</span> | <span style="color:red">4 683,22</span> | <span style="color:red">18.5613</span> | <span style="color:red">1.261398</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Optymalizacja S2E-L3 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">980</span> | <span style="color:red">6 090,20</span> | <span style="color:red">10.7453</span> | <span style="color:red">1.353389</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">832</span> | <span style="color:red">11 027,18</span> | <span style="color:red">17.3025</span> | <span style="color:red">1.815628</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">832</span> | <span style="color:red">11 027,18</span> | <span style="color:red">17.3025</span> | <span style="color:red">1.815628</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">832</span> | <span style="color:red">11 027,18</span> | <span style="color:red">17.3025</span> | <span style="color:red">1.815628</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">842</span> | <span style="color:red">8 880,73</span> | <span style="color:red">19.3133</span> | <span style="color:red">1.581898</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">916</span> | <span style="color:red">6 222,09</span> | <span style="color:red">17.8808</span> | <span style="color:red">1.344064</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">912</span> | <span style="color:red">4 523,52</span> | <span style="color:red">18.5765</span> | <span style="color:red">1.249546</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Optymalizacja S2E-L4 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">980</span> | <span style="color:red">6 090,20</span> | <span style="color:red">10.7453</span> | <span style="color:red">1.353389</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">830</span> | <span style="color:red">11 098,63</span> | <span style="color:red">17.2428</span> | <span style="color:red">1.813568</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">830</span> | <span style="color:red">11 098,63</span> | <span style="color:red">17.2428</span> | <span style="color:red">1.813568</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">830</span> | <span style="color:red">11 098,63</span> | <span style="color:red">17.2428</span> | <span style="color:red">1.813568</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">844</span> | <span style="color:red">8 830,40</span> | <span style="color:red">19.3660</span> | <span style="color:red">1.575474</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">916</span> | <span style="color:red">6 222,09</span> | <span style="color:red">17.8808</span> | <span style="color:red">1.344064</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">912</span> | <span style="color:red">4 523,52</span> | <span style="color:red">18.5765</span> | <span style="color:red">1.249546</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

<span style="color:red">Brak ZGODNYCH backtestów: nie ma czego zestawić.</span>

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.


## Szczegóły kontroli

### S2E-L0: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `b6da6c00-7287-4428-9b79-8f30046b2fcb`, job `e877bbe26a0f4008b475837994055a9f`, run `3d40a21f779d4bf4adf8dd9e81192a66`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### S2E-L1: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `f30334f9-d8d7-4bb1-a06d-26fb7e3da52e`, job `fab33d66ffc744e9aa8826e9201f8dc7`, run `903293f2cc3e4715aeccf58d78b3e39e`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### S2E-L2: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `ff28af5a-9795-4ed4-9ab8-254cef0b7ed4`, job `3ff25d7e40ee4d2fafc8bac09a205f6b`, run `5f71a9f6bb2649568a25f7777af2ca55`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### S2E-L3: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `ea12a5be-ebf3-43e8-a9f3-cc4b7a5f01fb`, job `2b1974f3f4114bf39b32b0248764d680`, run `9b2b464f03834a86b57334005ff018c2`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### S2E-L4: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `9f1cedd0-995b-48f2-a8bc-5eabf073f4e5`, job `e38fd18721f149008b836a424176c9e9`, run `fc9764ffb47e4322ac27e03a36336c3d`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)
