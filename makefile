FC = gfortran
FLAGS = -O3

all: wykres_sortowania.png

wykres_sortowania.png: wyniki_benchmarku.csv
	gnuplot wykres.gnu
	@echo "Wykres zostal wygenerowany: wykres_sortowania.png"

wyniki_benchmarku.csv: benchmark_program
	./benchmark_program

benchmark_program: benchmark_sortowania.f90
	$(FC) $(FLAGS) -o benchmark_program benchmark_sortowania.f90

clean:
	rm -f benchmark_program wyniki_benchmarku.csv wykres_sortowania.png