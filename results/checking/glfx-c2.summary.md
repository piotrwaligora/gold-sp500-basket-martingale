# Zestawienie zamówienia `glfx-c2`

Wygenerowano 2026-12-03 14:50. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `6a19083`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 4/4 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| C2-BH | backtest | 2019-01-01 – 2019-12-31 | `2fbd69c7` / `d7add25c` | ZGODNE | 2 | 602,54 | 602,48 | 488,08 | 488,13 | 107,60 (1.06%) | −0,06 (profil tickmill_eu_raw) | −114,40 |
| C2-A | backtest | 2019-01-01 – 2019-12-31 | `c0ebf5ee` / `1932c414` | ZGODNE | 62 | 709,93 | 707,89 | 595,47 | 595,87 | 100,65 (0.96%) | −2,04 (profil tickmill_eu_raw) | −112,42 |
| C2-B | backtest | 2019-01-01 – 2019-12-31 | `a01df32a` / `3c69bcc2` | ZGODNE | 80 | 781,67 | 779,03 | 652,58 | 652,51 | 154,08 (1.51%) | −2,64 (profil tickmill_eu_raw) | −126,45 |
| C2-C | backtest | 2019-01-01 – 2019-12-31 | `8610deb5` / `7aca0dfc` | ZGODNE | 98 | 639,11 | 636,11 | 522,21 | 522,54 | 104,34 (1.03%) | −3,00 (profil tickmill_eu_raw) | −113,90 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `bh`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2019 | C2-BH | — | tak | 2 | 602,54 | 602,48 | 488,08 | 488,13 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 1/1; spread + prowizja + finansowanie historyczne: 1/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `A`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2019 | C2-A | — | tak | 62 | 709,93 | 707,89 | 595,47 | 595,87 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 1/1; spread + prowizja + finansowanie historyczne: 1/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `B`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2019 | C2-B | — | tak | 80 | 781,67 | 779,03 | 652,58 | 652,51 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 1/1; spread + prowizja + finansowanie historyczne: 1/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

### Zestaw `C`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2019 | C2-C | — | tak | 98 | 639,11 | 636,11 | 522,21 | 522,54 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 1/1; spread + prowizja + finansowanie historyczne: 1/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- C2-BH: [saldo](png/C2-BH/aifactory-463c275deb0440d1a70915f6b3b729f9.png), [histogram](png/C2-BH/aifactory-463c275deb0440d1a70915f6b3b729f9-hst.png), [MFE/MAE](png/C2-BH/aifactory-463c275deb0440d1a70915f6b3b729f9-mfemae.png), [czas trzymania](png/C2-BH/aifactory-463c275deb0440d1a70915f6b3b729f9-holding.png)
- C2-A: [saldo](png/C2-A/aifactory-04be456cc6504ef79dcf00154ef1a2d1.png), [histogram](png/C2-A/aifactory-04be456cc6504ef79dcf00154ef1a2d1-hst.png), [MFE/MAE](png/C2-A/aifactory-04be456cc6504ef79dcf00154ef1a2d1-mfemae.png), [czas trzymania](png/C2-A/aifactory-04be456cc6504ef79dcf00154ef1a2d1-holding.png)
- C2-B: [saldo](png/C2-B/aifactory-52951cfa1d434bcb8d69105f390d3a08.png), [histogram](png/C2-B/aifactory-52951cfa1d434bcb8d69105f390d3a08-hst.png), [MFE/MAE](png/C2-B/aifactory-52951cfa1d434bcb8d69105f390d3a08-mfemae.png), [czas trzymania](png/C2-B/aifactory-52951cfa1d434bcb8d69105f390d3a08-holding.png)
- C2-C: [saldo](png/C2-C/aifactory-484cb8045f3245b2ad34de6844940a26.png), [histogram](png/C2-C/aifactory-484cb8045f3245b2ad34de6844940a26-hst.png), [MFE/MAE](png/C2-C/aifactory-484cb8045f3245b2ad34de6844940a26-mfemae.png), [czas trzymania](png/C2-C/aifactory-484cb8045f3245b2ad34de6844940a26-holding.png)

## Szczegóły kontroli

### C2-BH: ZGODNE

- task `2fbd69c7-258a-4454-b6f1-a448d19fecb0`, job `d7add25c8b064d64a40cd856d4bd8628`, run `463c275deb0440d1a70915f6b3b729f9`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 2 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −114,35 zamiast swapu testera −114,40
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### C2-A: ZGODNE

- task `c0ebf5ee-d54c-4f63-aecf-b137bb0f1a89`, job `1932c4145a244c42b139da7d0102554c`, run `04be456cc6504ef79dcf00154ef1a2d1`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 62 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −112,02 zamiast swapu testera −112,42
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### C2-B: ZGODNE

- task `a01df32a-a8b0-44b7-813e-9cf2a6fa7dbe`, job `3c69bcc23f084493aa961183e6abfc11`, run `52951cfa1d434bcb8d69105f390d3a08`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 80 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −126,52 zamiast swapu testera −126,45
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### C2-C: ZGODNE

- task `8610deb5-32ce-428a-8f11-073fcb068f45`, job `7aca0dfc8cfc4ba99a703032aeac058e`, run `484cb8045f3245b2ad34de6844940a26`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 98 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −113,57 zamiast swapu testera −113,90
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
