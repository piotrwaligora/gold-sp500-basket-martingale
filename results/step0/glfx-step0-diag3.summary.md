# Zestawienie zamówienia `glfx-step0-diag3`

Wygenerowano 2026-12-01 15:04. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `097c018`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 1/1 przebiegów ZGODNYCH.**

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| D3-2020FebApr | backtest | 2020-02-01 – 2020-04-30 | `b150810c` / `c928b2a5` | ZGODNE | 98 | 1 113,30 | 1 103,22 | 1 074,94 | 1 076,02 | 3 020,29 (29.39%) | −10,08 (profil tickmill_eu_raw) | −28,28 |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `base`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2020 | D3-2020FebApr | — | niepełny | 98 | 1 113,30 | 1 103,22 | 1 074,94 | 1 076,02 |

**Poza okresem optymalizacji: 1 lat.** Na plusie: spread: 1/1; spread + prowizja: 1/1; spread + prowizja + swap testera: 1/1; spread + prowizja + finansowanie historyczne: 1/1.
W okresie optymalizacji (nie do oceny): 0 lat; na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- D3-2020FebApr: [saldo](png/D3-2020FebApr/aifactory-b89043f7941c4e6e909b79f19d556443.png), [histogram](png/D3-2020FebApr/aifactory-b89043f7941c4e6e909b79f19d556443-hst.png), [MFE/MAE](png/D3-2020FebApr/aifactory-b89043f7941c4e6e909b79f19d556443-mfemae.png), [czas trzymania](png/D3-2020FebApr/aifactory-b89043f7941c4e6e909b79f19d556443-holding.png)

## Szczegóły kontroli

### D3-2020FebApr: ZGODNE

- task `b150810c-d4ca-4599-8f8e-628f1f0f8ccd`, job `c928b2a57f964ea08984b1cf051c07c0`, run `b89043f7941c4e6e909b79f19d556443`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 98 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −27,20 zamiast swapu testera −28,28
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.
