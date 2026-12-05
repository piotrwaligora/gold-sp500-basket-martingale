# Zestawienie zamówienia `glfx-s2-map-g`

Wygenerowano 2026-12-05 18:24. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `449346e`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 0/5 przebiegów ZGODNYCH.** <span style="color:red">Niezgodne lub niepotwierdzone: S2G-L0, S2G-L1, S2G-L2, S2G-L3, S2G-L4 (nie wchodzą do wniosków).</span>

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S2G-L0 | optimization | 2013-10-16 – 2026-10-09 | `8a7b34ad` / `ee953c0c` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2G-L1 | optimization | 2013-10-16 – 2026-10-09 | `426cb7d1` / `78704da2` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2G-L2 | optimization | 2013-10-16 – 2026-10-09 | `717af8ef` / `50af59f0` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2G-L3 | optimization | 2013-10-16 – 2026-10-09 | `3a95e97a` / `11d6afae` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2G-L4 | optimization | 2013-10-16 – 2026-10-09 | `376f116c` / `72692abc` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">7 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Optymalizacja S2G-L0 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">758</span> | <span style="color:red">9 981,34</span> | <span style="color:red">14.8031</span> | <span style="color:red">1.852522</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">758</span> | <span style="color:red">9 981,34</span> | <span style="color:red">14.8031</span> | <span style="color:red">1.852522</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">758</span> | <span style="color:red">9 981,34</span> | <span style="color:red">14.8031</span> | <span style="color:red">1.852522</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">758</span> | <span style="color:red">9 981,34</span> | <span style="color:red">14.8031</span> | <span style="color:red">1.852522</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">956</span> | <span style="color:red">6 280,09</span> | <span style="color:red">11.2295</span> | <span style="color:red">1.373663</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">860</span> | <span style="color:red">5 442,11</span> | <span style="color:red">17.9854</span> | <span style="color:red">1.323712</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">886</span> | <span style="color:red">5 366,97</span> | <span style="color:red">18.5767</span> | <span style="color:red">1.318539</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Optymalizacja S2G-L1 (complete, kryterium custom)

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

## Optymalizacja S2G-L2 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">696</span> | <span style="color:red">9 249,65</span> | <span style="color:red">14.9510</span> | <span style="color:red">1.907501</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">696</span> | <span style="color:red">9 249,65</span> | <span style="color:red">14.9510</span> | <span style="color:red">1.907501</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">696</span> | <span style="color:red">9 249,65</span> | <span style="color:red">14.9510</span> | <span style="color:red">1.907501</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">696</span> | <span style="color:red">9 249,65</span> | <span style="color:red">14.9510</span> | <span style="color:red">1.907501</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">956</span> | <span style="color:red">6 280,09</span> | <span style="color:red">11.2295</span> | <span style="color:red">1.373663</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">790</span> | <span style="color:red">6 247,76</span> | <span style="color:red">18.0413</span> | <span style="color:red">1.415956</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">876</span> | <span style="color:red">5 388,30</span> | <span style="color:red">18.6211</span> | <span style="color:red">1.324478</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Optymalizacja S2G-L3 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">722</span> | <span style="color:red">9 652,12</span> | <span style="color:red">15.0543</span> | <span style="color:red">1.869755</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">722</span> | <span style="color:red">9 652,12</span> | <span style="color:red">15.0543</span> | <span style="color:red">1.869755</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">722</span> | <span style="color:red">9 652,12</span> | <span style="color:red">15.0543</span> | <span style="color:red">1.869755</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">722</span> | <span style="color:red">9 652,12</span> | <span style="color:red">15.0543</span> | <span style="color:red">1.869755</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">956</span> | <span style="color:red">6 280,09</span> | <span style="color:red">11.2295</span> | <span style="color:red">1.373663</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">856</span> | <span style="color:red">5 475,64</span> | <span style="color:red">17.9859</span> | <span style="color:red">1.326609</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">886</span> | <span style="color:red">5 366,97</span> | <span style="color:red">18.5767</span> | <span style="color:red">1.318539</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Optymalizacja S2G-L4 (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpBasketCutPct | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">6</span> | <span style="color:red">30</span> | <span style="color:red">758</span> | <span style="color:red">9 981,34</span> | <span style="color:red">14.8031</span> | <span style="color:red">1.852522</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">5</span> | <span style="color:red">25</span> | <span style="color:red">758</span> | <span style="color:red">9 981,34</span> | <span style="color:red">14.8031</span> | <span style="color:red">1.852522</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">4</span> | <span style="color:red">20</span> | <span style="color:red">758</span> | <span style="color:red">9 981,34</span> | <span style="color:red">14.8031</span> | <span style="color:red">1.852522</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">758</span> | <span style="color:red">9 981,34</span> | <span style="color:red">14.8031</span> | <span style="color:red">1.852522</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">956</span> | <span style="color:red">6 280,09</span> | <span style="color:red">11.2295</span> | <span style="color:red">1.373663</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">3</span> | <span style="color:red">15</span> | <span style="color:red">860</span> | <span style="color:red">5 442,11</span> | <span style="color:red">17.9854</span> | <span style="color:red">1.323712</span> | <span style="color:red">—</span> |
| <span style="color:red">7</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">886</span> | <span style="color:red">5 366,97</span> | <span style="color:red">18.5767</span> | <span style="color:red">1.318539</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

<span style="color:red">Brak ZGODNYCH backtestów: nie ma czego zestawić.</span>

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.


## Szczegóły kontroli

### S2G-L0: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `8a7b34ad-e5e1-46be-b309-58e1481c7df7`, job `ee953c0ca8d44cc1a0d6549dff1a06a1`, run `b781c31f1e6c476b98ad55add85601a0`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### S2G-L1: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `426cb7d1-0bc3-4b4b-bbab-8c11fa3bfcea`, job `78704da235be4eb09b169bd5b5da348a`, run `cf42789b1d0b42d3be4c8aa78ac90a94`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### S2G-L2: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `717af8ef-b2ed-4096-b99b-74ed4daa0976`, job `50af59f092a74358a0d913e5c81733ba`, run `6e95b37d2c6143c081a7ea4b553a10c0`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### S2G-L3: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `3a95e97a-ded4-40c9-b88c-09c1771b4934`, job `11d6afae2f7e4ea6ad2f833bdf9e3e90`, run `2dd29a8d02c24beaa81cae72c14b88f8`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### S2G-L4: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `376f116c-591e-4734-8d14-f59b158057ef`, job `72692abca9654be5be4fe84c103ad0bd`, run `cc646537c08c4271832b2dff65912f59`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)
