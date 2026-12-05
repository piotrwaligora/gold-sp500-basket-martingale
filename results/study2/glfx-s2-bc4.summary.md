# Zestawienie zamówienia `glfx-s2-bc4`

Wygenerowano 2026-12-05 20:36. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `449346e`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 7/7 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S2C4-A | backtest | 2026-01-01 – 2026-10-09 | `e771fe91` / `8d1b5b4c` | ZGODNE | 184 | −977,09 | −984,23 | −1 384,12 | −1 383,79 | 3 378,99 (29.86%) | −7,14 (profil tickmill_eu_raw) | −399,89 |
| S2C4-B | backtest | 2026-01-01 – 2026-10-09 | `400d9392` / `d2adce8d` | ZGODNE | 162 | 3 773,03 | 3 767,03 | 3 053,13 | 3 055,09 | 3 774,66 (30.43%) | −6,00 (profil tickmill_eu_raw) | −713,90 |
| S2C4-C | backtest | 2026-01-01 – 2026-10-09 | `744ff22a` / `73d09370` | ZGODNE | 214 | 3 740,97 | 3 733,59 | 3 080,30 | 3 082,00 | 5 016,30 (41.12%) | −7,38 (profil tickmill_eu_raw) | −653,29 |
| S2C4-D | backtest | 2026-01-01 – 2026-10-09 | `7e10e73f` / `c8739165` | ZGODNE | 104 | 3 146,31 | 3 143,19 | 2 619,57 | 2 620,71 | 3 137,25 (26.49%) | −3,12 (profil tickmill_eu_raw) | −523,62 |
| S2C4-E | backtest | 2026-01-01 – 2026-10-09 | `53e1fbb2` / `b033b100` | ZGODNE | 130 | 3 309,44 | 3 305,30 | 2 777,30 | 2 777,14 | 3 539,12 (29.43%) | −4,14 (profil tickmill_eu_raw) | −528,00 |
| S2C4-F | backtest | 2026-01-01 – 2026-10-09 | `2c8ecffe` / `f04e5608` | ZGODNE | 52 | 2 143,61 | 2 142,05 | 1 560,42 | 1 560,53 | 2 586,82 (22.37%) | −1,56 (profil tickmill_eu_raw) | −581,63 |
| S2C4-G | backtest | 2026-01-01 – 2026-10-09 | `9aafbbce` / `dcd914af` | ZGODNE | 110 | 2 816,02 | 2 812,72 | 2 198,50 | 2 198,81 | 3 008,63 (25.28%) | −3,30 (profil tickmill_eu_raw) | −614,22 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `AL1C5`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2026 | S2C4-A | — | niepełny | 184 | −977,09 | −984,23 | −1 384,12 | −1 383,79 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 0/1; spread + prowizja: 0/1; spread + prowizja + swap testera: 0/1; spread + prowizja + finansowanie historyczne: 0/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `BL1C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2026 | S2C4-B | — | niepełny | 162 | 3 773,03 | 3 767,03 | 3 053,13 | 3 055,09 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 1/1; spread + prowizja + finansowanie historyczne: 1/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `CL2C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2026 | S2C4-C | — | niepełny | 214 | 3 740,97 | 3 733,59 | 3 080,30 | 3 082,00 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 1/1; spread + prowizja + finansowanie historyczne: 1/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `DL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2026 | S2C4-D | — | niepełny | 104 | 3 146,31 | 3 143,19 | 2 619,57 | 2 620,71 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 1/1; spread + prowizja + finansowanie historyczne: 1/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `EL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2026 | S2C4-E | — | niepełny | 130 | 3 309,44 | 3 305,30 | 2 777,30 | 2 777,14 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 1/1; spread + prowizja + finansowanie historyczne: 1/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `FL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2026 | S2C4-F | — | niepełny | 52 | 2 143,61 | 2 142,05 | 1 560,42 | 1 560,53 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 1/1; spread + prowizja + finansowanie historyczne: 1/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `GL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2026 | S2C4-G | — | niepełny | 110 | 2 816,02 | 2 812,72 | 2 198,50 | 2 198,81 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 1/1; spread + prowizja + finansowanie historyczne: 1/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- S2C4-A: [saldo](png/S2C4-A/aifactory-0810ac7eac1849ed88e2cb2ce7501067.png), [histogram](png/S2C4-A/aifactory-0810ac7eac1849ed88e2cb2ce7501067-hst.png), [MFE/MAE](png/S2C4-A/aifactory-0810ac7eac1849ed88e2cb2ce7501067-mfemae.png), [czas trzymania](png/S2C4-A/aifactory-0810ac7eac1849ed88e2cb2ce7501067-holding.png)
- S2C4-B: [saldo](png/S2C4-B/aifactory-467de87d276641948054a1b23586cd6d.png), [histogram](png/S2C4-B/aifactory-467de87d276641948054a1b23586cd6d-hst.png), [MFE/MAE](png/S2C4-B/aifactory-467de87d276641948054a1b23586cd6d-mfemae.png), [czas trzymania](png/S2C4-B/aifactory-467de87d276641948054a1b23586cd6d-holding.png)
- S2C4-C: [saldo](png/S2C4-C/aifactory-af6ef6bf3a9c46ca9a3b0dd5bb904b35.png), [histogram](png/S2C4-C/aifactory-af6ef6bf3a9c46ca9a3b0dd5bb904b35-hst.png), [MFE/MAE](png/S2C4-C/aifactory-af6ef6bf3a9c46ca9a3b0dd5bb904b35-mfemae.png), [czas trzymania](png/S2C4-C/aifactory-af6ef6bf3a9c46ca9a3b0dd5bb904b35-holding.png)
- S2C4-D: [saldo](png/S2C4-D/aifactory-9e83c2e6b4304209b9043b3c243387e6.png), [histogram](png/S2C4-D/aifactory-9e83c2e6b4304209b9043b3c243387e6-hst.png), [MFE/MAE](png/S2C4-D/aifactory-9e83c2e6b4304209b9043b3c243387e6-mfemae.png), [czas trzymania](png/S2C4-D/aifactory-9e83c2e6b4304209b9043b3c243387e6-holding.png)
- S2C4-E: [saldo](png/S2C4-E/aifactory-1348143725b249ba9cb9ed5029df5d74.png), [histogram](png/S2C4-E/aifactory-1348143725b249ba9cb9ed5029df5d74-hst.png), [MFE/MAE](png/S2C4-E/aifactory-1348143725b249ba9cb9ed5029df5d74-mfemae.png), [czas trzymania](png/S2C4-E/aifactory-1348143725b249ba9cb9ed5029df5d74-holding.png)
- S2C4-F: [saldo](png/S2C4-F/aifactory-b321f57fd0ca4832afe2e91946ddc782.png), [histogram](png/S2C4-F/aifactory-b321f57fd0ca4832afe2e91946ddc782-hst.png), [MFE/MAE](png/S2C4-F/aifactory-b321f57fd0ca4832afe2e91946ddc782-mfemae.png), [czas trzymania](png/S2C4-F/aifactory-b321f57fd0ca4832afe2e91946ddc782-holding.png)
- S2C4-G: [saldo](png/S2C4-G/aifactory-9ed1ca17c0ee4525912e2520893afd61.png), [histogram](png/S2C4-G/aifactory-9ed1ca17c0ee4525912e2520893afd61-hst.png), [MFE/MAE](png/S2C4-G/aifactory-9ed1ca17c0ee4525912e2520893afd61-mfemae.png), [czas trzymania](png/S2C4-G/aifactory-9ed1ca17c0ee4525912e2520893afd61-holding.png)

