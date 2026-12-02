# Zestawienie zamówienia `glfx-s3`

Wygenerowano 2026-12-02 20:42. EA `MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5` (projekt `greenLabFx-gold-sp500-basket-martingale`, commit `c00570f`), symbole XAUUSD_2, USA_500_Index_2 (wykres: XAUUSD_2), M1, model real_ticks, depozyt 10000 USD, dźwignia 1:30, profil kosztów `tickmill_eu_raw`.

Źródła tylko do odczytu: baza Factory (`mode=ro`), evidence.json, raport MT5 / XML, tester.ini, terminal.log i tester.log, `C:\Users\pwali\src\ai-factory\ai_factory\instrument_costs.json`.

**Kontrola: 1/3 przebiegów ZGODNYCH.** <span style="color:red">Niezgodne lub niepotwierdzone: S3-map, S3-run1 (nie wchodzą do wniosków).</span>

## Przebiegi

| Przebieg | Typ | Okres | Zadanie / job | Kontrola | Transakcje | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne | Maks. obsunięcie equity (MT5) | Prowizja | Swap testera |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| S3-BH | backtest | 2020-01-01 – 2022-12-31 | `07384e3a` / `3a03f97c` | ZGODNE | 2 | 589,83 | 589,77 | 318,36 | 319,81 | 885,14 (8.14%) | −0,06 (profil tickmill_eu_raw) | −271,41 |
| S3-map | optimization | 2020-01-01 – 2022-12-31 | `eff83b37` / `4f43f64f` | <span style="color:red">**NIEZGODNE**</span> | <span style="color:red">0 przebiegów</span> | <span style="color:red">— (wynik netto MT5: patrz niżej)</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">—</span> | <span style="color:red">patrz niżej</span> | <span style="color:red">n/d</span> | <span style="color:red">n/d</span> |
| S3-run1 | backtest | 2020-01-01 – 2022-12-31 | `7afe4510` / `c7d0bd53` | <span style="color:red">**NIEPOTWIERDZONE**</span> | <span style="color:red">920</span> | <span style="color:red">13 079,90</span> | <span style="color:red">13 036,28</span> | <span style="color:red">12 339,11</span> | <span style="color:red">12 246,89</span> | <span style="color:red">2 983,61 (14.34%)</span> | <span style="color:red">−43,62 (profil tickmill_eu_raw)</span> | <span style="color:red">−697,17</span> |

Warianty kosztów liczymy wyłącznie dla backtestów, z listy transakcji, i są to wyłącznie korekty wyniku netto: „spread” = zysk cenowy z ticków (spread w danych), bez prowizji i swapu; „spread + prowizja” = plus prowizja z profilu (lot × stawka za każdą stronę: wejście i wyjście) albo, na symbolach, na których MT5 ją naliczył, prowizja MT5 (bez dublowania); „+ swap testera” = plus swap naliczony przez tester, czyli dzisiejsze stawki brokera nałożone na każdy rok (nie „pesymistyczny”). **Obsunięcie i krzywe są takie, jak policzył MT5** z kosztami, które MT5 faktycznie naliczył; skrypt ich nie przelicza i nie symuluje. Zamówienie podaje model finansowania: swap testera to procent roczny od bieżącej ceny ze stawką bloku (stopa bazowa + marża), a „+ finansowanie historyczne” = ten sam swap przeliczony na dzienną stopę historyczną + marżę z dni trzymania każdej pozycji (z cenami policzonymi przez MT5).

## Rok po roku

Tylko przebiegi ZGODNE. Przebiegi jednego zestawu są sumowane w roku kalendarzowym, zanim liczymy lata na plusie. „Okres optymalizacji” = rok w całości lub częściowo w okresie optymalizacji (z zamówienia): lata na plusie oceniamy **tylko poza nim**. Rok niepełny (przebiegi nie pokrywają całego roku) jest oznaczony.

### Zestaw `bh`

