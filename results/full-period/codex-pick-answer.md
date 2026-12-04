# Koszyk XAUUSD–US500. Wynik analizy

**Żadnej z 2 236 konfiguracji nie wybrałbym do handlu realnym kapitałem.** Regułę kwalifikacji spełniają 1 403 punkty, z czego 926 to centra plateau. Tylko 141 centrów utrzymuje obsunięcie kapitału (DD) do 30% we wszystkich czterech blokach zarówno w centrum, jak i u każdego bezpośredniego sąsiada. Wśród tych 141 najlepszy wynik dla najgorszej kombinacji bloku i ustawienia wynosi zaledwie 218,59 USD z depozytu 10 000 USD. Jedną rodzinę wskazuję do testu poza próbą.

## 1. Wyniki reguły wiążącej

W każdym bloku było 2 319 wierszy (1 320 + 675 + 324) i 2 236 różnych zestawów pięciu parametrów. We wszystkich 83 powtórzeniach w każdym bloku zgadzają się dokładnie wartości liczbowe Custom, Profit, EquityDDpct i Trades. Każdy punkt liczę raz na blok. Wskaźnik Custom to zysk netto podzielony przez maksymalne DD w USD.

| Blok | Custom kup i trzymaj | Punkty z wyższym Custom | Stop-out | DD > 30% |
|---|---:|---:|---:|---:|
| S1 | 0,5285 | 2 048 | 5 | 38 |
| S2 | 0,5560 | 2 152 | 14 | 81 |
| S3 | 0,3597 | 1 865 | 362 | 1 067 |
| C4 | 0,02957 | 1 454 | 782 | 1 881 |

**Stop-out w co najmniej jednym bloku wystąpił w 828 punktach.** Spośród 1 408 ocalałych punktów 1 403 pobiły odniesienie w co najmniej 3 z 4 bloków. Kod −10 nie wystąpił. Dla 926 centrów kwalifikował się również każdy obliczony sąsiad odległy o jeden krok na jednej osi (mnożnik, próg i TP po 0,25, dywergencja po 1,5). Sąsiedztwo obejmuje połączone siatki w tym samym trybie. Na brzegu uwzględniam tylko obliczone punkty. Wcześniejsze zamrożone kryterium przeszło 460 punktów, w tym 417 centrów.

## 2. Które parametry zmieniają ryzyko

Porównania poniżej pochodzą z pierwotnej, pełnej siatki. Każda para poziomów ma identyczny rozkład pozostałych czterech parametrów. Liczby po obu stronach ukośnika odpowiadają poziomom w podanej kolejności.

| Parametr i porównane poziomy | Punktów na poziom | Stop-out S3 | Stop-out C4 | Centra plateau |
|---|---:|---:|---:|---:|
| Próg dokładki 0,5% / 3% | 120 | 103 / 5 | 104 / 7 | 0 / 65 |
| Mnożnik 1 / 2 | 264 | 9 / 108 | 51 / 223 | 132 / 1 |
| Dywergencja 0% / 3% | 440 | 235 / 62 | 272 / 206 | 54 / 100 |
| Tryb 0 / 1 | 660 | 180 / 178 | 337 / 352 | 118 / 116 |
| TP 0,25% / 1% | 330 | 79 / 95 | 184 / 162 | 51 / 63 |

Największe różnice wiążą się z częstością i wielkością dokładek. Przy małym progu długa pozycja narasta już podczas niewielkiego spadku, a mnożnik 2 podwaja wielkość każdej kolejnej dokładki. Dodatnia dywergencja pomagała szczególnie w S3. Włącza też wyjście na zero po dokładce, więc danych nie można użyć do rozdzielenia efektów tych dwóch wyjść. Zmiana trybu ma mniejszy wpływ na łączne liczby, a zmiana TP działa w różnych kierunkach w S3 i C4.

| Siatka | Punkty | Stop-out S3 | Stop-out C4 | DD > 30% w C4 | Kwalifikacje | Centra |
|---|---:|---:|---:|---:|---:|---:|
| Pierwotna | 1 320 | 358 | 689 | 1 296 | 584 | 234 |
| Rozszerzenie 1 | 675 | 4 | 111 | 594 | 562 | 426 |
| Rozszerzenie 2 | 324 | 0 | 0 | 66 | 322 | 312 |

W rozszerzeniu 2 połączenie trybu 0, progu 4–6%, mnożnika 1–1,25 i dywergencji 6–9% przetrwało oba trudne bloki. Mimo to 66 z 324 punktów przekroczyło limit DD operatora w C4. Rozszerzenia zmieniają kilka parametrów naraz, a wspólne punkty figurują w każdym odpowiednim wierszu tej tabeli.

