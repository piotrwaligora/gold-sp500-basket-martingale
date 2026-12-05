# Zestawienie zamówienia `glfx-s2-bc4cut`

Wygenerowano 2026-12-05 21:06. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `4eccbda`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 2/2 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S2C4CUT-B | backtest | 2026-01-01 – 2026-10-09 | `71308ffa` / `4a42f1b3` | ZGODNE | 200 | 1 043,46 | 1 036,20 | 403,59 | 405,23 | 4 126,30 (33.26%) | −7,26 (profil tickmill_eu_raw) | −632,61 |
| S2C4CUT-C | backtest | 2026-01-01 – 2026-10-09 | `209d02fc` / `6288e866` | ZGODNE | 244 | 1 186,15 | 1 177,81 | 559,01 | 560,57 | 4 189,37 (34.34%) | −8,34 (profil tickmill_eu_raw) | −618,80 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `BL1C30`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2026 | S2C4CUT-B | — | niepełny | 200 | 1 043,46 | 1 036,20 | 403,59 | 405,23 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 1/1; spread + prowizja + finansowanie historyczne: 1/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `CL2C30`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2026 | S2C4CUT-C | — | niepełny | 244 | 1 186,15 | 1 177,81 | 559,01 | 560,57 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 1/1; spread + prowizja + finansowanie historyczne: 1/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- S2C4CUT-B: [saldo](png/S2C4CUT-B/aifactory-dc4f2a6428ff492ba101e28390d09cd3.png), [histogram](png/S2C4CUT-B/aifactory-dc4f2a6428ff492ba101e28390d09cd3-hst.png), [MFE/MAE](png/S2C4CUT-B/aifactory-dc4f2a6428ff492ba101e28390d09cd3-mfemae.png), [czas trzymania](png/S2C4CUT-B/aifactory-dc4f2a6428ff492ba101e28390d09cd3-holding.png)
- S2C4CUT-C: [saldo](png/S2C4CUT-C/aifactory-c735113435a644ef8ff583782f40e70c.png), [histogram](png/S2C4CUT-C/aifactory-c735113435a644ef8ff583782f40e70c-hst.png), [MFE/MAE](png/S2C4CUT-C/aifactory-c735113435a644ef8ff583782f40e70c-mfemae.png), [czas trzymania](png/S2C4CUT-C/aifactory-c735113435a644ef8ff583782f40e70c-holding.png)

## Szczegóły kontroli

### S2C4CUT-B: ZGODNE

- task `71308ffa-7539-4376-b7bc-f92a18fcea97`, job `4a42f1b348954d35830fc122b301ba09`, run `dc4f2a6428ff492ba101e28390d09cd3`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 200 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −630,97 zamiast swapu testera −632,61
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2C4CUT-C: ZGODNE

- task `209d02fc-d53d-44eb-a5d1-2f76209cf4d8`, job `6288e86663684ab196dad46704bfa8a3`, run `c735113435a644ef8ff583782f40e70c`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 244 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −617,24 zamiast swapu testera −618,80
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
