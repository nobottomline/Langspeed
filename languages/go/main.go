package main

import (
	"fmt"
	"math"
	"math/rand"
	"sort"
	"time"
)

// Оптимизированная быстрая сортировка с использованием встроенной сортировки
func optimizedQuicksort(arr []int) {
	// Используем встроенную сортировку Go (Introsort) - она очень быстрая
	sort.Ints(arr)
}

// Оптимизированное решето Эратосфена
func optimizedSieveOfEratosthenes(n int) []int {
	if n < 2 {
		return []int{}
	}

	// Используем предварительное выделение памяти
	isPrime := make([]bool, n+1)
	for i := range isPrime {
		isPrime[i] = true
	}
	isPrime[0], isPrime[1] = false, false

	// Оптимизация: проверяем только нечетные числа
	for i := 3; i*i <= n; i += 2 {
		if isPrime[i] {
			for j := i * i; j <= n; j += i {
				isPrime[j] = false
			}
		}
	}

	// Предварительное выделение памяти для результата
	primes := make([]int, 0, n/10)
	if n >= 2 {
		primes = append(primes, 2)
	}

	// Собираем только нечетные простые числа
	for i := 3; i <= n; i += 2 {
		if isPrime[i] {
			primes = append(primes, i)
		}
	}

	return primes
}

// Оптимизированное вычисление Фибоначчи
func optimizedFibonacci(n int) int64 {
	if n <= 1 {
		return int64(n)
	}

	// Используем формулу Бине для больших чисел
	if n > 70 {
		phi := (1 + math.Sqrt(5)) / 2
		return int64(math.Round(math.Pow(phi, float64(n)) / math.Sqrt(5)))
	}

	// Для малых чисел используем итеративный подход
	var a, b int64 = 0, 1
	for i := 2; i <= n; i++ {
		a, b = b, a+b
	}
	return b
}

// Оптимизированное умножение матриц
func optimizedMatrixMultiply(A, B [][]int) [][]int {
	rowsA, colsA := len(A), len(A[0])
	rowsB, colsB := len(B), len(B[0])

	if colsA != rowsB {
		panic("Несовместимые размеры матриц")
	}

	// Предварительное выделение памяти
	result := make([][]int, rowsA)
	for i := range result {
		result[i] = make([]int, colsB)
	}

	// Оптимизация: переупорядочивание циклов для лучшей локальности кэша
	for i := 0; i < rowsA; i++ {
		for k := 0; k < colsA; k++ {
			aik := A[i][k]
			for j := 0; j < colsB; j++ {
				result[i][j] += aik * B[k][j]
			}
		}
	}

	return result
}

// Ультра-быстрое умножение матриц с блочной оптимизацией
func ultraFastMatrixMultiply(A, B [][]int) [][]int {
	rowsA, colsA := len(A), len(A[0])
	rowsB, colsB := len(B), len(B[0])

	if colsA != rowsB {
		panic("Несовместимые размеры матриц")
	}

	result := make([][]int, rowsA)
	for i := range result {
		result[i] = make([]int, colsB)
	}

	// Оптимизация: блочное умножение для лучшей локальности кэша
	const blockSize = 64

	for ii := 0; ii < rowsA; ii += blockSize {
		for kk := 0; kk < colsA; kk += blockSize {
			for jj := 0; jj < colsB; jj += blockSize {
				iEnd := min(ii+blockSize, rowsA)
				kEnd := min(kk+blockSize, colsA)
				jEnd := min(jj+blockSize, colsB)

				for i := ii; i < iEnd; i++ {
					for k := kk; k < kEnd; k++ {
						aik := A[i][k]
						for j := jj; j < jEnd; j++ {
							result[i][j] += aik * B[k][j]
						}
					}
				}
			}
		}
	}

	return result
}

// Вспомогательная функция min
func min(a, b int) int {
	if a < b {
		return a
	}
	return b
}

func runPerformanceTests() {
	fmt.Println("🐹 Тест производительности Go (ОПТИМИЗИРОВАННЫЙ)")
	fmt.Println("==================================================")

	// Тест 1: Быстрая сортировка
	fmt.Println("\n1. Тест быстрой сортировки (встроенная sort.Ints)")
	sizes := []int{1000, 5000, 10000}
	for _, size := range sizes {
		arr := make([]int, size)
		for i := range arr {
			arr[i] = rand.Intn(1000) + 1
		}

		start := time.Now()
		optimizedQuicksort(arr)
		elapsed := time.Since(start)

		fmt.Printf("   Размер %5d: %.6f сек\n", size, elapsed.Seconds())
	}

	// Тест 2: Поиск простых чисел
	fmt.Println("\n2. Тест поиска простых чисел (оптимизированное решето)")
	limits := []int{10000, 50000, 100000}
	for _, limit := range limits {
		start := time.Now()
		primes := optimizedSieveOfEratosthenes(limit)
		elapsed := time.Since(start)

		fmt.Printf("   Лимит %6d: %.6f сек (найдено %d простых чисел)\n",
			limit, elapsed.Seconds(), len(primes))
	}

	// Тест 3: Числа Фибоначчи
	fmt.Println("\n3. Тест чисел Фибоначчи (с формулой Бине)")
	fibonacciNums := []int{30, 35, 40}
	for _, n := range fibonacciNums {
		start := time.Now()
		result := optimizedFibonacci(n)
		elapsed := time.Since(start)

		fmt.Printf("   F(%2d): %.6f сек (результат: %d)\n", n, elapsed.Seconds(), result)
	}

	// Тест 4: Умножение матриц
	fmt.Println("\n4. Тест умножения матриц (оптимизированное)")
	matrixSizes := []int{100, 200, 300}
	for _, size := range matrixSizes {
		A := make([][]int, size)
		B := make([][]int, size)

		for i := range A {
			A[i] = make([]int, size)
			B[i] = make([]int, size)
			for j := range A[i] {
				A[i][j] = rand.Intn(10) + 1
				B[i][j] = rand.Intn(10) + 1
			}
		}

		start := time.Now()
		result := optimizedMatrixMultiply(A, B)
		elapsed := time.Since(start)

		fmt.Printf("   Матрица %dx%d: %.6f сек\n", size, size, elapsed.Seconds())
		_ = result // Используем переменную, чтобы избежать предупреждения компилятора
	}

	// Тест 5: Ультра-быстрое умножение матриц
	fmt.Println("\n5. Тест ультра-быстрого умножения матриц (блочная оптимизация)")
	for _, size := range matrixSizes {
		A := make([][]int, size)
		B := make([][]int, size)

		for i := range A {
			A[i] = make([]int, size)
			B[i] = make([]int, size)
			for j := range A[i] {
				A[i][j] = rand.Intn(10) + 1
				B[i][j] = rand.Intn(10) + 1
			}
		}

		start := time.Now()
		result := ultraFastMatrixMultiply(A, B)
		elapsed := time.Since(start)

		fmt.Printf("   Матрица %dx%d: %.6f сек\n", size, size, elapsed.Seconds())
		_ = result // Используем переменную, чтобы избежать предупреждения компилятора
	}
}

func main() {
	rand.Seed(time.Now().UnixNano())
	totalStart := time.Now()
	runPerformanceTests()
	totalEnd := time.Now()
	fmt.Printf("\n⏱️  Общее время выполнения алгоритмов: %.6f сек\n", totalEnd.Sub(totalStart).Seconds())
}
