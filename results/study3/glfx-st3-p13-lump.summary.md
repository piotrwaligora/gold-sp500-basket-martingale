# Zestawienie zamówienia `glfx-st3-p13-lump`

Wygenerowano 2026-12-04 22:24. EA `MQL5/Experts/GreenLabFx_MonthlyPurchase.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `20dee93`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 0/4 przebiegów ZGODNYCH.** <span style="color:red">Niezgodne lub niepotwierdzone: P13-LUMP-map, P13-LUMP-gold, P13-LUMP-index, P13-LUMP-both (nie wchodzą do wniosków).</span>

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| P13-LUMP-map | optimization | 2013-10-16 – 2026-10-09 | `eb5f1419` / `1d39e661` | <span style="color:red">**NIEZGODNE**</span> | <span style="color:red">6 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| P13-LUMP-gold | backtest | 2013-10-16 – 2026-10-09 | `9d268cec` / `6e77d90c` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">1</span> | <span style="color:red">20 345,45</span> | <span style="color:red">20 345,03</span> | <span style="color:red">15 418,82</span> | <span style="color:red">15 413,34</span> | <span style="color:red">11 924,08 (33.25%)</span> | <span style="color:red">−0,42 (profil tickmill_eu_raw)</span> | <span style="color:red">−4 926,21</span> |
| P13-LUMP-index | backtest | 2013-10-16 – 2026-10-09 | `3a855fcd` / `d3264f29` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">1</span> | <span style="color:red">35 713,64</span> | <span style="color:red">35 713,64</span> | <span style="color:red">22 862,55</span> | <span style="color:red">22 853,60</span> | <span style="color:red">8 656,18 (38.70%)</span> | <span style="color:red">0,00 (profil tickmill_eu_raw)</span> | <span style="color:red">−12 851,09</span> |
| P13-LUMP-both | backtest | 2013-10-16 – 2026-10-09 | `a7048488` / `c5f932cd` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">2</span> | <span style="color:red">26 574,83</span> | <span style="color:red">26 574,65</span> | <span style="color:red">18 037,79</span> | <span style="color:red">18 030,97</span> | <span style="color:red">6 257,53 (20.25%)</span> | <span style="color:red">−0,18 (profil tickmill_eu_raw)</span> | <span style="color:red">−8 536,86</span> |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Optymalizacja P13-LUMP-map (complete, kryterium custom)

Natywna optymalizacja daje tylko tabelę przebiegów, bez listy transakcji. Kolumna to **wynik netto MT5**: z kosztami, które MT5 naliczył w danym przebiegu (spread z danych, a także swap i prowizja, jeśli tester je naliczył; XML ich nie rozdziela). To **nie** jest żaden z trzech wariantów kosztów: te liczymy tylko z listy transakcji backtestu (RUN wybranego przebiegu).

**Z plików samej optymalizacji** (XML, tester.ini, log testera, evidence): tryb optymalizacji, pełna siatka zakresów (tryb pełny), parametry stałe, depozyt, dźwignia, symbol wykresu. **Tylko przez RUN** (osobny backtest tego samego przebiegu, zgodny co do centa): model tików i załadowanie symboli dodatkowych, bo log optymalizacji Factory nie zawiera linii agentów; RUN potwierdza je dla swojego przebiegu (pośrednio dla parametrów stałych), a nie dla każdego przebiegu optymalizacji. <span style="color:red">Brak ZGODNEGO RUN-u: nic nie jest potwierdzone przez RUN.</span>

| Ranking MT5 | Przebieg | InpAsset | InpLeverageStep | Transakcje | wynik netto MT5 | DD equity % | PF | Potwierdzone przez RUN (ZGODNY, co do centa) |
|---|---|---|---|---|---|---|---|---|
| <span style="color:red">1</span> | <span style="color:red">16</span> | <span style="color:red">1</span> | <span style="color:red">5</span> | <span style="color:red">1</span> | <span style="color:red">−5 003,72</span> | <span style="color:red">88.9488</span> | <span style="color:red">0</span> | <span style="color:red">—</span> |
| <span style="color:red">2</span> | <span style="color:red">17</span> | <span style="color:red">2</span> | <span style="color:red">5</span> | <span style="color:red">2</span> | <span style="color:red">−5 048,17</span> | <span style="color:red">79.6640</span> | <span style="color:red">0.746222</span> | <span style="color:red">—</span> |
| <span style="color:red">3</span> | <span style="color:red">14</span> | <span style="color:red">2</span> | <span style="color:red">4</span> | <span style="color:red">2</span> | <span style="color:red">−7 552,32</span> | <span style="color:red">85.7397</span> | <span style="color:red">0.048619</span> | <span style="color:red">—</span> |
| <span style="color:red">4</span> | <span style="color:red">15</span> | <span style="color:red">0</span> | <span style="color:red">5</span> | <span style="color:red">1</span> | <span style="color:red">−5 348,74</span> | <span style="color:red">78.7058</span> | <span style="color:red">0</span> | <span style="color:red">—</span> |
| <span style="color:red">5</span> | <span style="color:red">12</span> | <span style="color:red">0</span> | <span style="color:red">4</span> | <span style="color:red">1</span> | <span style="color:red">−7 562,55</span> | <span style="color:red">84.6539</span> | <span style="color:red">0</span> | <span style="color:red">—</span> |
| <span style="color:red">6</span> | <span style="color:red">13</span> | <span style="color:red">1</span> | <span style="color:red">4</span> | <span style="color:red">1</span> | <span style="color:red">−11 555,84</span> | <span style="color:red">102.2457</span> | <span style="color:red">0</span> | <span style="color:red">—</span> |

<span style="color:red">Brak potwierdzonego RUN-u zwycięzcy (pierwszy w rankingu MT5): PROTOCOL.md wymaga go dla każdej optymalizacji.</span>

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

<span style="color:red">Brak ZGODNYCH backtestów: nie ma czego zestawić.</span>

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- P13-LUMP-gold: <span style="color:red">brak (przebieg niezgodny lub niepotwierdzony)</span>
- P13-LUMP-index: <span style="color:red">brak (przebieg niezgodny lub niepotwierdzony)</span>
- P13-LUMP-both: <span style="color:red">brak (przebieg niezgodny lub niepotwierdzony)</span>

## Szczegóły kontroli

### P13-LUMP-map: <span style="color:red">**NIEZGODNE**</span>

- task `eb5f1419-196d-4942-8dad-6c093c987032`, job `1d39e66188434dda8f1ea187717f22c5`, run `af59b9027df24dcb81aa26138b34a877`, COMPLETED / PASSED
- <span style="color:red">NIEZGODNE: wyniki: brak 12 punktów siatki zamówienia, np. InpAsset=0, InpLeverageStep=0; InpAsset=0, InpLeverageStep=1; InpAsset=0, InpLeverageStep=2; InpAsset=0, InpLeverageStep=3; InpAsset=1, InpLeverageStep=0</span>
- <span style="color:red">NIEPOTWIERDZONE: symbole USA_500_Index_2: log optymalizacji nie zawiera linii agentów (Factory ich nie zapisuje), a żaden ZGODNY RUN tego samego przebiegu nie pokazuje ich załadowania</span>
- model tików: log optymalizacji go nie pokazuje (linie agentów), jest tylko tester.ini Model=4; brak ZGODNEGO RUN-u tego samego przebiegu, więc model nie jest potwierdzony w żadnym logu (ograniczenie Factory, nie zmienia statusu)

### P13-LUMP-gold: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `9d268cec-6a4f-45e8-bff6-8b46ae0c1efc`, job `6e77d90c082449039836950746b86119`, run `80d0231440cd47a28be5cfd1ed9bf1cc`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: porównanie z optymalizacją P13-LUMP-map: optymalizacja niepotwierdzona</span>
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 1 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −4 931,69 zamiast swapu testera −4 926,21

### P13-LUMP-index: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `3a855fcd-95f9-4a83-a5a2-fb17722f9342`, job `d3264f2955374b1993fe53097ffc785a`, run `0cbc32c5d3854012acb424abf2bd5a64`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: porównanie z optymalizacją P13-LUMP-map: optymalizacja niepotwierdzona</span>
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- finansowanie historyczne: 1 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −12 860,04 zamiast swapu testera −12 851,09

### P13-LUMP-both: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `a7048488-dad1-4a4d-a6ba-767dc7f49bea`, job `c5f932cd347140f494962701232c456f`, run `85c9b3a2400a45ee99d3e9f07ea9e7d4`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: porównanie z optymalizacją P13-LUMP-map: optymalizacja niepotwierdzona</span>
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 2 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −8 543,68 zamiast swapu testera −8 536,86
