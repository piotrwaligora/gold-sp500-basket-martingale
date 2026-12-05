# Zestawienie zamówienia `glfx-s2-bs1`

Wygenerowano 2026-12-05 20:15. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `449346e`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 7/7 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S2S1-A | backtest | 2013-10-16 – 2014-12-31 | `96629d40` / `018706b5` | ZGODNE | 90 | 585,42 | 582,06 | 515,70 | 515,75 | 176,65 (1.68%) | −3,36 (profil tickmill_eu_raw) | −66,36 |
| S2S1-B | backtest | 2013-10-16 – 2014-12-31 | `fd938c0f` / `7b304fa5` | ZGODNE | 86 | 575,62 | 572,50 | 487,45 | 487,54 | 339,15 (3.25%) | −3,12 (profil tickmill_eu_raw) | −85,05 |
| S2S1-C | backtest | 2013-10-16 – 2014-12-31 | `574e9370` / `d5953eb8` | ZGODNE | 98 | 512,51 | 509,21 | 437,42 | 437,47 | 429,46 (4.13%) | −3,30 (profil tickmill_eu_raw) | −71,79 |
| S2S1-D | backtest | 2013-10-16 – 2014-12-31 | `1e86d1be` / `29adf690` | ZGODNE | 34 | 348,03 | 347,01 | 263,69 | 263,75 | 286,30 (2.77%) | −1,02 (profil tickmill_eu_raw) | −83,32 |
| S2S1-E | backtest | 2013-10-16 – 2014-12-31 | `978a1027` / `23a11565` | ZGODNE | 32 | 287,91 | 286,95 | 217,63 | 217,67 | 279,69 (2.72%) | −0,96 (profil tickmill_eu_raw) | −69,32 |
| S2S1-F | backtest | 2013-10-16 – 2014-12-31 | `55e8311c` / `b97a9b18` | ZGODNE | 16 | 239,98 | 239,50 | 171,02 | 171,08 | 275,33 (2.69%) | −0,48 (profil tickmill_eu_raw) | −68,48 |
| S2S1-G | backtest | 2013-10-16 – 2014-12-31 | `9ad6262d` / `8a4c6d24` | ZGODNE | 32 | 287,91 | 286,95 | 217,63 | 217,67 | 279,69 (2.72%) | −0,96 (profil tickmill_eu_raw) | −69,32 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `AL1C5`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | S2S1-A | — | niepełny | 26 | 177,38 | 176,33 | 165,47 | 165,47 |
| 2014 | S2S1-A | — | tak | 64 | 408,04 | 405,73 | 350,23 | 350,28 |

**Poza okresem optymalizacji: 2 lat.** Na plusie: spread: 2/2; spread + prowizja: 2/2; spread + prowizja + swap testera: 2/2; spread + prowizja + finansowanie historyczne: 2/2.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `BL1C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | S2S1-B | — | niepełny | 24 | 165,37 | 164,44 | 153,04 | 153,06 |
| 2014 | S2S1-B | — | tak | 62 | 410,25 | 408,06 | 334,41 | 334,48 |

**Poza okresem optymalizacji: 2 lat.** Na plusie: spread: 2/2; spread + prowizja: 2/2; spread + prowizja + swap testera: 2/2; spread + prowizja + finansowanie historyczne: 2/2.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `CL2C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | S2S1-C | — | niepełny | 24 | 157,56 | 156,69 | 146,96 | 146,98 |
| 2014 | S2S1-C | — | tak | 74 | 354,95 | 352,52 | 290,46 | 290,49 |

**Poza okresem optymalizacji: 2 lat.** Na plusie: spread: 2/2; spread + prowizja: 2/2; spread + prowizja + swap testera: 2/2; spread + prowizja + finansowanie historyczne: 2/2.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `DL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | S2S1-D | — | niepełny | 6 | 121,52 | 121,28 | 119,62 | 119,62 |
| 2014 | S2S1-D | — | tak | 28 | 226,51 | 225,73 | 144,07 | 144,13 |

**Poza okresem optymalizacji: 2 lat.** Na plusie: spread: 2/2; spread + prowizja: 2/2; spread + prowizja + swap testera: 2/2; spread + prowizja + finansowanie historyczne: 2/2.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `EL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | S2S1-E | — | niepełny | 12 | 120,08 | 119,69 | 111,42 | 111,44 |
| 2014 | S2S1-E | — | tak | 20 | 167,83 | 167,26 | 106,21 | 106,23 |

**Poza okresem optymalizacji: 2 lat.** Na plusie: spread: 2/2; spread + prowizja: 2/2; spread + prowizja + swap testera: 2/2; spread + prowizja + finansowanie historyczne: 2/2.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `FL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | S2S1-F | — | niepełny | 4 | 93,75 | 93,60 | 92,77 | 92,77 |
| 2014 | S2S1-F | — | tak | 12 | 146,23 | 145,90 | 78,25 | 78,31 |

**Poza okresem optymalizacji: 2 lat.** Na plusie: spread: 2/2; spread + prowizja: 2/2; spread + prowizja + swap testera: 2/2; spread + prowizja + finansowanie historyczne: 2/2.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `GL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | S2S1-G | — | niepełny | 12 | 120,08 | 119,69 | 111,42 | 111,44 |
| 2014 | S2S1-G | — | tak | 20 | 167,83 | 167,26 | 106,21 | 106,23 |

