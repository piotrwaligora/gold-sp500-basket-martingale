# Zestawienie zamówienia `glfx-st3-y2026`

Wygenerowano 2026-12-04 22:24. EA `MQL5/Experts/GreenLabFx_MonthlyPurchase.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `ad01292`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 2000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 0/1 przebiegów ZGODNYCH.** <span style="color:red">Niezgodne lub niepotwierdzone: Y2026-map (nie wchodzą do wniosków).</span>

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Y2026-map | optimization | 2026-01-01 – 2026-10-09 | `a1fb70b0` / `d11e8791` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">4 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Optymalizacja Y2026-map (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpLeverageStep | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">1</span> | <span style="color:red">1</span> | <span style="color:red">10</span> | <span style="color:red">391,78</span> | <span style="color:red">9.0066</span> | <span style="color:red">93.838863</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">0</span> | <span style="color:red">0</span> | <span style="color:red">9</span> | <span style="color:red">150,96</span> | <span style="color:red">2.8222</span> | <span style="color:red">87.262857</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">2</span> | <span style="color:red">2</span> | <span style="color:red">10</span> | <span style="color:red">−81,06</span> | <span style="color:red">22.5024</span> | <span style="color:red">0.851577</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">3</span> | <span style="color:red">3</span> | <span style="color:red">11</span> | <span style="color:red">−81,63</span> | <span style="color:red">38.1859</span> | <span style="color:red">0.904311</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

<span style="color:red">Brak ZGODNYCH backtestów: nie ma czego zestawić.</span>

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.


## Szczegóły kontroli

### Y2026-map: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `a1fb70b0-6595-47a6-8e76-afbf4bd81a67`, job `d11e879115b445d59de04cf518c36d6f`, run `737e9889428947f587c7d55f9eb05e5e`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)
