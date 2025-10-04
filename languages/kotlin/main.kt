/**
 * Тест производительности Kotlin
 * Алгоритмы для сравнения скорости языков программирования
 */

import kotlin.random.Random
import kotlin.system.measureTimeMillis
import kotlin.system.measureNanoTime

// Быстрая сортировка (используем встроенную сортировку)
fun quicksortOptimized(arr: IntArray) {
    arr.sort() // Kotlin's sort is highly optimized
}

// Решето Эратосфена для поиска простых чисел (оптимизированное)
fun sieveOfEratosthenesOptimized(n: Int): List<Int> {
    if (n < 2) {
        return emptyList()
    }
    
    val isPrime = BooleanArray(n + 1) { true }
    isPrime[0] = false
    isPrime[1] = false
    
    // Оптимизация: проверяем только нечетные числа
    for (i in 3..kotlin.math.sqrt(n.toDouble()).toInt() step 2) {
        if (isPrime[i]) {
            for (j in (i * i)..n step i) {
                isPrime[j] = false
            }
        }
    }
    
    val primes = mutableListOf<Int>()
    primes.add(2) // Добавляем 2
    for (i in 3..n step 2) {
        if (isPrime[i]) {
            primes.add(i)
        }
    }
    
    return primes
}

// Вычисление n-го числа Фибоначчи (итеративное)
fun fibonacciIterative(n: Int): Long {
    if (n <= 1) {
        return n.toLong()
    }
    
    var a: Long = 0
    var b: Long = 1
    
    for (i in 2..n) {
        val temp = a + b
        a = b
        b = temp
    }
    
    return b
}

// Умножение матриц (блочное умножение для лучшей локальности кэша)
fun matrixMultiplyOptimized(a: Array<IntArray>, b: Array<IntArray>): Array<IntArray> {
    val rowsA = a.size
    val colsA = a[0].size
    val rowsB = b.size
    val colsB = b[0].size
    
    require(colsA == rowsB) { "Несовместимые размеры матриц" }
    
    val result = Array(rowsA) { IntArray(colsB) }
    
    // Оптимизация: блочное умножение для лучшей локальности кэша
    val BLOCK_SIZE = 32
    
    for (ii in 0 until rowsA step BLOCK_SIZE) {
        for (jj in 0 until colsB step BLOCK_SIZE) {
            for (kk in 0 until colsA step BLOCK_SIZE) {
                val iEnd = minOf(ii + BLOCK_SIZE, rowsA)
                val jEnd = minOf(jj + BLOCK_SIZE, colsB)
                val kEnd = minOf(kk + BLOCK_SIZE, colsA)
                
                for (i in ii until iEnd) {
                    for (k in kk until kEnd) {
                        val aik = a[i][k]
                        for (j in jj until jEnd) {
                            result[i][j] += aik * b[k][j]
                        }
                    }
                }
            }
        }
    }
    
    return result
}

fun runPerformanceTests() {
    println("🟣 Тест производительности Kotlin (ОПТИМИЗИРОВАННЫЙ)")
    println("==================================================")
    
    // Тест 1: Быстрая сортировка
    println("\n1. Тест быстрой сортировки (встроенная sort)")
    val sizes = listOf(1000, 5000, 10000)
    for (size in sizes) {
        val arr = IntArray(size) { Random.nextInt(1, 1001) }
        
        val elapsed = measureTimeMillis {
            quicksortOptimized(arr)
        }
        
        println("   Размер ${size.toString().padStart(5)}: ${elapsed / 1000.0} сек")
    }
    
    // Тест 2: Поиск простых чисел
    println("\n2. Тест поиска простых чисел (оптимизированное решето Эратосфена)")
    val limits = listOf(10000, 50000, 100000)
    for (limit in limits) {
        val elapsed = measureTimeMillis {
            sieveOfEratosthenesOptimized(limit)
        }
        
        val primes = sieveOfEratosthenesOptimized(limit)
        println("   Лимит ${limit.toString().padStart(6)}: ${elapsed / 1000.0} сек (найдено ${primes.size} простых чисел)")
    }
    
    // Тест 3: Числа Фибоначчи
    println("\n3. Тест чисел Фибоначчи")
    val fibonacciNums = listOf(30, 35, 40)
    for (n in fibonacciNums) {
        val elapsed = measureTimeMillis {
            fibonacciIterative(n)
        }
        
        val result = fibonacciIterative(n)
        println("   F(${n.toString().padStart(2)}): ${elapsed / 1000.0} сек (результат: $result)")
    }
    
    // Тест 4: Умножение матриц
    println("\n4. Тест умножения матриц (блочное умножение)")
    val matrixSizes = listOf(100, 200, 300)
    for (size in matrixSizes) {
        val a = Array(size) { IntArray(size) { Random.nextInt(1, 11) } }
        val b = Array(size) { IntArray(size) { Random.nextInt(1, 11) } }
        
        val elapsed = measureTimeMillis {
            matrixMultiplyOptimized(a, b)
        }
        
        println("   Матрица ${size}x${size}: ${elapsed / 1000.0} сек")
    }
}

fun main() {
    val totalElapsed = measureTimeMillis {
        runPerformanceTests()
    }
    
    println("\n⏱️  Общее время выполнения алгоритмов: ${totalElapsed / 1000.0} сек")
}