**Poza okresem optymalizacji: 2 lat.** Na plusie: spread: 2/2; spread + prowizja: 2/2; spread + prowizja + swap testera: 2/2; spread + prowizja + finansowanie historyczne: 2/2.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- S2S1-A: [saldo](png/S2S1-A/aifactory-e90616f5cb634bc89836fd876c693645.png), [histogram](png/S2S1-A/aifactory-e90616f5cb634bc89836fd876c693645-hst.png), [MFE/MAE](png/S2S1-A/aifactory-e90616f5cb634bc89836fd876c693645-mfemae.png), [czas trzymania](png/S2S1-A/aifactory-e90616f5cb634bc89836fd876c693645-holding.png)
- S2S1-B: [saldo](png/S2S1-B/aifactory-8ac7499809bc40bda1aa74c39dacf71b.png), [histogram](png/S2S1-B/aifactory-8ac7499809bc40bda1aa74c39dacf71b-hst.png), [MFE/MAE](png/S2S1-B/aifactory-8ac7499809bc40bda1aa74c39dacf71b-mfemae.png), [czas trzymania](png/S2S1-B/aifactory-8ac7499809bc40bda1aa74c39dacf71b-holding.png)
- S2S1-C: [saldo](png/S2S1-C/aifactory-5aec6f8604fc44bc9dc67faa5f17be9a.png), [histogram](png/S2S1-C/aifactory-5aec6f8604fc44bc9dc67faa5f17be9a-hst.png), [MFE/MAE](png/S2S1-C/aifactory-5aec6f8604fc44bc9dc67faa5f17be9a-mfemae.png), [czas trzymania](png/S2S1-C/aifactory-5aec6f8604fc44bc9dc67faa5f17be9a-holding.png)
- S2S1-D: [saldo](png/S2S1-D/aifactory-8714dbfc59504c778a1666777f6db8dc.png), [histogram](png/S2S1-D/aifactory-8714dbfc59504c778a1666777f6db8dc-hst.png), [MFE/MAE](png/S2S1-D/aifactory-8714dbfc59504c778a1666777f6db8dc-mfemae.png), [czas trzymania](png/S2S1-D/aifactory-8714dbfc59504c778a1666777f6db8dc-holding.png)
- S2S1-E: [saldo](png/S2S1-E/aifactory-b101b1a1cb1d46069a7e76ccddf6a576.png), [histogram](png/S2S1-E/aifactory-b101b1a1cb1d46069a7e76ccddf6a576-hst.png), [MFE/MAE](png/S2S1-E/aifactory-b101b1a1cb1d46069a7e76ccddf6a576-mfemae.png), [czas trzymania](png/S2S1-E/aifactory-b101b1a1cb1d46069a7e76ccddf6a576-holding.png)
- S2S1-F: [saldo](png/S2S1-F/aifactory-36c3296581af435c9a1926c92b10e1a5.png), [histogram](png/S2S1-F/aifactory-36c3296581af435c9a1926c92b10e1a5-hst.png), [MFE/MAE](png/S2S1-F/aifactory-36c3296581af435c9a1926c92b10e1a5-mfemae.png), [czas trzymania](png/S2S1-F/aifactory-36c3296581af435c9a1926c92b10e1a5-holding.png)
- S2S1-G: [saldo](png/S2S1-G/aifactory-0597853c757b455793427465c398af6a.png), [histogram](png/S2S1-G/aifactory-0597853c757b455793427465c398af6a-hst.png), [MFE/MAE](png/S2S1-G/aifactory-0597853c757b455793427465c398af6a-mfemae.png), [czas trzymania](png/S2S1-G/aifactory-0597853c757b455793427465c398af6a-holding.png)

## Szczegóły kontroli

### S2S1-A: ZGODNE

- task `96629d40-47e3-4eab-8751-e6e53dbe4983`, job `018706b5c6ff4e5eaa962ca92bc37f64`, run `e90616f5cb634bc89836fd876c693645`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 90 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −66,31 zamiast swapu testera −66,36
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2S1-B: ZGODNE

- task `fd938c0f-4990-4cf1-8845-08a323313ce5`, job `7b304fa576b143c6b86317aabf8fc641`, run `8ac7499809bc40bda1aa74c39dacf71b`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 86 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −84,96 zamiast swapu testera −85,05
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2S1-C: ZGODNE

- task `574e9370-eb6f-4c79-8992-b32eff70561f`, job `d5953eb854d049458dbd86b88c8acda8`, run `5aec6f8604fc44bc9dc67faa5f17be9a`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 98 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −71,74 zamiast swapu testera −71,79
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2S1-D: ZGODNE

- task `1e86d1be-c6e3-4ad1-85b6-a1642f6b2eea`, job `29adf690dd664a4289c3daf53c560f25`, run `8714dbfc59504c778a1666777f6db8dc`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 34 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −83,26 zamiast swapu testera −83,32
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2S1-E: ZGODNE

- task `978a1027-1fa3-4191-b660-b28bdcf6bd26`, job `23a11565fe4045949a4f54a685b982d0`, run `b101b1a1cb1d46069a7e76ccddf6a576`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 32 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −69,28 zamiast swapu testera −69,32
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2S1-F: ZGODNE

- task `55e8311c-81c7-40be-9da8-578fbbb7b9a1`, job `b97a9b18a8284110aa6816a12bcd7898`, run `36c3296581af435c9a1926c92b10e1a5`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 16 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −68,42 zamiast swapu testera −68,48
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2S1-G: ZGODNE

- task `9ad6262d-0f48-49da-b590-977497b66fb2`, job `8a4c6d2460aa4e7c935394c5031c5612`, run `0597853c757b455793427465c398af6a`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 32 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −69,28 zamiast swapu testera −69,32
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
