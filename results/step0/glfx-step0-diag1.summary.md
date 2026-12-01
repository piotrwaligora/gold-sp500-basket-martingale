# Zestawienie zamówienia `glfx-step0-diag1`

Wygenerowano 2026-12-01 14:15. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `63c5505`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 1/1 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|
| D1-2018Q1 | backtest | 2018-01-15 – 2018-03-31 | `320aaeae` / `2906e83b` | ZGODNE | 8 | 19,47 | 18,99 | −75,12 | 245,73 (2.45%) | −0,48 (profil tickmill_eu_raw) | −94,11 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje.

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `base`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera |
|---|---|---|---|---|---|---|---|
| 2018 | D1-2018Q1 | — | niepełny | 8 | 19,47 | 18,99 | −75,12 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 0/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- D1-2018Q1: [saldo](png/D1-2018Q1/aifactory-683b94755e71423b91f76f26a57372e6.png), [histogram](png/D1-2018Q1/aifactory-683b94755e71423b91f76f26a57372e6-hst.png), [MFE/MAE](png/D1-2018Q1/aifactory-683b94755e71423b91f76f26a57372e6-mfemae.png), [czas trzymania](png/D1-2018Q1/aifactory-683b94755e71423b91f76f26a57372e6-holding.png)

## Szczegóły kontroli

### D1-2018Q1: ZGODNE

- task `320aaeae-2946-4e70-be71-15703fdb4eeb`, job `2906e83b8e644596be47ad333b3ffb99`, run `683b94755e71423b91f76f26a57372e6`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
