# Zestawienie zamówienia `glfx-bh10k`

Wygenerowano 2026-12-04 03:03. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `ab8fc09`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 1/1 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| F-BH10k | backtest | 2013-10-16 – 2026-10-09 | `26231bf6` / `79afb0ff` | ZGODNE | 2 | 29 968,48 | 29 968,24 | 20 552,44 | 20 544,71 | 7 811,16 (22.40%) | −0,24 (profil tickmill_eu_raw) | −9 415,80 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `bh10k`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2013 | F-BH10k | — | niepełny | 0 | 0,00 | −0,12 | −0,12 | −0,12 |
| 2014 | F-BH10k | — | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2015 | F-BH10k | — | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2016 | F-BH10k | — | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2017 | F-BH10k | — | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2018 | F-BH10k | — | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2019 | F-BH10k | — | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2020 | F-BH10k | — | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2021 | F-BH10k | — | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2022 | F-BH10k | — | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2023 | F-BH10k | — | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2024 | F-BH10k | — | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2025 | F-BH10k | — | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2026 | F-BH10k | — | niepełny | 2 | 29 968,48 | 29 968,36 | 20 552,56 | 20 544,83 |

**Poza okresem optymalizacji: 14 lat.** Na plusie: spread: 1/14; spread + prowizja: 1/14; spread + prowizja + swap testera: 1/14; spread + prowizja + finansowanie historyczne: 1/14.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- F-BH10k: [saldo](png/F-BH10k/aifactory-7b2ad84dd14e46a1a7e279cd473d4f6a.png), [histogram](png/F-BH10k/aifactory-7b2ad84dd14e46a1a7e279cd473d4f6a-hst.png), [MFE/MAE](png/F-BH10k/aifactory-7b2ad84dd14e46a1a7e279cd473d4f6a-mfemae.png), [czas trzymania](png/F-BH10k/aifactory-7b2ad84dd14e46a1a7e279cd473d4f6a-holding.png)

## Szczegóły kontroli

### F-BH10k: ZGODNE

- task `26231bf6-e4f1-4670-a38e-f2e8c5b83531`, job `79afb0ffd3404bd18c90f66cd41994af`, run `7b2ad84dd14e46a1a7e279cd473d4f6a`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 2 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −9 423,53 zamiast swapu testera −9 415,80
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
