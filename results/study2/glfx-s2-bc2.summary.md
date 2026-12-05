# Zestawienie zamówienia `glfx-s2-bc2`

Wygenerowano 2026-12-05 20:15. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `449346e`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 7/7 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S2C2-A | backtest | 2019-01-01 – 2019-12-31 | `63949d39` / `ea3c7b9d` | ZGODNE | 62 | 709,93 | 707,89 | 595,47 | 595,87 | 100,65 (0.96%) | −2,04 (profil tickmill_eu_raw) | −112,42 |
| S2C2-B | backtest | 2019-01-01 – 2019-12-31 | `b0783373` / `9600cb50` | ZGODNE | 80 | 781,67 | 779,03 | 652,58 | 652,51 | 154,08 (1.51%) | −2,64 (profil tickmill_eu_raw) | −126,45 |
| S2C2-C | backtest | 2019-01-01 – 2019-12-31 | `4b922da0` / `f98fc2c6` | ZGODNE | 98 | 639,11 | 636,11 | 522,21 | 522,54 | 104,34 (1.03%) | −3,00 (profil tickmill_eu_raw) | −113,90 |
| S2C2-D | backtest | 2019-01-01 – 2019-12-31 | `b63bfdec` / `c935c7af` | ZGODNE | 36 | 585,77 | 584,69 | 472,57 | 473,05 | 104,23 (1.00%) | −1,08 (profil tickmill_eu_raw) | −112,12 |
| S2C2-E | backtest | 2019-01-01 – 2019-12-31 | `dc17629d` / `b3ed0fd6` | ZGODNE | 46 | 583,01 | 581,63 | 468,79 | 469,38 | 104,23 (1.00%) | −1,38 (profil tickmill_eu_raw) | −112,84 |
| S2C2-F | backtest | 2019-01-01 – 2019-12-31 | `2dfabe99` / `ef2dfe0b` | ZGODNE | 24 | 583,29 | 582,57 | 470,87 | 471,37 | 103,22 (0.99%) | −0,72 (profil tickmill_eu_raw) | −111,70 |
| S2C2-G | backtest | 2019-01-01 – 2019-12-31 | `c888afcf` / `c16dd652` | ZGODNE | 46 | 583,01 | 581,63 | 468,79 | 469,38 | 104,23 (1.00%) | −1,38 (profil tickmill_eu_raw) | −112,84 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `AL1C5`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2019 | S2C2-A | — | tak | 62 | 709,93 | 707,89 | 595,47 | 595,87 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 1/1; spread + prowizja + finansowanie historyczne: 1/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `BL1C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2019 | S2C2-B | — | tak | 80 | 781,67 | 779,03 | 652,58 | 652,51 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 1/1; spread + prowizja + finansowanie historyczne: 1/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `CL2C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2019 | S2C2-C | — | tak | 98 | 639,11 | 636,11 | 522,21 | 522,54 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 1/1; spread + prowizja + finansowanie historyczne: 1/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `DL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2019 | S2C2-D | — | tak | 36 | 585,77 | 584,69 | 472,57 | 473,05 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 1/1; spread + prowizja + finansowanie historyczne: 1/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `EL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2019 | S2C2-E | — | tak | 46 | 583,01 | 581,63 | 468,79 | 469,38 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 1/1; spread + prowizja + finansowanie historyczne: 1/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `FL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2019 | S2C2-F | — | tak | 24 | 583,29 | 582,57 | 470,87 | 471,37 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 1/1; spread + prowizja + finansowanie historyczne: 1/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `GL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2019 | S2C2-G | — | tak | 46 | 583,01 | 581,63 | 468,79 | 469,38 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 1/1; spread + prowizja + finansowanie historyczne: 1/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- S2C2-A: [saldo](png/S2C2-A/aifactory-a3dacfdff19247659fa23eb6424f13bc.png), [histogram](png/S2C2-A/aifactory-a3dacfdff19247659fa23eb6424f13bc-hst.png), [MFE/MAE](png/S2C2-A/aifactory-a3dacfdff19247659fa23eb6424f13bc-mfemae.png), [czas trzymania](png/S2C2-A/aifactory-a3dacfdff19247659fa23eb6424f13bc-holding.png)
- S2C2-B: [saldo](png/S2C2-B/aifactory-efffd9d169cd4785825d08b528dbb585.png), [histogram](png/S2C2-B/aifactory-efffd9d169cd4785825d08b528dbb585-hst.png), [MFE/MAE](png/S2C2-B/aifactory-efffd9d169cd4785825d08b528dbb585-mfemae.png), [czas trzymania](png/S2C2-B/aifactory-efffd9d169cd4785825d08b528dbb585-holding.png)
- S2C2-C: [saldo](png/S2C2-C/aifactory-80ca6110fce84fa28dd439c116408e95.png), [histogram](png/S2C2-C/aifactory-80ca6110fce84fa28dd439c116408e95-hst.png), [MFE/MAE](png/S2C2-C/aifactory-80ca6110fce84fa28dd439c116408e95-mfemae.png), [czas trzymania](png/S2C2-C/aifactory-80ca6110fce84fa28dd439c116408e95-holding.png)
- S2C2-D: [saldo](png/S2C2-D/aifactory-bac9ad7117e442c6b34a9e1e81375ffe.png), [histogram](png/S2C2-D/aifactory-bac9ad7117e442c6b34a9e1e81375ffe-hst.png), [MFE/MAE](png/S2C2-D/aifactory-bac9ad7117e442c6b34a9e1e81375ffe-mfemae.png), [czas trzymania](png/S2C2-D/aifactory-bac9ad7117e442c6b34a9e1e81375ffe-holding.png)
- S2C2-E: [saldo](png/S2C2-E/aifactory-321976f0a34a49d1b4ed5758ffcf0470.png), [histogram](png/S2C2-E/aifactory-321976f0a34a49d1b4ed5758ffcf0470-hst.png), [MFE/MAE](png/S2C2-E/aifactory-321976f0a34a49d1b4ed5758ffcf0470-mfemae.png), [czas trzymania](png/S2C2-E/aifactory-321976f0a34a49d1b4ed5758ffcf0470-holding.png)
- S2C2-F: [saldo](png/S2C2-F/aifactory-64b8ab07a8ca42369f3f9a15b74da817.png), [histogram](png/S2C2-F/aifactory-64b8ab07a8ca42369f3f9a15b74da817-hst.png), [MFE/MAE](png/S2C2-F/aifactory-64b8ab07a8ca42369f3f9a15b74da817-mfemae.png), [czas trzymania](png/S2C2-F/aifactory-64b8ab07a8ca42369f3f9a15b74da817-holding.png)
- S2C2-G: [saldo](png/S2C2-G/aifactory-1051c66973534f608eaaa087d2b39e98.png), [histogram](png/S2C2-G/aifactory-1051c66973534f608eaaa087d2b39e98-hst.png), [MFE/MAE](png/S2C2-G/aifactory-1051c66973534f608eaaa087d2b39e98-mfemae.png), [czas trzymania](png/S2C2-G/aifactory-1051c66973534f608eaaa087d2b39e98-holding.png)