## 3. Dodatkowe kryteria odporności

Własne progi przyjmuję na potrzeby tej analizy. „Lokalnie” oznacza centrum oraz wszystkich jego bezpośrednich sąsiadów w każdym bloku. Warunki nakładam kolejno.

| Warunek | Uzasadnienie | Pozostałe centra |
|---|---|---:|
| Centrum według reguły wiążącej | Kwalifikacja utrzymuje się po zmianie jednego parametru | 926 |
| Lokalnie maks. DD ≤ 30% | Limit ryzyka operatora także po przesunięciu nastawy | 141 |
| Lokalnie min. 30 transakcji na blok | Minimalna aktywność w każdym okresie | 2 |
| Od centrum do najbliższego stop-outu ≥ 3 kroki | Bufor również wobec zmiany dwóch nastaw o krok | 2 |
| Co najmniej 6 z 8 możliwych sąsiadów | Ograniczenie przewagi punktów na słabo zbadanym brzegu | 1 |
| Lokalnie Custom powyżej odniesienia w 4 z 4 bloków | Dodatnia przewaga również w najsłabszym bloku | 1 |
| Lokalnie min. 500 USD netto na blok | Wymóg zarobienia co najmniej 5% depozytu nawet w najsłabszym przypadku | **0** |

Odległość to najkrótsza ścieżka po obliczonych punktach w tym samym trybie do ustawienia ze stop-outem w dowolnym bloku. Próg 500 USD mierzy wynik za cały blok. Jest to własny wymóg ekonomiczny, odrębny od rocznego celu względem DCA. Samo zastosowanie go zaraz po limicie DD również eliminuje wszystkie 141 centrów.

## 4. Jedna rodzina do dalszego testu

**Mnożnik 1,00 · tryb 0 · próg dokładki 4,50% · TP koszyka 0,75% · dywergencja 7,50%.** Stała wielkość dokładek i szeroki próg ograniczają narastanie pozycji. To jedyne centrum spełniające pierwsze sześć warunków z tabeli. Ma 6 obliczonych sąsiadów i leży 9 kroków od najbliższego zaobserwowanego stop-outu.

| Blok | Custom centrum | DD centrum | Zysk netto USD | Transakcje |
|---|---:|---:|---:|---:|
| S1 | 0,7815 | 2,72% | 218,59 | 32 |
| S2 | 2,1563 | 2,87% | 640,24 | 96 |
| S3 | 0,6068 | 19,53% | 1 450,36 | 230 |
| C4 | 0,7318 | 25,28% | 2 201,80 | 110 |

**Najsłabszy sąsiad według przewagi Custom** ma TP 1,00% i pozostałe parametry jak centrum. W S3 osiąga Custom 0,5705 wobec 0,3597 dla koszyka (+0,2108), DD 19,72%, zysk 1 369,95 USD i 184 transakcje. Najsłabsza przewaga, największe DD i najmniejszy zysk wypadają przy różnych ustawieniach. Podniesienie mnożnika do 1,25 daje DD 29,43% w C4, zaledwie 0,57 pkt proc. poniżej limitu. Obniżenie progu dokładki do 4,25% daje w S1 tylko 215,43 USD. To ostatnie ograniczenie przesądza o odrzuceniu rodziny.

## 5. Granice wniosku

Wybór spośród 2 236 powiązanych konfiguracji podbija obserwowany wynik zwycięzcy. C4 z 2026 r. uczestniczył w selekcji i jest już częścią próby. Cztery rozłączne bloki różnej długości startują od świeżego depozytu. Ich wyniki nie odtwarzają ciągłej ścieżki kapitału ani obsunięcia koszyka przeniesionego między okresami. Transakcje wewnątrz jednego koszyka są zależne, a kilka transakcji może wynikać z jednej decyzji o dokładce.

Odniesieniem dla Custom jest pasywny koszyk złota i indeksu. Do oceny celu **+4 pkt proc. rocznie względem miesięcznego DCA w S&P 500 przy DD ≤ 30%** brakuje szeregu wpłat, wyników DCA i porównywalnej ścieżki kapitału strategii. Główne ryzyko wynika z tego, że długotrwały wspólny spadek obu nóg bez stop-lossu może zwiększać ekspozycję aż do przymusowego zamknięcia. Dziewięć kroków w przestrzeni parametrów nie mierzy prawdopodobieństwa takiego zdarzenia.

## Aneks. Skrypt obliczeniowy w Pythonie

