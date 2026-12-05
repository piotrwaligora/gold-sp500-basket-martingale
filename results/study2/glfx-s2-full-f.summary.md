# Zestawienie zamówienia `glfx-s2-full-f`

Wygenerowano 2026-12-05 15:57. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `449346e`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 1/1 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S2F-F | backtest | 2013-10-16 – 2026-10-09 | `8dab3421` / `f44ae97f` | ZGODNE | 398 | 10 925,07 | 10 913,13 | 8 459,82 | 8 098,67 | 3 062,03 (16.73%) | −11,94 (profil tickmill_eu_raw) | −2 453,31 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `FL0C0`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | S2F-F | — | niepełny | 4 | 93,75 | 93,60 | 92,01 | 92,78 |
| 2014 | S2F-F | — | tak | 10 | 156,35 | 156,05 | 38,14 | 96,57 |
| 2015 | S2F-F | — | tak | 14 | 198,65 | 198,20 | 74,29 | 134,74 |
| 2016 | S2F-F | — | tak | 24 | 317,76 | 317,04 | 195,00 | 247,26 |
| 2017 | S2F-F | — | tak | 18 | 318,62 | 318,11 | 206,07 | 236,45 |
| 2018 | S2F-F | — | tak | 20 | 237,46 | 236,83 | 164,67 | 169,74 |
| 2019 | S2F-F | — | tak | 32 | 471,92 | 470,99 | 332,91 | 323,85 |
| 2020 | S2F-F | — | tak | 62 | 1 274,12 | 1 272,26 | 1 116,19 | 1 181,55 |
| 2021 | S2F-F | — | tak | 22 | 551,32 | 550,66 | 405,20 | 477,61 |
| 2022 | S2F-F | — | tak | 12 | 86,72 | 86,24 | 24,86 | 55,43 |
| 2023 | S2F-F | — | tak | 38 | 1 161,61 | 1 160,59 | 598,35 | 378,44 |
| 2024 | S2F-F | — | tak | 36 | 1 292,26 | 1 291,18 | 1 139,75 | 1 002,45 |
| 2025 | S2F-F | — | tak | 62 | 2 971,02 | 2 969,16 | 2 669,96 | 2 481,18 |
| 2026 | S2F-F | — | niepełny | 44 | 1 793,51 | 1 792,22 | 1 402,42 | 1 220,62 |

**Poza okresem optymalizacji: 14 lat.** Na plusie: spread: 14/14; spread + prowizja: 14/14; spread + prowizja + swap testera: 14/14; spread + prowizja + finansowanie historyczne: 14/14.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- S2F-F: [saldo](png/S2F-F/aifactory-2c7859e0fa1741cdb4cc7d92fcf57343.png), [histogram](png/S2F-F/aifactory-2c7859e0fa1741cdb4cc7d92fcf57343-hst.png), [MFE/MAE](png/S2F-F/aifactory-2c7859e0fa1741cdb4cc7d92fcf57343-mfemae.png), [czas trzymania](png/S2F-F/aifactory-2c7859e0fa1741cdb4cc7d92fcf57343-holding.png)

## Szczegóły kontroli

### S2F-F: ZGODNE

- task `8dab3421-8406-4762-a822-969464bf1325`, job `f44ae97f801a43e981b42208bbec4ae7`, run `2c7859e0fa1741cdb4cc7d92fcf57343`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 398 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −2 814,46 zamiast swapu testera −2 453,31
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