## Szczegóły kontroli

### S2C2-A: ZGODNE

- task `63949d39-afaa-420d-ab9a-8f58f8801d55`, job `ea3c7b9d140c4c819063164415b0ee0e`, run `a3dacfdff19247659fa23eb6424f13bc`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 62 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −112,02 zamiast swapu testera −112,42
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2C2-B: ZGODNE

- task `b0783373-098a-45f0-8d8c-e2c32c0e47c6`, job `9600cb5002ea4bcf955a30956f888dab`, run `efffd9d169cd4785825d08b528dbb585`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 80 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −126,52 zamiast swapu testera −126,45
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2C2-C: ZGODNE

- task `4b922da0-3420-4449-8bfd-86a5480816de`, job `f98fc2c673934f80b6b7a77296be0eca`, run `80ca6110fce84fa28dd439c116408e95`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 98 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −113,57 zamiast swapu testera −113,90
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2C2-D: ZGODNE

- task `b63bfdec-8fa6-420b-afd1-55ffd0781a01`, job `c935c7af29a647e8985092d4511ea1b0`, run `bac9ad7117e442c6b34a9e1e81375ffe`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 36 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −111,64 zamiast swapu testera −112,12
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2C2-E: ZGODNE

- task `dc17629d-dad9-4a95-b836-c73c017f792d`, job `b3ed0fd69214454c8f5ea5cd18b389d2`, run `321976f0a34a49d1b4ed5758ffcf0470`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 46 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −112,25 zamiast swapu testera −112,84
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2C2-F: ZGODNE

- task `2dfabe99-91ba-436b-8ff2-36fd3696f143`, job `ef2dfe0b9cd743389fba48abde377d87`, run `64b8ab07a8ca42369f3f9a15b74da817`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 24 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −111,20 zamiast swapu testera −111,70
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2C2-G: ZGODNE

- task `c888afcf-0a7b-415d-ac5f-fd351ea435e8`, job `c16dd652b1814c18a49a9cb5db449391`, run `1051c66973534f608eaaa087d2b39e98`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 46 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −112,25 zamiast swapu testera −112,84
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
