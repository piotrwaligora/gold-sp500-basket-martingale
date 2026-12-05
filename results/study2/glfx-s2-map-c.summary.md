# Zestawienie zamówienia `glfx-s2-map-c`

Wygenerowano 2026-12-05 08:35. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `449346e`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 0/5 przebiegów ZGODNYCH.** <span style="color:red">Niezgodne lub niepotwierdzone: S2C-L0, S2C-L1, S2C-L2, S2C-L3, S2C-L4 (nie wchodzą do wniosków).</span>

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S2C-L0 | optimization | 2013-10-16 – 2026-10-09 | `629e2ace` / `0919fa00` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2C-L1 | optimization | 2013-10-16 – 2026-10-09 | `7d7a8dea` / `8c92dcc4` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2C-L2 | optimization | 2013-10-16 – 2026-10-09 | `9b25472d` / `75953bf1` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2C-L3 | optimization | 2013-10-16 – 2026-10-09 | `39209eaf` / `5c4e9400` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2C-L4 | optimization | 2013-10-16 – 2026-10-09 | `5a3a5cbf` / `63186bf8` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Optymalizacja S2C-L0 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">2032</span> | <span style="color:red">8 592,90</span> | <span style="color:red">11.3889</span> | <span style="color:red">1.334494</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">1864</span> | <span style="color:red">13 802,93</span> | <span style="color:red">28.0754</span> | <span style="color:red">1.602661</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">1864</span> | <span style="color:red">13 802,93</span> | <span style="color:red">28.0754</span> | <span style="color:red">1.602661</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">1868</span> | <span style="color:red">9 532,50</span> | <span style="color:red">23.4388</span> | <span style="color:red">1.389849</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">1930</span> | <span style="color:red">6 755,76</span> | <span style="color:red">22.0615</span> | <span style="color:red">1.247601</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">1874</span> | <span style="color:red">8 057,17</span> | <span style="color:red">27.6698</span> | <span style="color:red">1.314965</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">1866</span> | <span style="color:red">8 393,60</span> | <span style="color:red">28.6008</span> | <span style="color:red">1.328408</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Optymalizacja S2C-L1 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">1356</span> | <span style="color:red">7 631,71</span> | <span style="color:red">20.0558</span> | <span style="color:red">1.459830</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">1356</span> | <span style="color:red">7 631,71</span> | <span style="color:red">20.0558</span> | <span style="color:red">1.459830</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">1356</span> | <span style="color:red">7 631,71</span> | <span style="color:red">20.0558</span> | <span style="color:red">1.459830</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">1988</span> | <span style="color:red">5 685,18</span> | <span style="color:red">18.9326</span> | <span style="color:red">1.213792</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">1392</span> | <span style="color:red">5 392,17</span> | <span style="color:red">23.1564</span> | <span style="color:red">1.276553</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">1818</span> | <span style="color:red">4 727,29</span> | <span style="color:red">22.2341</span> | <span style="color:red">1.180751</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">1670</span> | <span style="color:red">4 100,68</span> | <span style="color:red">27.5526</span> | <span style="color:red">1.164818</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Optymalizacja S2C-L2 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">2032</span> | <span style="color:red">8 592,90</span> | <span style="color:red">11.3889</span> | <span style="color:red">1.334494</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">1782</span> | <span style="color:red">12 450,54</span> | <span style="color:red">23.2185</span> | <span style="color:red">1.604612</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">1782</span> | <span style="color:red">12 450,54</span> | <span style="color:red">23.2185</span> | <span style="color:red">1.604612</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">1782</span> | <span style="color:red">12 450,54</span> | <span style="color:red">23.2185</span> | <span style="color:red">1.604612</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">1804</span> | <span style="color:red">9 008,90</span> | <span style="color:red">23.7429</span> | <span style="color:red">1.377210</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">1908</span> | <span style="color:red">6 672,21</span> | <span style="color:red">22.1047</span> | <span style="color:red">1.248220</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">1854</span> | <span style="color:red">7 296,69</span> | <span style="color:red">27.3700</span> | <span style="color:red">1.285198</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Optymalizacja S2C-L3 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">2032</span> | <span style="color:red">8 592,90</span> | <span style="color:red">11.3889</span> | <span style="color:red">1.334494</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">1838</span> | <span style="color:red">13 328,30</span> | <span style="color:red">27.4623</span> | <span style="color:red">1.631059</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">1838</span> | <span style="color:red">13 328,30</span> | <span style="color:red">27.4623</span> | <span style="color:red">1.631059</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">1868</span> | <span style="color:red">9 532,50</span> | <span style="color:red">23.4388</span> | <span style="color:red">1.389849</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">1930</span> | <span style="color:red">6 755,76</span> | <span style="color:red">22.0615</span> | <span style="color:red">1.247601</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">1874</span> | <span style="color:red">8 057,17</span> | <span style="color:red">27.6698</span> | <span style="color:red">1.314965</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">1866</span> | <span style="color:red">8 393,60</span> | <span style="color:red">28.6008</span> | <span style="color:red">1.328408</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Optymalizacja S2C-L4 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">2032</span> | <span style="color:red">8 592,90</span> | <span style="color:red">11.3889</span> | <span style="color:red">1.334494</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">1864</span> | <span style="color:red">13 802,93</span> | <span style="color:red">28.0754</span> | <span style="color:red">1.602661</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">1864</span> | <span style="color:red">13 802,93</span> | <span style="color:red">28.0754</span> | <span style="color:red">1.602661</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">1868</span> | <span style="color:red">9 532,50</span> | <span style="color:red">23.4388</span> | <span style="color:red">1.389849</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">1930</span> | <span style="color:red">6 755,76</span> | <span style="color:red">22.0615</span> | <span style="color:red">1.247601</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">1874</span> | <span style="color:red">8 057,17</span> | <span style="color:red">27.6698</span> | <span style="color:red">1.314965</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">1866</span> | <span style="color:red">8 393,60</span> | <span style="color:red">28.6008</span> | <span style="color:red">1.328408</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

<span style="color:red">Brak ZGODNYCH backtestów: nie ma czego zestawić.</span>

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.


## Szczegóły kontroli

### S2C-L0: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `629e2ace-2a0e-4673-81a4-d3e538c3638d`, job `0919fa00c995421baa265d92062026e8`, run `fc78b421c75e4bbeb20dc0a7e7ca50be`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### S2C-L1: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `7d7a8dea-f3cf-4e2d-939a-42a93f4b26b7`, job `8c92dcc48388436495a90f270a7e5335`, run `3f50fc308d7741c5ab055eb2a9627a4e`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### S2C-L2: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `9b25472d-d11f-4f9c-b460-0308aff3255c`, job `75953bf1e2a24216bc199925643fe528`, run `3b744ff9e55c446fa81ea739fcab03e6`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### S2C-L3: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `39209eaf-2178-431a-83ab-0010908bd702`, job `5c4e9400bf524273862e47416164aa9e`, run `483e0719840e4b8bae1afe06a6036f98`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### S2C-L4: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `5a3a5cbf-23d1-490e-91d9-bbeb6d337f1a`, job `63186bf893804cfaa899e8014275a2c7`, run `9ac956aa12cf49c48a74a73048a11332`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)
