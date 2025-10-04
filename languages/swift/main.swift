#!/usr/bin/env swift

import Foundation

// Быстрая сортировка (используем встроенную сортировку)
func quicksortOptimized(_ arr: inout [Int]) {
    arr.sort() // Swift's sort is highly optimized (Introsort)
}

// Решето Эратосфена для поиска простых чисел (оптимизированное)
func sieveOfEratosthenesOptimized(_ n: Int) -> [Int] {
    if n < 2 {
        return []
    }
    
    var isPrime = Array(repeating: true, count: n + 1)
    isPrime[0] = false
    isPrime[1] = false
    
    // Оптимизация: проверяем только нечетные числа
    for i in stride(from: 3, through: Int(sqrt(Double(n))), by: 2) {
        if isPrime[i] {
            for j in stride(from: i * i, through: n, by: i) {
                isPrime[j] = false
            }
        }
    }
    
    var primes: [Int] = []
    primes.append(2) // Добавляем 2
    for i in stride(from: 3, through: n, by: 2) {
        if isPrime[i] {
            primes.append(i)
        }
    }
    
    return primes
}

// Вычисление n-го числа Фибоначчи (итеративное)
func fibonacciIterative(_ n: Int) -> Int64 {
    if n <= 1 {
        return Int64(n)
    }
    
    var a: Int64 = 0
    var b: Int64 = 1
    
    for _ in 2...n {
        let temp = a + b
        a = b
        b = temp
    }
    
    return b
}

// Умножение матриц (блочное умножение для лучшей локальности кэша)
func matrixMultiplyOptimized(_ a: [[Int]], _ b: [[Int]]) -> [[Int]] {
    let rowsA = a.count
    let colsA = a[0].count
    let rowsB = b.count
    let colsB = b[0].count
    
    guard colsA == rowsB else {
        fatalError("Несовместимые размеры матриц")
    }
    
    var result = Array(repeating: Array(repeating: 0, count: colsB), count: rowsA)
    
    // Оптимизация: блочное умножение для лучшей локальности кэша
    let BLOCK_SIZE = 32
    
    for ii in stride(from: 0, to: rowsA, by: BLOCK_SIZE) {
        for jj in stride(from: 0, to: colsB, by: BLOCK_SIZE) {
            for kk in stride(from: 0, to: colsA, by: BLOCK_SIZE) {
                let iEnd = min(ii + BLOCK_SIZE, rowsA)
                let jEnd = min(jj + BLOCK_SIZE, colsB)
                let kEnd = min(kk + BLOCK_SIZE, colsA)
                
                for i in ii..<iEnd {
                    for k in kk..<kEnd {
                        let aik = a[i][k]
                        for j in jj..<jEnd {
                            result[i][j] += aik * b[k][j]
                        }
                    }
                }
            }
        }
    }
    
    return result
}

func runPerformanceTests() {
    print("🦉 Тест производительности Swift (ОПТИМИЗИРОВАННЫЙ)")
    print("==================================================")
    
    // Тест 1: Быстрая сортировка
    print("\n1. Тест быстрой сортировки (встроенная sort)")
    let sizes = [1000, 5000, 10000]
    for size in sizes {
        var arr = (0..<size).map { _ in Int.random(in: 1...1000) }
        
        let startTime = CFAbsoluteTimeGetCurrent()
        quicksortOptimized(&arr)
        let endTime = CFAbsoluteTimeGetCurrent()
        
        let elapsed = endTime - startTime
        print(String(format: "   Размер %5d: %.6f сек", size, elapsed))
    }
    
    // Тест 2: Поиск простых чисел
    print("\n2. Тест поиска простых чисел (оптимизированное решето Эратосфена)")
    let limits = [10000, 50000, 100000]
    for limit in limits {
        let startTime = CFAbsoluteTimeGetCurrent()
        let primes = sieveOfEratosthenesOptimized(limit)
        let endTime = CFAbsoluteTimeGetCurrent()
        
        let elapsed = endTime - startTime
        print(String(format: "   Лимит %6d: %.6f сек (найдено %d простых чисел)", 
                    limit, elapsed, primes.count))
    }
    
    // Тест 3: Числа Фибоначчи
    print("\n3. Тест чисел Фибоначчи")
    let fibonacciNums = [30, 35, 40]
    for n in fibonacciNums {
        let startTime = CFAbsoluteTimeGetCurrent()
        let result = fibonacciIterative(n)
        let endTime = CFAbsoluteTimeGetCurrent()
        
        let elapsed = endTime - startTime
        print(String(format: "   F(%2d): %.6f сек (результат: %lld)", n, elapsed, result))
    }
    
    // Тест 4: Умножение матриц
    print("\n4. Тест умножения матриц (блочное умножение)")
    let matrixSizes = [100, 200, 300]
    for size in matrixSizes {
        let a = (0..<size).map { _ in (0..<size).map { _ in Int.random(in: 1...10) } }
        let b = (0..<size).map { _ in (0..<size).map { _ in Int.random(in: 1...10) } }
        
        let startTime = CFAbsoluteTimeGetCurrent()
        let _ = matrixMultiplyOptimized(a, b)
        let endTime = CFAbsoluteTimeGetCurrent()
        
        let elapsed = endTime - startTime
        print(String(format: "   Матрица %dx%d: %.6f сек", size, size, elapsed))
    }
}

// Запуск тестов
let totalStartTime = CFAbsoluteTimeGetCurrent()
runPerformanceTests()
let totalEndTime = CFAbsoluteTimeGetCurrent()

let totalElapsed = totalEndTime - totalStartTime
print(String(format: "\n⏱️  Общее время выполнения алгоритмов: %.6f сек", totalElapsed))

