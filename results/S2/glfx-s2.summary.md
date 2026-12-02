# Zestawienie zamówienia `glfx-s2`

Wygenerowano 2026-12-02 06:26. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `ea0846b`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 1/3 przebiegów ZGODNYCH.** <span style="color:red">Niezgodne lub niepotwierdzone: S2-map, S2-run1 (nie wchodzą do wniosków).</span>

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S2-BH | backtest | 2016-01-01 – 2018-12-31 | `307360b8` / `95f297e9` | ZGODNE | 2 | 467,80 | 467,74 | 248,24 | 248,42 | 446,58 (4.22%) | −0,06 (profil tickmill_eu_raw) | −219,50 |
| S2-map | optimization | 2016-01-01 – 2018-12-31 | `7793bbc6` / `499d44cf` | <span style="color:red">**NIEZGODNE**</span> | <span style="color:red">0 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S2-run1 | backtest | 2016-01-01 – 2018-12-31 | `23075df9` / `27d3dc75` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">1232</span> | <span style="color:red">3 171,60</span> | <span style="color:red">3 107,16</span> | <span style="color:red">2 727,89</span> | <span style="color:red">2 723,25</span> | <span style="color:red">536,40 (4.95%)</span> | <span style="color:red">−64,44 (profil tickmill_eu_raw)</span> | <span style="color:red">−379,27</span> |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `bh`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2016 | S2-BH | tak | tak | 0 | 0,00 | −0,03 | −0,03 | −0,03 |
| 2017 | S2-BH | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2018 | S2-BH | tak | tak | 2 | 467,80 | 467,77 | 248,27 | 248,45 |

**Poza okresem optymalizacji: 0 lat.** Na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.
W okresie optymalizacji (nie do oceny): 3 lat; na plusie: spread: 1/3; spread + prowizja: 1/3; spread + prowizja + swap testera: 1/3; spread + prowizja + finansowanie historyczne: 1/3.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- S2-BH: [saldo](png/S2-BH/aifactory-cc7522e62c054954b813009ee2bfabcb.png), [histogram](png/S2-BH/aifactory-cc7522e62c054954b813009ee2bfabcb-hst.png), [MFE/MAE](png/S2-BH/aifactory-cc7522e62c054954b813009ee2bfabcb-mfemae.png), [czas trzymania](png/S2-BH/aifactory-cc7522e62c054954b813009ee2bfabcb-holding.png)
- S2-run1: <span style="color:red">brak (przebieg niezgodny lub niepotwierdzony)</span>

## Szczegóły kontroli

### S2-BH: ZGODNE

- task `307360b8-6763-47ac-bda6-53a352c21ffb`, job `95f297e9cd894fa9a7b8032c6cfc1086`, run `cc7522e62c054954b813009ee2bfabcb`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 2 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −219,32 zamiast swapu testera −219,50
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S2-map: <span style="color:red">**NIEZGODNE**</span>

- task `7793bbc6-4daa-4029-8b99-35fb7125ece3`, job `499d44cf76f24a72a8db1bc14ce9ecb4`, run `0d077917b9bb4ff5a5de107d18101b33`, FAILED / INTERRUPTED
- <span style="color:red">NIEZGODNE: job 499d44cf: FAILED / INTERRUPTED (oczekiwano COMPLETED / PASSED)</span>
- <span style="color:red">NIEPOTWIERDZONE: brak dowodu: wyniki optymalizacji (XML) (None)</span>

### S2-run1: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `23075df9-9b4f-491c-881a-00673b3db004`, job `27d3dc75f2664092a6a29d6c59718817`, run `84c8a13f51484cef8f7164e05694af61`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: porównanie z optymalizacją S2-map: optymalizacja niepotwierdzona</span>
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 1232 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −383,91 zamiast swapu testera −379,27
