# Zestawienie zamówienia `glfx-s2-bs3`

Wygenerowano 2026-12-05 20:15. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `449346e`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 7/7 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S2S3-A | backtest | 2020-01-01 – 2022-12-31 | `2f9683c3` / `828d602c` | ZGODNE | 496 | 1 173,32 | 1 154,90 | 785,82 | 779,18 | 2 216,83 (18.03%) | −18,42 (profil tickmill_eu_raw) | −369,08 |
| S2S3-B | backtest | 2020-01-01 – 2022-12-31 | `214c480b` / `de8ff108` | ZGODNE | 268 | 1 254,80 | 1 245,38 | 731,17 | 681,87 | 2 288,34 (18.95%) | −9,42 (profil tickmill_eu_raw) | −514,21 |
| S2S3-C | backtest | 2020-01-01 – 2022-12-31 | `62c9e5be` / `dd297c90` | ZGODNE | 622 | 3 479,70 | 3 458,70 | 2 958,88 | 2 884,79 | 2 280,14 (17.04%) | −21,00 (profil tickmill_eu_raw) | −499,82 |
| S2S3-D | backtest | 2020-01-01 – 2022-12-31 | `f275395d` / `f2a9c66f` | ZGODNE | 246 | 2 944,57 | 2 937,19 | 2 498,33 | 2 446,93 | 1 869,30 (18.34%) | −7,38 (profil tickmill_eu_raw) | −438,86 |
| S2S3-E | backtest | 2020-01-01 – 2022-12-31 | `472a4f30` / `fd77fc90` | ZGODNE | 262 | 2 992,41 | 2 984,07 | 2 546,10 | 2 503,58 | 2 483,35 (24.27%) | −8,34 (profil tickmill_eu_raw) | −437,97 |
| S2S3-F | backtest | 2020-01-01 – 2022-12-31 | `b27b2d62` / `353b8884` | ZGODNE | 114 | 2 038,01 | 2 034,59 | 1 641,85 | 1 610,49 | 2 152,38 (21.16%) | −3,42 (profil tickmill_eu_raw) | −392,74 |
| S2S3-G | backtest | 2020-01-01 – 2022-12-31 | `b3af119d` / `c624d725` | ZGODNE | 230 | 1 953,26 | 1 946,36 | 1 443,46 | 1 305,26 | 2 390,01 (19.53%) | −6,90 (profil tickmill_eu_raw) | −502,90 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `AL1C5`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2020 | S2S3-A | — | tak | 268 | 1 382,08 | 1 372,21 | 1 259,24 | 1 277,73 |
| 2021 | S2S3-A | — | tak | 68 | 810,94 | 808,42 | 679,16 | 712,49 |
| 2022 | S2S3-A | — | tak | 160 | −1 019,70 | −1 025,73 | −1 152,58 | −1 211,04 |

**Poza okresem optymalizacji: 3 lat.** Na plusie: spread: 2/3; spread + prowizja: 2/3; spread + prowizja + swap testera: 2/3; spread + prowizja + finansowanie historyczne: 2/3.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `BL1C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2020 | S2S3-B | — | tak | 134 | 1 171,28 | 1 166,63 | 1 014,58 | 1 040,90 |
| 2021 | S2S3-B | — | tak | 94 | 930,38 | 927,02 | 788,77 | 824,43 |
| 2022 | S2S3-B | — | tak | 40 | −846,86 | −848,27 | −1 072,18 | −1 183,46 |

**Poza okresem optymalizacji: 3 lat.** Na plusie: spread: 2/3; spread + prowizja: 2/3; spread + prowizja + swap testera: 2/3; spread + prowizja + finansowanie historyczne: 2/3.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `CL2C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2020 | S2S3-C | — | tak | 414 | 2 505,79 | 2 491,90 | 2 385,30 | 2 400,47 |
| 2021 | S2S3-C | — | tak | 118 | 968,80 | 964,84 | 840,82 | 872,75 |
| 2022 | S2S3-C | — | tak | 90 | 5,11 | 1,96 | −267,24 | −388,43 |

