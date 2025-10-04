#!/usr/bin/env node

/**
 * Тест производительности TypeScript
 * Алгоритмы для сравнения скорости языков программирования
 */

// Быстрая сортировка (используем встроенную сортировку)
function quicksortOptimized(arr: number[]): number[] {
    return arr.sort((a, b) => a - b); // TypeScript's built-in sort is Timsort, highly optimized
}

// Решето Эратосфена для поиска простых чисел (оптимизированное)
function sieveOfEratosthenesOptimized(n: number): number[] {
    if (n < 2) {
        return [];
    }
    
    const isPrime = new Array(n + 1).fill(true);
    isPrime[0] = isPrime[1] = false;
    
    // Оптимизация: проверяем только нечетные числа
    for (let i = 3; i * i <= n; i += 2) {
        if (isPrime[i]) {
            for (let j = i * i; j <= n; j += i) {
                isPrime[j] = false;
            }
        }
    }
    
    const primes: number[] = [2]; // Добавляем 2
    for (let i = 3; i <= n; i += 2) {
        if (isPrime[i]) {
            primes.push(i);
        }
    }
    
    return primes;
}

// Вычисление n-го числа Фибоначчи (итеративное)
function fibonacciIterative(n: number): number {
    if (n <= 1) {
        return n;
    }
    
    let a = 0, b = 1;
    for (let i = 2; i <= n; i++) {
        const temp = a + b;
        a = b;
        b = temp;
    }
    
    return b;
}

// Умножение матриц (блочное умножение для лучшей локальности кэша)
function matrixMultiplyOptimized(a: number[][], b: number[][]): number[][] {
    const rowsA = a.length;
    const colsA = a[0].length;
    const rowsB = b.length;
    const colsB = b[0].length;
    
    if (colsA !== rowsB) {
        throw new Error("Несовместимые размеры матриц");
    }
    
    const result: number[][] = Array(rowsA).fill(null).map(() => Array(colsB).fill(0));
    
    // Оптимизация: блочное умножение для лучшей локальности кэша
    const BLOCK_SIZE = 32;
    
    for (let ii = 0; ii < rowsA; ii += BLOCK_SIZE) {
        for (let jj = 0; jj < colsB; jj += BLOCK_SIZE) {
            for (let kk = 0; kk < colsA; kk += BLOCK_SIZE) {
                for (let i = ii; i < Math.min(ii + BLOCK_SIZE, rowsA); i++) {
                    for (let j = jj; j < Math.min(jj + BLOCK_SIZE, colsB); j++) {
                        for (let k = kk; k < Math.min(kk + BLOCK_SIZE, colsA); k++) {
                            result[i][j] += a[i][k] * b[k][j];
                        }
                    }
                }
            }
        }
    }
    
    return result;
}

function runPerformanceTests(): void {
    console.log("🔷 Тест производительности TypeScript (ОПТИМИЗИРОВАННЫЙ)");
    console.log("==================================================");
    
    // Тест 1: Быстрая сортировка
    console.log("\n1. Тест быстрой сортировки (встроенная sort)");
    const sizes: number[] = [1000, 5000, 10000];
    
    for (const size of sizes) {
        const arr: number[] = Array.from({length: size}, () => Math.floor(Math.random() * 1000) + 1);
        
        const start = process.hrtime.bigint();
        quicksortOptimized(arr);
        const end = process.hrtime.bigint();
        
        const elapsed = Number(end - start) / 1000000000;
        console.log(`   Размер ${size.toString().padStart(5)}: ${elapsed.toFixed(6)} сек`);
    }
    
    // Тест 2: Поиск простых чисел
    console.log("\n2. Тест поиска простых чисел (оптимизированное решето Эратосфена)");
    const limits: number[] = [10000, 50000, 100000];
    
    for (const limit of limits) {
        const start = process.hrtime.bigint();
        const primes = sieveOfEratosthenesOptimized(limit);
        const end = process.hrtime.bigint();
        
        const elapsed = Number(end - start) / 1000000000;
        console.log(`   Лимит ${limit.toString().padStart(6)}: ${elapsed.toFixed(6)} сек (найдено ${primes.length} простых чисел)`);
    }
    
    // Тест 3: Числа Фибоначчи
    console.log("\n3. Тест чисел Фибоначчи");
    const fibonacciNums: number[] = [30, 35, 40];
    
    for (const n of fibonacciNums) {
        const start = process.hrtime.bigint();
        const result = fibonacciIterative(n);
        const end = process.hrtime.bigint();
        
        const elapsed = Number(end - start) / 1000000000;
        console.log(`   F(${n.toString().padStart(2)}): ${elapsed.toFixed(6)} сек (результат: ${result})`);
    }
    
    // Тест 4: Умножение матриц
    console.log("\n4. Тест умножения матриц (блочное умножение)");
    const matrixSizes: number[] = [100, 200, 300];
    
    for (const size of matrixSizes) {
        const a: number[][] = Array(size).fill(null).map(() => 
            Array(size).fill(null).map(() => Math.floor(Math.random() * 10) + 1)
        );
        const b: number[][] = Array(size).fill(null).map(() => 
            Array(size).fill(null).map(() => Math.floor(Math.random() * 10) + 1)
        );
        
        const start = process.hrtime.bigint();
        const result = matrixMultiplyOptimized(a, b);
        const end = process.hrtime.bigint();
        
        const elapsed = Number(end - start) / 1000000000;
        console.log(`   Матрица ${size}x${size}: ${elapsed.toFixed(6)} сек`);
    }
}

// Запуск тестов
const totalStart = process.hrtime.bigint();
runPerformanceTests();
const totalEnd = process.hrtime.bigint();

const totalElapsed = Number(totalEnd - totalStart) / 1000000000;
console.log(`\n⏱️  Общее время выполнения алгоритмов: ${totalElapsed.toFixed(6)} сек`);

