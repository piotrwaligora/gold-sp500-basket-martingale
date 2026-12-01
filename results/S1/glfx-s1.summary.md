# Zestawienie zamówienia `glfx-s1`

Wygenerowano 2026-12-01 15:39. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `097c018`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 1/2 przebiegów ZGODNYCH.** <span style="color:red">Niezgodne lub niepotwierdzone: S1-map (nie wchodzą do wniosków).</span>

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S1-map | optimization | 2013-10-16 – 2014-12-31 | brak | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">0 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S1-BH | backtest | 2013-10-16 – 2014-12-31 | `394d7ebc` / `ae5ff3c2` | ZGODNE | 2 | 180,47 | 180,41 | 117,81 | 117,88 | 223,03 (2.18%) | −0,06 (profil tickmill_eu_raw) | −62,60 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `bh`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | S1-BH | częściowo | niepełny | 0 | 0,00 | −0,03 | −0,03 | −0,03 |
| 2014 | S1-BH | tak | tak | 2 | 180,47 | 180,44 | 117,84 | 117,91 |

**Poza okresem optymalizacji: 0 lat.** Na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.
W okresie optymalizacji (nie do oceny): 2 lat; na plusie: spread: 1/2; spread + prowizja: 1/2; spread + prowizja + swap testera: 1/2; spread + prowizja + finansowanie historyczne: 1/2.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- S1-BH: [saldo](png/S1-BH/aifactory-7628248fd94749f28b42cb3b81aafd17.png), [histogram](png/S1-BH/aifactory-7628248fd94749f28b42cb3b81aafd17-hst.png), [MFE/MAE](png/S1-BH/aifactory-7628248fd94749f28b42cb3b81aafd17-mfemae.png), [czas trzymania](png/S1-BH/aifactory-7628248fd94749f28b42cb3b81aafd17-holding.png)

## Szczegóły kontroli

### S1-map: <span style="color:red">**NIEPOTWIERDZONE**</span>

- <span style="color:red">NIEPOTWIERDZONE: brak zadania Factory dla tego przebiegu (--task)</span>

### S1-BH: ZGODNE

- task `394d7ebc-6e8e-4676-81a5-80b6a0e045f9`, job `ae5ff3c229d34c59ae5dada978d7381b`, run `7628248fd94749f28b42cb3b81aafd17`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 2 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −62,53 zamiast swapu testera −62,60
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