```python
import csv
from collections import Counter, deque, namedtuple
from pathlib import Path

blocks = ("S1", "S2", "S3", "C4")
bench = (0.5285, 0.5560, 0.3597, 0.02957)
inputs = ("InpMultiplier", "InpAddTriggerMode", "InpAddTriggerPct",
          "InpBasketTPPct", "InpDivergencePct")
Row = namedtuple("Row", "ratio profit dd trades")
data, grids = [], []
for block in blocks:
    rows, sources = {}, {}
    with Path(block + ".csv").open() as f:
        for r in csv.DictReader(f):
            p = tuple(float(r[k]) for k in inputs)
            v = Row(float(r["Custom"]), float(r["Profit"]),
                    float(r["EquityDDpct"]), int(r["Trades"]))
            if p in rows:
                assert rows[p] == v, (block, p)
            g = sources.setdefault(r["Grid"], set())
            assert p not in g
            g.add(p)
            rows[p] = v
    print(block, [len(g) for g in sources.values()], len(rows))
    data.append(rows)
    grids.append(sources)

points = set(data[0])
assert all(set(d) == points for d in data)
def result(p):
    return [d[p] for d in data]

def neighbours(p):
    for i, step in ((0, 0.25), (2, 0.25), (3, 0.25), (4, 1.5)):
        for delta in (-step, step):
            q = p[:i] + (p[i] + delta,) + p[i+1:]
            if q in points:
                yield q

adj = {p: set(neighbours(p)) for p in points}
stops = [{p for p,v in d.items() if v.ratio == -100} for d in data]
bad = set.union(*stops)
def wins(p):
    return sum(v.ratio > b for v,b in zip(result(p), bench))
qual = {p for p in points - bad if wins(p) >= 3}
centres = {p for p in qual if adj[p] <= qual}
def frozen(p):
    vs = result(p)
    return (p not in bad and max(v.dd for v in vs) <= 35
            and min(v.profit for v in vs) >= -1000
            and sum(v.profit for v in vs) > 0)

print("stop", list(map(len, stops)), len(bad), "no basket",
      [sum(v.ratio == -10 for v in d.values()) for d in data])
print("qual, centres, frozen(all/centres)", len(qual), len(centres),
      sum(map(frozen, points)), sum(map(frozen, centres)))
for d,s,b in zip(data, stops, bench):
    print("wins, DD>30", sum(v.ratio > b for v in d.values()),
          sum(v.dd > 30 for v in d.values()))

dist = dict.fromkeys(bad, 0)
queue = deque(bad)
while queue:
    p = queue.popleft()
    for q in adj[p]:
        if q not in dist:
            dist[q] = dist[p] + 1
            queue.append(q)

def group(ps):
    return (len(ps), len(ps & stops[2]), len(ps & stops[3]),
            sum(data[3][p].dd > 30 for p in ps), len(ps & qual),
            len(ps & centres))

for name, ps in grids[0].items():
    print(name, group(ps))
original = grids[0]["s1"]
for i in (0, 1, 2, 3, 4):
    for x in sorted({p[i] for p in original}):
        print(inputs[i], x, group({p for p in original if p[i] == x}))

Score = namedtuple("Score", "dd profit trades edge")
def score(ps):
    values = [(v, b) for p in ps for v,b in zip(result(p), bench)]
    return Score(max(v.dd for v,b in values), min(v.profit for v,b in values),
                 min(v.trades for v,b in values), min(v.ratio-b for v,b in values))

local = {p: score(adj[p] | {p}) for p in centres}
pool = centres.copy()
for label, criterion in [
    ("DD", lambda p: local[p].dd <= 30),
    ("trades", lambda p: local[p].trades >= 30),
    ("distance", lambda p: dist.get(p, float("inf")) >= 3),
    ("coverage", lambda p: len(adj[p]) >= 6),
    ("edge", lambda p: local[p].edge > 0),
]:
    pool = {p for p in pool if criterion(p)}
    print(label, len(pool))
    if label == "DD":
        print("best local USD", max(local[p].profit for p in pool))
print("USD >= 500", sum(local[p].profit >= 500 for p in pool))

def details(p):
    print("pick", p, result(p), len(adj[p]), dist.get(p), local[p])
    q = min(adj[p], key=lambda q: (score([q]).edge, q))
    print("weak", q, result(q), score([q]))
for p in sorted(pool):
    details(p)
    ns = adj[p] | {p}
    print("worst DD", max((d[q].dd, block, q)
                          for q in ns for block,d in zip(blocks, data)))
    print("worst USD", min((d[q].profit, block, q)
                           for q in ns for block,d in zip(blocks, data)))
```