**Poza okresem optymalizacji: 3 lat.** Na plusie: spread: 3/3; spread + prowizja: 3/3; spread + prowizja + swap testera: 2/3; spread + prowizja + finansowanie historyczne: 2/3.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `DL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2020 | S2S3-D | — | tak | 138 | 1 727,60 | 1 723,43 | 1 608,52 | 1 626,49 |
| 2021 | S2S3-D | — | tak | 54 | 725,80 | 724,18 | 612,80 | 641,49 |
| 2022 | S2S3-D | — | tak | 54 | 491,17 | 489,58 | 277,01 | 178,95 |

**Poza okresem optymalizacji: 3 lat.** Na plusie: spread: 3/3; spread + prowizja: 3/3; spread + prowizja + swap testera: 3/3; spread + prowizja + finansowanie historyczne: 3/3.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `EL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2020 | S2S3-E | — | tak | 152 | 1 766,95 | 1 762,12 | 1 646,26 | 1 663,54 |
| 2021 | S2S3-E | — | tak | 50 | 618,52 | 617,02 | 516,53 | 542,35 |
| 2022 | S2S3-E | — | tak | 60 | 606,94 | 604,93 | 383,31 | 297,69 |

**Poza okresem optymalizacji: 3 lat.** Na plusie: spread: 3/3; spread + prowizja: 3/3; spread + prowizja + swap testera: 3/3; spread + prowizja + finansowanie historyczne: 3/3.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `FL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2020 | S2S3-F | — | tak | 60 | 1 235,49 | 1 233,66 | 1 130,60 | 1 145,64 |
| 2021 | S2S3-F | — | tak | 22 | 508,27 | 507,61 | 409,99 | 435,07 |
| 2022 | S2S3-F | — | tak | 32 | 294,25 | 293,32 | 101,26 | 29,78 |

**Poza okresem optymalizacji: 3 lat.** Na plusie: spread: 3/3; spread + prowizja: 3/3; spread + prowizja + swap testera: 3/3; spread + prowizja + finansowanie historyczne: 3/3.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `GL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2020 | S2S3-G | — | tak | 156 | 1 674,20 | 1 669,49 | 1 563,56 | 1 579,46 |
| 2021 | S2S3-G | — | tak | 52 | 642,79 | 641,23 | 543,77 | 568,89 |
| 2022 | S2S3-G | — | tak | 22 | −363,73 | −364,36 | −663,87 | −843,09 |

