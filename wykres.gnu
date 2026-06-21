set datafile separator ","

set terminal pngcairo size 800,600 enhanced font 'Arial,12'
set output 'wykres_sortowania.png'

set title 'Porównanie wydajności algorytmów sortowania (Skala Logarytmiczna)'
set xlabel 'Rozmiar tablicy (N)'
set ylabel 'Czas wykonania (sekundy)'

set logscale y
set format y "%g"

set key left top

plot 'wyniki_benchmarku.csv' skip 1 using 1:2 with linespoints lw 2 dt 1 title 'Bubble Sort', \
     'wyniki_benchmarku.csv' skip 1 using 1:3 with linespoints lw 2 dt 2 title 'Insertion Sort', \
     'wyniki_benchmarku.csv' skip 1 using 1:4 with linespoints lw 3 dt 1 title 'Quick Sort'