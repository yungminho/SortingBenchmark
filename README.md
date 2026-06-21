# Projekt Zaliczeniowy: Benchmarking Algorytmów Sortowania w Fortranie

## Opis projektu
Projekt ten jest narzędziem do profilowania i analizy wydajności klasycznych algorytmów sortowania. 
Został napisany w języku Fortran i w praktyce ukazuje różnice w złożoności obliczeniowej między prostymi metodami 
(O(N<sup>2</sup>)) a bardziej zaawansowanymi algorytmami (O(N log N)).

W ramach benchmarku zaimplementowano trzy algorytmy:
- **Bubble Sort** (Sortowanie bąbelkowe)
- **Insertion Sort** (Sortowanie przez wstawianie)
- **Quick Sort** (Sortowanie szybkie)

Program generuje losowe tablice danych o rozmiarach od 5000 do 50000 elementów (z krokiem co 5000) i mierzy czas ich sortowania w sekundach. 
Ostateczne wyniki są zapisywane w formacie CSV, a za ich wizualizację odpowiada Gnuplot.

## Struktura plików
- `benchmark_sortowania.f90` - Główny kod źródłowy zawierający definicje algorytmów (jako moduł `ModulSortowania`) oraz program testujący, który zbiera pomiary czasowe.
- `wykres.gnu` - Skrypt konfiguracyjny narzędzia Gnuplot, który określa sposób rysowania wykresu (użyta została skala logarytmiczna dla osi Y).
- `Makefile` - Skrypt automatyzujący proces kompilacji, uruchamiania programu oraz wywoływania Gnuplota.
- `wyniki_benchmarku.csv` - *(Generowany automatycznie)* Plik z zebranymi czasami wykonania w formacie wspieranym przez arkusze kalkulacyjne i programy rysujące.
- `wykres_sortowania.png` - *(Generowany automatycznie)* Ostateczna, graficzna reprezentacja wyników wydajności algorytmów.

## Wymagania systemowe
Aby móc uruchomić projekt konieczne jest posiadanie poniższego oprogramowania:
- Kompilator **gfortran**
- Narzędzie **make**
- Program **gnuplot**

## Instrukcja uruchomienia
Dzięki wykorzystaniu pliku `Makefile`, cały ciąg operacji sprowadzony jest do minimum.

0. Należy otworzyć terminal w katalogu zawierającym pliki projektu.
1. Następnie wpisać poniższe polecenie i zatwierdzić klawiszem Enter:
```
make
```
2. Zostaną wówczas automatycznie wykonane następujące kroki:
- Kompilacja kodu w języku Fortran z użyciem flagi maksymalnej optymalizacji poziomu trzeciego (`-O3`).
- Uruchomienie skompilowanego pliku `benchmark_program` (na ekranie zostaną wyświetlone komunikaty o kolejnych rozmiarach tablicy, a w tle utworzony zostanie plik `wyniki_benchmarku.csv`).
- Wywołanie programu Gnuplot dla pliku konfiguracyjnego `wykres.gnu`, w wyniku czego w folderze roboczym wygenerowany zostanie plik `wykres_sortowania.png`.

## Czyszczenie środowiska
W celu usunięcia z katalogu projektu wszystkich wygenerowanych plików wykonywalnych, plików z danymi pobocznymi oraz wykresów, należy skorzystać z przygotowanej reguły czyszczącej, wprowadzając polecenie:
```
make clean
```

## Szczegóły implementacji i wykres
Otrzymany w wyniku działania programu wykres domyślnie wykorzystuje skalę logarytmiczną na osi pionowej (Y) reprezentującej czas. 
Zabieg ten jest kluczowy dla czytelności wizualizacji, z uwagi na drastyczne różnice w czasie wykonywania poszczególnych algorytmów. 
Sortowanie Quick Sort dla próby rzędu 50 000 elementów jest wysoce zoptymalizowane, co skutkuje czasem wykonania w okolicach 0.001 s (w zależności od mocy obliczeniowej oraz rozdzielczości zegara procesora), podczas gdy metoda bąbelkowa wymaga na to samo zadanie wielokrotnie dłuższego czasu. 
Zastosowanie skali logarytmicznej jest zatem niezbędne do prawidłowego zobrazowania wszystkich krzywych na jednym wykresie.
