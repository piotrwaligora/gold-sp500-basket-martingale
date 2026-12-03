# Zestawienie zamówienia `glfx-c1`

Wygenerowano 2026-12-03 14:50. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `6a19083`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 4/4 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| C1-BH | backtest | 2015-01-01 – 2015-12-31 | `53fe3b97` / `49deec0f` | ZGODNE | 2 | −130,50 | −130,56 | −174,92 | −174,78 | 318,63 (3.15%) | −0,06 (profil tickmill_eu_raw) | −44,36 |
| C1-A | backtest | 2015-01-01 – 2015-12-31 | `a100b9a0` / `18a04ef3` | ZGODNE | 66 | 107,17 | 104,17 | −3,78 | −4,77 | 996,64 (9.83%) | −3,00 (profil tickmill_eu_raw) | −107,95 |
| C1-B | backtest | 2015-01-01 – 2015-12-31 | `a924d3e4` / `885fdf5b` | ZGODNE | 56 | 63,07 | 60,49 | −97,92 | −98,27 | 1 047,73 (10.28%) | −2,58 (profil tickmill_eu_raw) | −158,41 |
| C1-C | backtest | 2015-01-01 – 2015-12-31 | `a4307396` / `1e31543f` | ZGODNE | 84 | 141,90 | 138,96 | 57,11 | 57,14 | 348,34 (3.44%) | −2,94 (profil tickmill_eu_raw) | −81,85 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `bh`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2015 | C1-BH | — | tak | 2 | −130,50 | −130,56 | −174,92 | −174,78 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 0/1; spread + prowizja: 0/1; spread + prowizja + swap testera: 0/1; spread + prowizja + finansowanie historyczne: 0/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `A`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2015 | C1-A | — | tak | 66 | 107,17 | 104,17 | −3,78 | −4,77 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 0/1; spread + prowizja + finansowanie historyczne: 0/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `B`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2015 | C1-B | — | tak | 56 | 63,07 | 60,49 | −97,92 | −98,27 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 0/1; spread + prowizja + finansowanie historyczne: 0/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `C`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2015 | C1-C | — | tak | 84 | 141,90 | 138,96 | 57,11 | 57,14 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 1/1; spread + prowizja + finansowanie historyczne: 1/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- C1-BH: [saldo](png/C1-BH/aifactory-a5a75fb1ed03434f8454312f71cbdc7d.png), [histogram](png/C1-BH/aifactory-a5a75fb1ed03434f8454312f71cbdc7d-hst.png), [MFE/MAE](png/C1-BH/aifactory-a5a75fb1ed03434f8454312f71cbdc7d-mfemae.png), [czas trzymania](png/C1-BH/aifactory-a5a75fb1ed03434f8454312f71cbdc7d-holding.png)
- C1-A: [saldo](png/C1-A/aifactory-ff5fff0886e140959227206d6cb2d495.png), [histogram](png/C1-A/aifactory-ff5fff0886e140959227206d6cb2d495-hst.png), [MFE/MAE](png/C1-A/aifactory-ff5fff0886e140959227206d6cb2d495-mfemae.png), [czas trzymania](png/C1-A/aifactory-ff5fff0886e140959227206d6cb2d495-holding.png)
- C1-B: [saldo](png/C1-B/aifactory-8b16b6905b15446fa3778fec45b3abe8.png), [histogram](png/C1-B/aifactory-8b16b6905b15446fa3778fec45b3abe8-hst.png), [MFE/MAE](png/C1-B/aifactory-8b16b6905b15446fa3778fec45b3abe8-mfemae.png), [czas trzymania](png/C1-B/aifactory-8b16b6905b15446fa3778fec45b3abe8-holding.png)
- C1-C: [saldo](png/C1-C/aifactory-e62b4325c71a43c4984aa0ac9eae687e.png), [histogram](png/C1-C/aifactory-e62b4325c71a43c4984aa0ac9eae687e-hst.png), [MFE/MAE](png/C1-C/aifactory-e62b4325c71a43c4984aa0ac9eae687e-mfemae.png), [czas trzymania](png/C1-C/aifactory-e62b4325c71a43c4984aa0ac9eae687e-holding.png)

## Szczegóły kontroli

### C1-BH: ZGODNE

- task `53fe3b97-4819-42a0-8ef7-dd005abd3159`, job `49deec0fe0234704b64c0421fb317d27`, run `a5a75fb1ed03434f8454312f71cbdc7d`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 2 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −44,22 zamiast swapu testera −44,36
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### C1-A: ZGODNE

- task `a100b9a0-cbca-4704-9c12-29a9434e70e1`, job `18a04ef3478b4a48b2c0df563baeb15d`, run `ff5fff0886e140959227206d6cb2d495`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 66 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −108,94 zamiast swapu testera −107,95
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### C1-B: ZGODNE

- task `a924d3e4-5aca-4449-97d1-9dffc221fcf2`, job `885fdf5b46924b249b36ec11a56d880e`, run `8b16b6905b15446fa3778fec45b3abe8`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 56 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −158,76 zamiast swapu testera −158,41
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### C1-C: ZGODNE

- task `a4307396-a9d1-43e9-bf27-5f3757e24f40`, job `1e31543f107d44efa5d4088f270e92d0`, run `e62b4325c71a43c4984aa0ac9eae687e`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 84 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −81,82 zamiast swapu testera −81,85
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
