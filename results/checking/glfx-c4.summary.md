# Zestawienie zamówienia `glfx-c4`

Wygenerowano 2026-12-03 14:50. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `6a19083`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 4/4 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| C4-BH | backtest | 2026-01-01 – 2026-10-09 | `d32e310a` / `5f1ab1b6` | ZGODNE | 2 | 439,73 | 439,67 | 56,19 | 56,69 | 1 902,25 (16.81%) | −0,06 (profil tickmill_eu_raw) | −383,48 |
| C4-A | backtest | 2026-01-01 – 2026-10-09 | `5ae07d91` / `6524c01a` | ZGODNE | 104 | −6 715,65 | −6 720,03 | −6 916,74 | −6 916,04 | 9 625,74 (75.71%) | −4,38 (profil tickmill_eu_raw) | −196,71 |
| C4-B | backtest | 2026-01-01 – 2026-10-09 | `7938eff6` / `2010b585` | ZGODNE | 226 | 5 164,83 | 5 155,65 | 4 320,86 | 4 321,99 | 9 698,03 (77.01%) | −9,18 (profil tickmill_eu_raw) | −834,79 |
| C4-C | backtest | 2026-01-01 – 2026-10-09 | `dfdffd3e` / `5597ce57` | ZGODNE | 244 | 4 732,38 | 4 723,68 | 4 103,52 | 4 105,08 | 6 279,69 (51.47%) | −8,70 (profil tickmill_eu_raw) | −620,16 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `bh`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2026 | C4-BH | — | niepełny | 2 | 439,73 | 439,67 | 56,19 | 56,69 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 1/1; spread + prowizja + finansowanie historyczne: 1/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `A`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2026 | C4-A | — | niepełny | 104 | −6 715,65 | −6 720,03 | −6 916,74 | −6 916,04 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 0/1; spread + prowizja: 0/1; spread + prowizja + swap testera: 0/1; spread + prowizja + finansowanie historyczne: 0/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `B`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2026 | C4-B | — | niepełny | 226 | 5 164,83 | 5 155,65 | 4 320,86 | 4 321,99 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 1/1; spread + prowizja + finansowanie historyczne: 1/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `C`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2026 | C4-C | — | niepełny | 244 | 4 732,38 | 4 723,68 | 4 103,52 | 4 105,08 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 1/1; spread + prowizja + finansowanie historyczne: 1/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- C4-BH: [saldo](png/C4-BH/aifactory-1b0007fda8d5402daafc666329243953.png), [histogram](png/C4-BH/aifactory-1b0007fda8d5402daafc666329243953-hst.png), [MFE/MAE](png/C4-BH/aifactory-1b0007fda8d5402daafc666329243953-mfemae.png), [czas trzymania](png/C4-BH/aifactory-1b0007fda8d5402daafc666329243953-holding.png)
- C4-A: [saldo](png/C4-A/aifactory-2d679589702a47f98813a7ae694d4921.png), [histogram](png/C4-A/aifactory-2d679589702a47f98813a7ae694d4921-hst.png), [MFE/MAE](png/C4-A/aifactory-2d679589702a47f98813a7ae694d4921-mfemae.png), [czas trzymania](png/C4-A/aifactory-2d679589702a47f98813a7ae694d4921-holding.png)
- C4-B: [saldo](png/C4-B/aifactory-f23c2eafc89c42ad8bc55fdd19531d61.png), [histogram](png/C4-B/aifactory-f23c2eafc89c42ad8bc55fdd19531d61-hst.png), [MFE/MAE](png/C4-B/aifactory-f23c2eafc89c42ad8bc55fdd19531d61-mfemae.png), [czas trzymania](png/C4-B/aifactory-f23c2eafc89c42ad8bc55fdd19531d61-holding.png)
- C4-C: [saldo](png/C4-C/aifactory-56f12348e0524f899f7ed8f33d98f4b5.png), [histogram](png/C4-C/aifactory-56f12348e0524f899f7ed8f33d98f4b5-hst.png), [MFE/MAE](png/C4-C/aifactory-56f12348e0524f899f7ed8f33d98f4b5-mfemae.png), [czas trzymania](png/C4-C/aifactory-56f12348e0524f899f7ed8f33d98f4b5-holding.png)

## Szczegóły kontroli

### C4-BH: ZGODNE

- task `d32e310a-fb2e-4a25-bb27-0735d9cb60b4`, job `5f1ab1b654c6482bb6c84989497f8f45`, run `1b0007fda8d5402daafc666329243953`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 2 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −382,98 zamiast swapu testera −383,48
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### C4-A: ZGODNE

- task `5ae07d91-31a7-4c02-b089-6c6ada70b506`, job `6524c01a16544cf687dfb98a651518bd`, run `2d679589702a47f98813a7ae694d4921`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 104 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −196,01 zamiast swapu testera −196,71
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### C4-B: ZGODNE

- task `7938eff6-b4a6-451b-a2d0-983f2faacc21`, job `2010b5856cdc4604ac3ba735c9d1f45b`, run `f23c2eafc89c42ad8bc55fdd19531d61`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 226 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −833,66 zamiast swapu testera −834,79
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### C4-C: ZGODNE

- task `dfdffd3e-811f-4b4d-ae68-b7f9591ca8e8`, job `5597ce57801b45afb1e362189fdf79ac`, run `56f12348e0524f899f7ed8f33d98f4b5`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 244 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −618,60 zamiast swapu testera −620,16
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
