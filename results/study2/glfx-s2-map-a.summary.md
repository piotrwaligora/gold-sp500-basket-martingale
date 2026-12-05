# Zestawienie zamówienia `glfx-s2-map-a`

Wygenerowano 2026-12-05 02:33. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `449346e`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 0/5 przebiegów ZGODNYCH.** <span style="color:red">Niezgodne lub niepotwierdzone: S2A-L0, S2A-L1, S2A-L2, S2A-L3, S2A-L4 (nie wchodzą do wniosków).</span>

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S2A-L0 | optimization | 2013-10-16 – 2026-10-09 | `bf887803` / `f9d2f426` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2A-L1 | optimization | 2013-10-16 – 2026-10-09 | `50811d55` / `b53d86b4` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2A-L2 | optimization | 2013-10-16 – 2026-10-09 | `c35d2fc8` / `379bf303` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2A-L3 | optimization | 2013-10-16 – 2026-10-09 | `0590153b` / `a5f8cbbd` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2A-L4 | optimization | 2013-10-16 – 2026-10-09 | `5f7f4a78` / `57a9b28b` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Optymalizacja S2A-L0 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">1458</span> | <span style="color:red">13 767,16</span> | <span style="color:red">19.9658</span> | <span style="color:red">1.481793</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">1462</span> | <span style="color:red">5 123,06</span> | <span style="color:red">14.2339</span> | <span style="color:red">1.166814</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">1468</span> | <span style="color:red">12 498,45</span> | <span style="color:red">24.9741</span> | <span style="color:red">1.414031</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">1468</span> | <span style="color:red">17 397,82</span> | <span style="color:red">42.3887</span> | <span style="color:red">1.606517</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">1468</span> | <span style="color:red">11 264,68</span> | <span style="color:red">29.8445</span> | <span style="color:red">1.358199</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">1470</span> | <span style="color:red">6 669,29</span> | <span style="color:red">22.9010</span> | <span style="color:red">1.206870</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">1470</span> | <span style="color:red">9 968,17</span> | <span style="color:red">34.9625</span> | <span style="color:red">1.304780</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Optymalizacja S2A-L1 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">1288</span> | <span style="color:red">6 384,48</span> | <span style="color:red">18.5009</span> | <span style="color:red">1.236594</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">1162</span> | <span style="color:red">9 031,92</span> | <span style="color:red">18.1455</span> | <span style="color:red">1.413993</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">958</span> | <span style="color:red">9 103,89</span> | <span style="color:red">19.6125</span> | <span style="color:red">1.529960</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">958</span> | <span style="color:red">9 103,89</span> | <span style="color:red">19.6125</span> | <span style="color:red">1.529960</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">958</span> | <span style="color:red">9 103,89</span> | <span style="color:red">19.6125</span> | <span style="color:red">1.529960</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">958</span> | <span style="color:red">9 103,89</span> | <span style="color:red">19.6125</span> | <span style="color:red">1.529960</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">1090</span> | <span style="color:red">6 981,12</span> | <span style="color:red">16.4990</span> | <span style="color:red">1.308387</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Optymalizacja S2A-L2 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">1344</span> | <span style="color:red">9 757,00</span> | <span style="color:red">18.8459</span> | <span style="color:red">1.363326</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">1450</span> | <span style="color:red">5 024,51</span> | <span style="color:red">13.1032</span> | <span style="color:red">1.161779</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">1074</span> | <span style="color:red">10 942,92</span> | <span style="color:red">26.2634</span> | <span style="color:red">1.545807</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">1074</span> | <span style="color:red">10 942,92</span> | <span style="color:red">26.2634</span> | <span style="color:red">1.545807</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">1288</span> | <span style="color:red">7 480,89</span> | <span style="color:red">25.0146</span> | <span style="color:red">1.269962</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">1404</span> | <span style="color:red">5 644,11</span> | <span style="color:red">22.3600</span> | <span style="color:red">1.179726</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">1294</span> | <span style="color:red">5 899,50</span> | <span style="color:red">30.2452</span> | <span style="color:red">1.201195</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Optymalizacja S2A-L3 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">1432</span> | <span style="color:red">12 374,50</span> | <span style="color:red">19.6854</span> | <span style="color:red">1.433350</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">1246</span> | <span style="color:red">15 361,25</span> | <span style="color:red">30.1231</span> | <span style="color:red">1.682957</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">1246</span> | <span style="color:red">15 361,25</span> | <span style="color:red">30.1231</span> | <span style="color:red">1.682957</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">1462</span> | <span style="color:red">5 123,06</span> | <span style="color:red">14.2339</span> | <span style="color:red">1.166814</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">1392</span> | <span style="color:red">10 052,64</span> | <span style="color:red">25.6694</span> | <span style="color:red">1.335589</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">1466</span> | <span style="color:red">6 730,18</span> | <span style="color:red">22.8970</span> | <span style="color:red">1.208450</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">1366</span> | <span style="color:red">8 704,58</span> | <span style="color:red">30.5910</span> | <span style="color:red">1.282849</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Optymalizacja S2A-L4 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">1458</span> | <span style="color:red">13 767,16</span> | <span style="color:red">19.9658</span> | <span style="color:red">1.481793</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">1462</span> | <span style="color:red">5 123,06</span> | <span style="color:red">14.2339</span> | <span style="color:red">1.166814</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">1468</span> | <span style="color:red">12 498,45</span> | <span style="color:red">24.9741</span> | <span style="color:red">1.414031</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">1456</span> | <span style="color:red">17 038,79</span> | <span style="color:red">36.2895</span> | <span style="color:red">1.638164</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">1468</span> | <span style="color:red">11 264,68</span> | <span style="color:red">29.8445</span> | <span style="color:red">1.358199</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">1470</span> | <span style="color:red">6 669,29</span> | <span style="color:red">22.9010</span> | <span style="color:red">1.206870</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">1468</span> | <span style="color:red">9 967,65</span> | <span style="color:red">34.9646</span> | <span style="color:red">1.304762</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

<span style="color:red">Brak ZGODNYCH backtestów: nie ma czego zestawić.</span>

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.


## Szczegóły kontroli

### S2A-L0: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `bf887803-23ea-4ff5-8692-d9ff185337c8`, job `f9d2f4264ddf456f84334268216831ed`, run `f21b952bca0c479f8553ab663cfc47fc`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### S2A-L1: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `50811d55-6a02-4d95-96c4-4218ac61fb62`, job `b53d86b4f28e40d3a2ffa7986aae0383`, run `0ca37b6277c44539a1291837a354a9ba`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### S2A-L2: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `c35d2fc8-4d72-4ccd-9eae-d249dc5ab4bd`, job `379bf3039e744bfc8e91239ad28833eb`, run `dcd7ff8f888b4dc8bde7d661208d4a7e`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### S2A-L3: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `0590153b-f51a-49e6-9783-b0fe27640e8a`, job `a5f8cbbdda864e68a4dd5f0c0035eb63`, run `7f1b2a37b4d6438d98db647c2d6ed491`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### S2A-L4: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `5f7f4a78-e9d6-4693-a2b6-0510c1820fb9`, job `57a9b28b8fd6499a9f5673bd4717c6c3`, run `ddc4805fae214c899ad1459708b47c06`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)
