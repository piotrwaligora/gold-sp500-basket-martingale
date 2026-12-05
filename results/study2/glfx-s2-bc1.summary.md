# Zestawienie zamówienia `glfx-s2-bc1`

Wygenerowano 2026-12-05 20:15. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `449346e`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 7/7 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S2C1-A | backtest | 2015-01-01 – 2015-12-31 | `563453d3` / `94a04d3f` | ZGODNE | 62 | −397,28 | −399,56 | −476,28 | −476,39 | 683,21 (6.74%) | −2,28 (profil tickmill_eu_raw) | −76,72 |
| S2C1-B | backtest | 2015-01-01 – 2015-12-31 | `f3e3738f` / `94cae6a3` | ZGODNE | 32 | −240,30 | −241,50 | −342,78 | −342,68 | 579,57 (5.71%) | −1,20 (profil tickmill_eu_raw) | −101,28 |
| S2C1-C | backtest | 2015-01-01 – 2015-12-31 | `ffb42e1c` / `7f1d95a0` | ZGODNE | 84 | 141,90 | 138,96 | 57,11 | 57,14 | 348,34 (3.44%) | −2,94 (profil tickmill_eu_raw) | −81,85 |
| S2C1-D | backtest | 2015-01-01 – 2015-12-31 | `1694183f` / `63aa5082` | ZGODNE | 22 | 29,08 | 28,42 | −51,50 | −51,35 | 478,43 (4.73%) | −0,66 (profil tickmill_eu_raw) | −79,92 |
| S2C1-E | backtest | 2015-01-01 – 2015-12-31 | `6a7a3ca3` / `36ec1cd5` | ZGODNE | 30 | 78,32 | 77,36 | −3,83 | −3,71 | 505,26 (4.99%) | −0,96 (profil tickmill_eu_raw) | −81,19 |
| S2C1-F | backtest | 2015-01-01 – 2015-12-31 | `7abe8faa` / `a9df8215` | ZGODNE | 22 | 79,91 | 79,25 | 4,25 | 4,36 | 389,03 (3.84%) | −0,66 (profil tickmill_eu_raw) | −75,00 |
| S2C1-G | backtest | 2015-01-01 – 2015-12-31 | `0edb2275` / `6e28e44d` | ZGODNE | 28 | 39,89 | 39,05 | −38,70 | −38,59 | 460,18 (4.55%) | −0,84 (profil tickmill_eu_raw) | −77,75 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `AL1C5`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2015 | S2C1-A | — | tak | 62 | −397,28 | −399,56 | −476,28 | −476,39 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 0/1; spread + prowizja: 0/1; spread + prowizja + swap testera: 0/1; spread + prowizja + finansowanie historyczne: 0/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `BL1C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2015 | S2C1-B | — | tak | 32 | −240,30 | −241,50 | −342,78 | −342,68 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 0/1; spread + prowizja: 0/1; spread + prowizja + swap testera: 0/1; spread + prowizja + finansowanie historyczne: 0/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `CL2C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2015 | S2C1-C | — | tak | 84 | 141,90 | 138,96 | 57,11 | 57,14 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 1/1; spread + prowizja + finansowanie historyczne: 1/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `DL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2015 | S2C1-D | — | tak | 22 | 29,08 | 28,42 | −51,50 | −51,35 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 0/1; spread + prowizja + finansowanie historyczne: 0/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `EL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2015 | S2C1-E | — | tak | 30 | 78,32 | 77,36 | −3,83 | −3,71 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 0/1; spread + prowizja + finansowanie historyczne: 0/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `FL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2015 | S2C1-F | — | tak | 22 | 79,91 | 79,25 | 4,25 | 4,36 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 1/1; spread + prowizja + finansowanie historyczne: 1/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `GL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2015 | S2C1-G | — | tak | 28 | 39,89 | 39,05 | −38,70 | −38,59 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 0/1; spread + prowizja + finansowanie historyczne: 0/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- S2C1-A: [saldo](png/S2C1-A/aifactory-6dc761314e6d4909909d8d989721d820.png), [histogram](png/S2C1-A/aifactory-6dc761314e6d4909909d8d989721d820-hst.png), [MFE/MAE](png/S2C1-A/aifactory-6dc761314e6d4909909d8d989721d820-mfemae.png), [czas trzymania](png/S2C1-A/aifactory-6dc761314e6d4909909d8d989721d820-holding.png)
- S2C1-B: [saldo](png/S2C1-B/aifactory-57189642d10f4e3b8327549fa8aadbdf.png), [histogram](png/S2C1-B/aifactory-57189642d10f4e3b8327549fa8aadbdf-hst.png), [MFE/MAE](png/S2C1-B/aifactory-57189642d10f4e3b8327549fa8aadbdf-mfemae.png), [czas trzymania](png/S2C1-B/aifactory-57189642d10f4e3b8327549fa8aadbdf-holding.png)
- S2C1-C: [saldo](png/S2C1-C/aifactory-bbc0ea84f02141dd9d6b53243a0e9da2.png), [histogram](png/S2C1-C/aifactory-bbc0ea84f02141dd9d6b53243a0e9da2-hst.png), [MFE/MAE](png/S2C1-C/aifactory-bbc0ea84f02141dd9d6b53243a0e9da2-mfemae.png), [czas trzymania](png/S2C1-C/aifactory-bbc0ea84f02141dd9d6b53243a0e9da2-holding.png)
- S2C1-D: [saldo](png/S2C1-D/aifactory-6e7fa15765754bf4bd08007322c93172.png), [histogram](png/S2C1-D/aifactory-6e7fa15765754bf4bd08007322c93172-hst.png), [MFE/MAE](png/S2C1-D/aifactory-6e7fa15765754bf4bd08007322c93172-mfemae.png), [czas trzymania](png/S2C1-D/aifactory-6e7fa15765754bf4bd08007322c93172-holding.png)
- S2C1-E: [saldo](png/S2C1-E/aifactory-2856bc1a92fc4a36ae36c935d125c90a.png), [histogram](png/S2C1-E/aifactory-2856bc1a92fc4a36ae36c935d125c90a-hst.png), [MFE/MAE](png/S2C1-E/aifactory-2856bc1a92fc4a36ae36c935d125c90a-mfemae.png), [czas trzymania](png/S2C1-E/aifactory-2856bc1a92fc4a36ae36c935d125c90a-holding.png)
- S2C1-F: [saldo](png/S2C1-F/aifactory-b5a5340c4bc34792b05e9375352de9f5.png), [histogram](png/S2C1-F/aifactory-b5a5340c4bc34792b05e9375352de9f5-hst.png), [MFE/MAE](png/S2C1-F/aifactory-b5a5340c4bc34792b05e9375352de9f5-mfemae.png), [czas trzymania](png/S2C1-F/aifactory-b5a5340c4bc34792b05e9375352de9f5-holding.png)
- S2C1-G: [saldo](png/S2C1-G/aifactory-4d2f9a97d6454aa19da2b9b75e274714.png), [histogram](png/S2C1-G/aifactory-4d2f9a97d6454aa19da2b9b75e274714-hst.png), [MFE/MAE](png/S2C1-G/aifactory-4d2f9a97d6454aa19da2b9b75e274714-mfemae.png), [czas trzymania](png/S2C1-G/aifactory-4d2f9a97d6454aa19da2b9b75e274714-holding.png)

