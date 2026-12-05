# Zestawienie zamówienia `glfx-s2-map-b`

Wygenerowano 2026-12-05 05:45. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `449346e`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 0/5 przebiegów ZGODNYCH.** <span style="color:red">Niezgodne lub niepotwierdzone: S2B-L0, S2B-L1, S2B-L2, S2B-L3, S2B-L4 (nie wchodzą do wniosków).</span>

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S2B-L0 | optimization | 2013-10-16 – 2026-10-09 | `defc299a` / `0db9c2e7` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2B-L1 | optimization | 2013-10-16 – 2026-10-09 | `8006a621` / `99c32f91` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2B-L2 | optimization | 2013-10-16 – 2026-10-09 | `0a937d7f` / `b644980c` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2B-L3 | optimization | 2013-10-16 – 2026-10-09 | `5d7f49d0` / `f12b94e8` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2B-L4 | optimization | 2013-10-16 – 2026-10-09 | `6d262533` / `f92d989c` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Optymalizacja S2B-L0 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">1690</span> | <span style="color:red">14 613,50</span> | <span style="color:red">23.5759</span> | <span style="color:red">1.459159</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">1792</span> | <span style="color:red">6 892,82</span> | <span style="color:red">21.3636</span> | <span style="color:red">1.220979</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">1676</span> | <span style="color:red">13 551,30</span> | <span style="color:red">24.8338</span> | <span style="color:red">1.424636</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">1680</span> | <span style="color:red">11 893,03</span> | <span style="color:red">31.2423</span> | <span style="color:red">1.353380</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">1664</span> | <span style="color:red">17 962,45</span> | <span style="color:red">50.8460</span> | <span style="color:red">1.607604</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">1680</span> | <span style="color:red">10 592,46</span> | <span style="color:red">35.7440</span> | <span style="color:red">1.302914</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">1694</span> | <span style="color:red">4 154,98</span> | <span style="color:red">22.3196</span> | <span style="color:red">1.122063</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Optymalizacja S2B-L1 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">1608</span> | <span style="color:red">7 092,74</span> | <span style="color:red">17.9776</span> | <span style="color:red">1.260594</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">972</span> | <span style="color:red">10 208,34</span> | <span style="color:red">19.0655</span> | <span style="color:red">1.692442</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">972</span> | <span style="color:red">10 208,34</span> | <span style="color:red">19.0655</span> | <span style="color:red">1.692442</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">972</span> | <span style="color:red">10 208,34</span> | <span style="color:red">19.0655</span> | <span style="color:red">1.692442</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">972</span> | <span style="color:red">10 208,34</span> | <span style="color:red">19.0655</span> | <span style="color:red">1.692442</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">1210</span> | <span style="color:red">7 564,01</span> | <span style="color:red">17.4593</span> | <span style="color:red">1.358477</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">1412</span> | <span style="color:red">4 031,60</span> | <span style="color:red">23.6692</span> | <span style="color:red">1.145597</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Optymalizacja S2B-L2 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">1792</span> | <span style="color:red">6 892,82</span> | <span style="color:red">21.3636</span> | <span style="color:red">1.220979</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">1238</span> | <span style="color:red">13 196,22</span> | <span style="color:red">29.4036</span> | <span style="color:red">1.668035</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">1238</span> | <span style="color:red">13 196,22</span> | <span style="color:red">29.4036</span> | <span style="color:red">1.668035</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">1392</span> | <span style="color:red">7 320,50</span> | <span style="color:red">31.4317</span> | <span style="color:red">1.264153</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">1642</span> | <span style="color:red">4 656,70</span> | <span style="color:red">27.3218</span> | <span style="color:red">1.143571</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">1506</span> | <span style="color:red">6 310,84</span> | <span style="color:red">32.7136</span> | <span style="color:red">1.206099</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">1568</span> | <span style="color:red">1 334,06</span> | <span style="color:red">36.9161</span> | <span style="color:red">1.038232</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Optymalizacja S2B-L3 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">1678</span> | <span style="color:red">14 368,45</span> | <span style="color:red">23.6778</span> | <span style="color:red">1.462130</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">1792</span> | <span style="color:red">6 892,82</span> | <span style="color:red">21.3636</span> | <span style="color:red">1.220979</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">1664</span> | <span style="color:red">13 264,81</span> | <span style="color:red">25.1118</span> | <span style="color:red">1.424891</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">1636</span> | <span style="color:red">17 290,94</span> | <span style="color:red">37.5154</span> | <span style="color:red">1.628416</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">1666</span> | <span style="color:red">11 659,32</span> | <span style="color:red">30.8555</span> | <span style="color:red">1.354152</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">1694</span> | <span style="color:red">4 154,98</span> | <span style="color:red">22.3196</span> | <span style="color:red">1.122063</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">1664</span> | <span style="color:red">10 381,21</span> | <span style="color:red">36.3805</span> | <span style="color:red">1.303807</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Optymalizacja S2B-L4 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">1690</span> | <span style="color:red">14 613,50</span> | <span style="color:red">23.5759</span> | <span style="color:red">1.459159</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">1792</span> | <span style="color:red">6 892,82</span> | <span style="color:red">21.3636</span> | <span style="color:red">1.220979</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">1676</span> | <span style="color:red">13 551,30</span> | <span style="color:red">24.8338</span> | <span style="color:red">1.424636</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">1680</span> | <span style="color:red">11 893,03</span> | <span style="color:red">31.2423</span> | <span style="color:red">1.353380</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">1664</span> | <span style="color:red">17 962,45</span> | <span style="color:red">50.8460</span> | <span style="color:red">1.607604</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">1680</span> | <span style="color:red">10 592,46</span> | <span style="color:red">35.7440</span> | <span style="color:red">1.302914</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">1694</span> | <span style="color:red">4 154,98</span> | <span style="color:red">22.3196</span> | <span style="color:red">1.122063</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

<span style="color:red">Brak ZGODNYCH backtestów: nie ma czego zestawić.</span>

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.


## Szczegóły kontroli

### S2B-L0: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `defc299a-73db-4631-8bcb-d42df3093a8c`, job `0db9c2e7deca4fc68d47a23a84788bfa`, run `6cc78dcfdbe7422283b66b4de769b22f`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### S2B-L1: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `8006a621-060b-4c47-b3ea-b11ba6af3e41`, job `99c32f916d444a1f8afb480a0deede58`, run `ed74bba9518a49ff9127ecb35291a4f6`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### S2B-L2: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `0a937d7f-a4f4-47ba-9c94-e71f6bcd5c4d`, job `b644980cdbca44f99a7e2d8ffb106ac9`, run `500cf8d771cf40c3a392f77ce29f1c30`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### S2B-L3: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `5d7f49d0-0e66-474d-8ed4-b1d9793a240d`, job `f12b94e868f0499c9e00e01c0acf05a5`, run `72725b3f148443eeadc2c9460712e2f5`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### S2B-L4: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `6d262533-8661-407b-b0cc-883e91039b53`, job `f92d989c723641aba9f2fa687919709f`, run `c6041cbf1e5a4156b7f3c8d5deef8b89`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)