## Szczegóły kontroli

### S2C4-A: ZGODNE

- task `e771fe91-6da6-4310-bef7-05accb60913c`, job `8d1b5b4c6e2f44518ac136d5dc4ec745`, run `0810ac7eac1849ed88e2cb2ce7501067`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 184 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −399,56 zamiast swapu testera −399,89
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2C4-B: ZGODNE

- task `400d9392-1fa5-4c63-8426-02ef0a0c2186`, job `d2adce8deb0d4a2db1537a09d4825b12`, run `467de87d276641948054a1b23586cd6d`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 162 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −711,94 zamiast swapu testera −713,90
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2C4-C: ZGODNE

- task `744ff22a-23d7-43ec-8d06-860bff4dfe77`, job `73d09370abb745a7afdfc16dc4157e73`, run `af6ef6bf3a9c46ca9a3b0dd5bb904b35`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 214 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −651,59 zamiast swapu testera −653,29
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2C4-D: ZGODNE

- task `7e10e73f-7b3d-4b1f-a9e7-7eeb44534b92`, job `c873916599ef4576b393e5719458c963`, run `9e83c2e6b4304209b9043b3c243387e6`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 104 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −522,48 zamiast swapu testera −523,62
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2C4-E: ZGODNE

- task `53e1fbb2-6432-4931-8f4d-c99d193b8cc2`, job `b033b10096f244adb5560347b2875e48`, run `1348143725b249ba9cb9ed5029df5d74`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 130 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −528,16 zamiast swapu testera −528,00
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2C4-F: ZGODNE

- task `2c8ecffe-20c6-4bb0-aa94-25d4d0e25bf4`, job `f04e5608968e4ec1bf4c42c1eab7e7cc`, run `b321f57fd0ca4832afe2e91946ddc782`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 52 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −581,52 zamiast swapu testera −581,63
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2C4-G: ZGODNE

- task `9aafbbce-9e9d-446b-9076-9150af8b5fe8`, job `dcd914afe40445d6bd1b10cef27e70ea`, run `9ed1ca17c0ee4525912e2520893afd61`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 110 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −613,91 zamiast swapu testera −614,22
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
