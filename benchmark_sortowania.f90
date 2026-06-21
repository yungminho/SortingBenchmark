MODULE ModulSortowania
    IMPLICIT NONE
CONTAINS

    SUBROUTINE BubbleSort(A, N)
        REAL, INTENT(INOUT) :: A(:)
        INTEGER, INTENT(IN) :: N
        INTEGER :: i, j
        REAL :: temp
        LOGICAL :: swapped

        DO i = 1, N - 1
            swapped = .FALSE.
            DO j = 1, N - i
                IF (A(j) > A(j+1)) THEN
                    temp = A(j)
                    A(j) = A(j+1)
                    A(j+1) = temp
                    swapped = .TRUE.
                END IF
            END DO
            IF (.NOT. swapped) EXIT
        END DO
    END SUBROUTINE BubbleSort

    SUBROUTINE InsertionSort(A, N)
        REAL, INTENT(INOUT) :: A(:)
        INTEGER, INTENT(IN) :: N
        INTEGER :: i, j
        REAL :: key

        DO i = 2, N
            key = A(i)
            j = i - 1

            DO WHILE (j >= 1)
                IF (A(j) > key) THEN
                    A(j+1) = A(j)
                    j = j - 1
                ELSE
                    EXIT
                END IF
            END DO
            A(j+1) = key
        END DO
    END SUBROUTINE InsertionSort

    RECURSIVE SUBROUTINE QuickSort(A, low, high)
        REAL, INTENT(INOUT) :: A(:)
        INTEGER, INTENT(IN) :: low, high
        INTEGER :: pivot_idx

        IF (low < high) THEN
            CALL Partition(A, low, high, pivot_idx)
            CALL QuickSort(A, low, pivot_idx - 1)
            CALL QuickSort(A, pivot_idx + 1, high)
        END IF
    END SUBROUTINE QuickSort

    SUBROUTINE Partition(A, low, high, pivot_idx)
        REAL, INTENT(INOUT) :: A(:)
        INTEGER, INTENT(IN) :: low, high
        INTEGER, INTENT(OUT) :: pivot_idx
        REAL :: pivot, temp
        INTEGER :: i, j

        pivot = A(high)
        i = low - 1

        DO j = low, high - 1
            IF (A(j) <= pivot) THEN
                i = i + 1
                temp = A(i)
                A(i) = A(j)
                A(j) = temp
            END IF
        END DO

        temp = A(i+1)
        A(i+1) = A(high)
        A(high) = temp
        pivot_idx = i + 1
    END SUBROUTINE Partition

END MODULE ModulSortowania

PROGRAM BenchmarkProgram
    USE ModulSortowania
    IMPLICIT NONE

    INTEGER :: N, iter, max_N, step_N
    REAL, ALLOCATABLE :: array_original(:), array_test(:)

    INTEGER :: count_start, count_stop, count_rate
    REAL :: time_bubble, time_insertion, time_quick

    max_N = 50000
    step_N = 5000

    CALL SYSTEM_CLOCK(COUNT_RATE=count_rate)

    OPEN(UNIT=10, FILE='wyniki_benchmarku.csv', STATUS='REPLACE', ACTION='WRITE')
    WRITE(10, '(A)') "Rozmiar(N),BubbleSort(s),InsertionSort(s),QuickSort(s)"

    PRINT *, "Rozpoczynam benchmark algorytmow sortowania..."
    PRINT *, "Zapisywanie wynikow do pliku: wyniki_benchmarku.csv"
    PRINT *, "--------------------------------------------------------"

    DO N = step_N, max_N, step_N
        PRINT *, "Testuje rozmiar N = ", N

        ALLOCATE(array_original(N))
        ALLOCATE(array_test(N))

        CALL RANDOM_NUMBER(array_original)

       array_test = array_original
       CALL SYSTEM_CLOCK(count_start)
       CALL BubbleSort(array_test, N)
       CALL SYSTEM_CLOCK(count_stop)
       time_bubble = REAL(count_stop - count_start) / REAL(count_rate)

        array_test = array_original
        CALL SYSTEM_CLOCK(count_start)
        CALL InsertionSort(array_test, N)
        CALL SYSTEM_CLOCK(count_stop)
        time_insertion = REAL(count_stop - count_start) / REAL(count_rate)

        array_test = array_original
        CALL SYSTEM_CLOCK(count_start)
        CALL QuickSort(array_test, 1, N)
        CALL SYSTEM_CLOCK(count_stop)
        time_quick = REAL(count_stop - count_start) / REAL(count_rate)

        WRITE(10, '(I8, A, F10.5, A, F10.5, A, F10.5)') &
                N, ",", time_bubble, ",", time_insertion, ",", time_quick

        DEALLOCATE(array_original)
        DEALLOCATE(array_test)
    END DO

    CLOSE(10)
    PRINT *, "--------------------------------------------------------"
    PRINT *, "Koniec. Wyniki zostaly poprawnie zapisane."

END PROGRAM BenchmarkProgram