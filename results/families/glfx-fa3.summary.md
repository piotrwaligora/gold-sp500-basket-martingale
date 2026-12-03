# Zestawienie zamówienia `glfx-fa3`

Wygenerowano 2026-12-03 13:21. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `adb2aa9`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 1/1 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S3-famA | backtest | 2020-01-01 – 2022-12-31 | `1144b176` / `e0bcd187` | ZGODNE | 552 | 5 300,29 | 5 277,37 | 4 783,24 | 4 748,36 | 2 231,98 (15.83%) | −22,92 (profil tickmill_eu_raw) | −494,13 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `famA`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2020 | S3-famA | — | tak | 316 | 3 033,03 | 3 020,10 | 2 890,81 | 2 909,21 |
| 2021 | S3-famA | — | tak | 82 | 978,52 | 975,40 | 845,88 | 879,35 |
| 2022 | S3-famA | — | tak | 154 | 1 288,74 | 1 281,87 | 1 046,55 | 959,80 |

**Poza okresem optymalizacji: 3 lat.** Na plusie: spread: 3/3; spread + prowizja: 3/3; spread + prowizja + swap testera: 3/3; spread + prowizja + finansowanie historyczne: 3/3.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- S3-famA: [saldo](png/S3-famA/aifactory-bec7d6ad0f8b4191aaae2056f5b01290.png), [histogram](png/S3-famA/aifactory-bec7d6ad0f8b4191aaae2056f5b01290-hst.png), [MFE/MAE](png/S3-famA/aifactory-bec7d6ad0f8b4191aaae2056f5b01290-mfemae.png), [czas trzymania](png/S3-famA/aifactory-bec7d6ad0f8b4191aaae2056f5b01290-holding.png)

## Szczegóły kontroli

### S3-famA: ZGODNE

- task `1144b176-21b6-403d-927a-c6e9fdd4e1ee`, job `e0bcd18798744debab53487af8b7fab8`, run `bec7d6ad0f8b4191aaae2056f5b01290`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 552 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −529,01 zamiast swapu testera −494,13
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