**Poza okresem optymalizacji: 3 lat.** Na plusie: spread: 2/3; spread + prowizja: 2/3; spread + prowizja + swap testera: 2/3; spread + prowizja + finansowanie historyczne: 2/3.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- S2S3-A: [saldo](png/S2S3-A/aifactory-c662d32677b0493d94eb6fd83afa785c.png), [histogram](png/S2S3-A/aifactory-c662d32677b0493d94eb6fd83afa785c-hst.png), [MFE/MAE](png/S2S3-A/aifactory-c662d32677b0493d94eb6fd83afa785c-mfemae.png), [czas trzymania](png/S2S3-A/aifactory-c662d32677b0493d94eb6fd83afa785c-holding.png)
- S2S3-B: [saldo](png/S2S3-B/aifactory-c29acd339cbd47b3bffcf0c8193bf083.png), [histogram](png/S2S3-B/aifactory-c29acd339cbd47b3bffcf0c8193bf083-hst.png), [MFE/MAE](png/S2S3-B/aifactory-c29acd339cbd47b3bffcf0c8193bf083-mfemae.png), [czas trzymania](png/S2S3-B/aifactory-c29acd339cbd47b3bffcf0c8193bf083-holding.png)
- S2S3-C: [saldo](png/S2S3-C/aifactory-213c63b38219467d9d451f83583e77df.png), [histogram](png/S2S3-C/aifactory-213c63b38219467d9d451f83583e77df-hst.png), [MFE/MAE](png/S2S3-C/aifactory-213c63b38219467d9d451f83583e77df-mfemae.png), [czas trzymania](png/S2S3-C/aifactory-213c63b38219467d9d451f83583e77df-holding.png)
- S2S3-D: [saldo](png/S2S3-D/aifactory-7dc43d0cdb75437ebd849ed2deee897d.png), [histogram](png/S2S3-D/aifactory-7dc43d0cdb75437ebd849ed2deee897d-hst.png), [MFE/MAE](png/S2S3-D/aifactory-7dc43d0cdb75437ebd849ed2deee897d-mfemae.png), [czas trzymania](png/S2S3-D/aifactory-7dc43d0cdb75437ebd849ed2deee897d-holding.png)
- S2S3-E: [saldo](png/S2S3-E/aifactory-7c765caa549f4ae6a6660f22bc451878.png), [histogram](png/S2S3-E/aifactory-7c765caa549f4ae6a6660f22bc451878-hst.png), [MFE/MAE](png/S2S3-E/aifactory-7c765caa549f4ae6a6660f22bc451878-mfemae.png), [czas trzymania](png/S2S3-E/aifactory-7c765caa549f4ae6a6660f22bc451878-holding.png)
- S2S3-F: [saldo](png/S2S3-F/aifactory-16c7675fe4da40d8a45d927694e9fd25.png), [histogram](png/S2S3-F/aifactory-16c7675fe4da40d8a45d927694e9fd25-hst.png), [MFE/MAE](png/S2S3-F/aifactory-16c7675fe4da40d8a45d927694e9fd25-mfemae.png), [czas trzymania](png/S2S3-F/aifactory-16c7675fe4da40d8a45d927694e9fd25-holding.png)
- S2S3-G: [saldo](png/S2S3-G/aifactory-60cd3be0efeb4cc59abe6e5b08886a5f.png), [histogram](png/S2S3-G/aifactory-60cd3be0efeb4cc59abe6e5b08886a5f-hst.png), [MFE/MAE](png/S2S3-G/aifactory-60cd3be0efeb4cc59abe6e5b08886a5f-mfemae.png), [czas trzymania](png/S2S3-G/aifactory-60cd3be0efeb4cc59abe6e5b08886a5f-holding.png)

## Szczegóły kontroli

### S2S3-A: ZGODNE

- task `2f9683c3-df04-46ac-bdf9-4907ae44cdbc`, job `828d602c0cec40f0836b7993596a6f5d`, run `c662d32677b0493d94eb6fd83afa785c`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 496 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −375,72 zamiast swapu testera −369,08
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2S3-B: ZGODNE

- task `214c480b-65f0-4bca-966d-bce9cd7a0d5a`, job `de8ff10881ec4883b4f83528113ab9a1`, run `c29acd339cbd47b3bffcf0c8193bf083`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 268 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −563,51 zamiast swapu testera −514,21
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2S3-C: ZGODNE

- task `62c9e5be-d6bd-4f3d-ad49-0fd70f38603c`, job `dd297c90469e4c76901e9eabf98f0cee`, run `213c63b38219467d9d451f83583e77df`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 622 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −573,91 zamiast swapu testera −499,82
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2S3-D: ZGODNE

- task `f275395d-af2d-45d3-acb3-80d76b6d2892`, job `f2a9c66f0b9e4d87a26214ec2e83c95f`, run `7dc43d0cdb75437ebd849ed2deee897d`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 246 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −490,26 zamiast swapu testera −438,86
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2S3-E: ZGODNE

- task `472a4f30-69a3-4904-865f-18ce8fd5607f`, job `fd77fc9090244f7d8165ff1f8066558a`, run `7c765caa549f4ae6a6660f22bc451878`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 262 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −480,49 zamiast swapu testera −437,97
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2S3-F: ZGODNE

- task `b27b2d62-55de-4e31-9f23-d103d64927bf`, job `353b888400da48a58155985e64817307`, run `16c7675fe4da40d8a45d927694e9fd25`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 114 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −424,10 zamiast swapu testera −392,74
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2S3-G: ZGODNE

- task `b3af119d-8bd5-481b-b28a-7a3577e89960`, job `c624d72533ac42628672d1c5fb768add`, run `60cd3be0efeb4cc59abe6e5b08886a5f`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 230 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −641,10 zamiast swapu testera −502,90
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