## Szczegóły kontroli

### S2C1-A: ZGODNE

- task `563453d3-c71b-4e53-b1cb-90f7a5aa2f3a`, job `94a04d3f63d945b0a1d6300d191d7008`, run `6dc761314e6d4909909d8d989721d820`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 62 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −76,83 zamiast swapu testera −76,72
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2C1-B: ZGODNE

- task `f3e3738f-fca1-4118-8587-385341a2eee4`, job `94cae6a3275c41b0b3d13a89a4b7ac78`, run `57189642d10f4e3b8327549fa8aadbdf`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 32 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −101,18 zamiast swapu testera −101,28
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2C1-C: ZGODNE

- task `ffb42e1c-e075-4e3a-8505-320ba5dd3a14`, job `7f1d95a01cf44ce8bc27dbbacb57cf51`, run `bbc0ea84f02141dd9d6b53243a0e9da2`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 84 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −81,82 zamiast swapu testera −81,85
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2C1-D: ZGODNE

- task `1694183f-4908-4b48-b88c-18a045c58c8f`, job `63aa5082090e4876b4eb76cb5b7773c8`, run `6e7fa15765754bf4bd08007322c93172`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 22 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −79,77 zamiast swapu testera −79,92
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2C1-E: ZGODNE

- task `6a7a3ca3-d3c5-488e-adcb-2da2dec0a639`, job `36ec1cd5cfae47dfada06c5cc52cccbb`, run `2856bc1a92fc4a36ae36c935d125c90a`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 30 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −81,07 zamiast swapu testera −81,19
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2C1-F: ZGODNE

- task `7abe8faa-3c72-4de1-ac21-2ff66fd96cbd`, job `a9df8215fd5f443f99be2b44a3660b7e`, run `b5a5340c4bc34792b05e9375352de9f5`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 22 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −74,89 zamiast swapu testera −75,00
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2C1-G: ZGODNE

- task `0edb2275-4f58-4449-80e5-6463a0f0f3c5`, job `6e28e44d1b264d59b2ea9f7ab9f3afda`, run `4d2f9a97d6454aa19da2b9b75e274714`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 28 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −77,64 zamiast swapu testera −77,75
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