| Rok | Przebiegi | Okres optymalizacji | Rok pełny | Zamknięcia | spread | spread + prowizja | spread + prowizja + swap testera | spread + prowizja + finansowanie historyczne |
|---|---|---|---|---|---|---|---|---|
| 2020 | S3-BH | tak | tak | 0 | 0,00 | −0,03 | −0,03 | −0,03 |
| 2021 | S3-BH | tak | tak | 0 | 0,00 | 0,00 | 0,00 | 0,00 |
| 2022 | S3-BH | tak | tak | 2 | 589,83 | 589,80 | 318,39 | 319,84 |

**Poza okresem optymalizacji: 0 lat.** Na plusie: spread: 0/0; spread + prowizja: 0/0; spread + prowizja + swap testera: 0/0; spread + prowizja + finansowanie historyczne: 0/0.
W okresie optymalizacji (nie do oceny): 3 lat; na plusie: spread: 1/3; spread + prowizja: 1/3; spread + prowizja + swap testera: 1/3; spread + prowizja + finansowanie historyczne: 1/3.

## Wykresy MT5

Pliki PNG z raportu MT5 (kopie), bez sklejania krzywych. Wykres MT5 to krzywa salda z kosztami naliczonymi przez MT5.

- S3-BH: [saldo](png/S3-BH/aifactory-e1450b92b8ac409a897fc9b203c1d965.png), [histogram](png/S3-BH/aifactory-e1450b92b8ac409a897fc9b203c1d965-hst.png), [MFE/MAE](png/S3-BH/aifactory-e1450b92b8ac409a897fc9b203c1d965-mfemae.png), [czas trzymania](png/S3-BH/aifactory-e1450b92b8ac409a897fc9b203c1d965-holding.png)
- S3-run1: <span style="color:red">brak (przebieg niezgodny lub niepotwierdzony)</span>

## Szczegóły kontroli

### S3-BH: ZGODNE

- task `07384e3a-2558-4d6f-9e3e-09e459cfad6a`, job `3a03f97c5e3b42ad91a069975159ca18`, run `e1450b92b8ac409a897fc9b203c1d965`, COMPLETED / PASSED
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 2 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −269,96 zamiast swapu testera −271,41
- SHA: evidence = baza; raport/XML, tester.ini, terminal.log i tester.log = evidence; projekt, commit i ścieżka EA, parametry, depozyt, waluta, dźwignia, symbole (załadowane w logu), timeframe i okres = zamówienie; model tików z logu testera = zamówienie.

### S3-map: <span style="color:red">**NIEZGODNE**</span>

- task `eff83b37-89b8-4b25-ae6e-b2fc211aebfe`, job `4f43f64f1cec449b95a8087fc400afc4`, run `16dc2e3efd27471a871a550a14af78b7`, FAILED / INTERRUPTED
- <span style="color:red">NIEZGODNE: job 4f43f64f: FAILED / INTERRUPTED (oczekiwano COMPLETED / PASSED)</span>
- <span style="color:red">NIEPOTWIERDZONE: brak dowodu: wyniki optymalizacji (XML) (None)</span>

### S3-run1: <span style="color:red">**NIEPOTWIERDZONE**</span>

- task `7afe4510-1a64-4b6d-b89e-996f1c95f691`, job `c7d0bd533c8c40e9a9abfcbc851fefac`, run `9538fbd4159548b6a9720b6ea7ef383a`, COMPLETED / PASSED
- <span style="color:red">NIEPOTWIERDZONE: porównanie z optymalizacją S3-map: optymalizacja niepotwierdzona</span>
- prowizja USA_500_Index_2: 0.0 USD/lot/stronę (stock_index_cfd, z profilu)
- prowizja XAUUSD_2: 3.0 USD/lot/stronę (precious_metals, z profilu)
- finansowanie historyczne: 920 zamknięć, dzienna stopa z data/fred/DFF.csv + marża; swap −789,39 zamiast swapu testera −697,17
