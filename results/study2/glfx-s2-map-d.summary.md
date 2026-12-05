# Zestawienie zamówienia `glfx-s2-map-d`

Wygenerowano 2026-12-05 11:05. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `449346e`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 0/5 przebiegów ZGODNYCH.** <span style="color:red">Niezgodne lub niepotwierdzone: S2D-L0, S2D-L1, S2D-L2, S2D-L3, S2D-L4 (nie wchodzą do wniosków).</span>

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S2D-L0 | optimization | 2013-10-16 – 2026-10-09 | `916ca433` / `f603b92b` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2D-L1 | optimization | 2013-10-16 – 2026-10-09 | `5c8fe0ba` / `560d9427` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2D-L2 | optimization | 2013-10-16 – 2026-10-09 | `79bfe993` / `b011ab85` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2D-L3 | optimization | 2013-10-16 – 2026-10-09 | `dd7e8856` / `200af90d` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2D-L4 | optimization | 2013-10-16 – 2026-10-09 | `ce7f7d1f` / `6eaa1987` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Optymalizacja S2D-L0 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">686</span> | <span style="color:red">10 846,17</span> | <span style="color:red">15.4184</span> | <span style="color:red">1.875883</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">686</span> | <span style="color:red">10 846,17</span> | <span style="color:red">15.4184</span> | <span style="color:red">1.875883</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">686</span> | <span style="color:red">10 846,17</span> | <span style="color:red">15.4184</span> | <span style="color:red">1.875883</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">686</span> | <span style="color:red">10 846,17</span> | <span style="color:red">15.4184</span> | <span style="color:red">1.875883</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">814</span> | <span style="color:red">5 891,34</span> | <span style="color:red">11.7705</span> | <span style="color:red">1.348646</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">700</span> | <span style="color:red">6 804,47</span> | <span style="color:red">18.2027</span> | <span style="color:red">1.435857</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">756</span> | <span style="color:red">3 982,30</span> | <span style="color:red">21.7704</span> | <span style="color:red">1.220583</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Optymalizacja S2D-L1 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">502</span> | <span style="color:red">8 038,16</span> | <span style="color:red">13.5407</span> | <span style="color:red">1.965605</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">502</span> | <span style="color:red">8 038,16</span> | <span style="color:red">13.5407</span> | <span style="color:red">1.965605</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">502</span> | <span style="color:red">8 038,16</span> | <span style="color:red">13.5407</span> | <span style="color:red">1.965605</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">502</span> | <span style="color:red">8 038,16</span> | <span style="color:red">13.5407</span> | <span style="color:red">1.965605</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">502</span> | <span style="color:red">8 038,16</span> | <span style="color:red">13.5407</span> | <span style="color:red">1.965605</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">788</span> | <span style="color:red">6 303,04</span> | <span style="color:red">11.9482</span> | <span style="color:red">1.390085</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">674</span> | <span style="color:red">5 735,78</span> | <span style="color:red">17.5165</span> | <span style="color:red">1.398514</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Optymalizacja S2D-L2 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">608</span> | <span style="color:red">9 996,71</span> | <span style="color:red">15.1057</span> | <span style="color:red">1.984704</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">608</span> | <span style="color:red">9 996,71</span> | <span style="color:red">15.1057</span> | <span style="color:red">1.984704</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">608</span> | <span style="color:red">9 996,71</span> | <span style="color:red">15.1057</span> | <span style="color:red">1.984704</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">608</span> | <span style="color:red">9 996,71</span> | <span style="color:red">15.1057</span> | <span style="color:red">1.984704</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">814</span> | <span style="color:red">5 891,34</span> | <span style="color:red">11.7705</span> | <span style="color:red">1.348646</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">670</span> | <span style="color:red">6 625,84</span> | <span style="color:red">18.6345</span> | <span style="color:red">1.450864</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">728</span> | <span style="color:red">6 203,21</span> | <span style="color:red">19.3277</span> | <span style="color:red">1.393385</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Optymalizacja S2D-L3 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">630</span> | <span style="color:red">10 253,41</span> | <span style="color:red">15.8902</span> | <span style="color:red">1.903644</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">630</span> | <span style="color:red">10 253,41</span> | <span style="color:red">15.8902</span> | <span style="color:red">1.903644</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">630</span> | <span style="color:red">10 253,41</span> | <span style="color:red">15.8902</span> | <span style="color:red">1.903644</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">630</span> | <span style="color:red">10 253,41</span> | <span style="color:red">15.8902</span> | <span style="color:red">1.903644</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">814</span> | <span style="color:red">5 891,34</span> | <span style="color:red">11.7705</span> | <span style="color:red">1.348646</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">704</span> | <span style="color:red">5 559,84</span> | <span style="color:red">18.4789</span> | <span style="color:red">1.342512</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">756</span> | <span style="color:red">3 982,30</span> | <span style="color:red">21.7704</span> | <span style="color:red">1.220583</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Optymalizacja S2D-L4 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">686</span> | <span style="color:red">10 846,17</span> | <span style="color:red">15.4184</span> | <span style="color:red">1.875883</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">686</span> | <span style="color:red">10 846,17</span> | <span style="color:red">15.4184</span> | <span style="color:red">1.875883</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">686</span> | <span style="color:red">10 846,17</span> | <span style="color:red">15.4184</span> | <span style="color:red">1.875883</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">686</span> | <span style="color:red">10 846,17</span> | <span style="color:red">15.4184</span> | <span style="color:red">1.875883</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">814</span> | <span style="color:red">5 891,34</span> | <span style="color:red">11.7705</span> | <span style="color:red">1.348646</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">700</span> | <span style="color:red">6 804,47</span> | <span style="color:red">18.2027</span> | <span style="color:red">1.435857</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">756</span> | <span style="color:red">3 982,30</span> | <span style="color:red">21.7704</span> | <span style="color:red">1.220583</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

<span style="color:red">Brak ZGODNYCH backtestów: nie ma czego zestawić.</span>

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.


## Szczegóły kontroli

### S2D-L0: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `916ca433-2bed-4a32-bbb8-baae9a2386ef`, job `f603b92b2a3646ba9d34b72396a46384`, run `ebc8b2f367c14d5fac9e5f190a2073ba`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### S2D-L1: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `5c8fe0ba-e2eb-48ea-988f-3c23dc5e4da8`, job `560d9427725a4b8db30eb7a772dd420d`, run `fb221a969c2949f1a1d25bd7b8933c2d`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### S2D-L2: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `79bfe993-16c7-48b4-bbc4-c10b1577bd65`, job `b011ab850704461d80e9b4575afa989a`, run `f58b1dd5eaf14d3dbc01b09eb09a74c9`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### S2D-L3: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `dd7e8856-7d6b-433d-8ded-3b8b856a865b`, job `200af90d7f2346f3a57cbb1dc4d00fec`, run `3e55a05effb84b6cacadeb667c01852d`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### S2D-L4: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `ce7f7d1f-852f-4863-a98a-e2e7c5fff63d`, job `6eaa1987444d4b579ca04a61e79e0410`, run `74524cf10d774b3e8e356bfc1d8e2371`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)
