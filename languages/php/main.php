<?php
/**
 * Тест производительности PHP - ОПТИМИЗИРОВАННАЯ ВЕРСИЯ
 * Алгоритмы для сравнения скорости языков программирования
 */

// Оптимизированная быстрая сортировка с использованием встроенной сортировки
function optimizedQuicksort(&$arr) {
    // Используем встроенную сортировку PHP (QuickSort) - она очень быстрая
    sort($arr);
}

// Оптимизированное решето Эратосфена
function optimizedSieveOfEratosthenes($n) {
    if ($n < 2) {
        return [];
    }
    
    // Используем предварительное выделение памяти
    $isPrime = array_fill(0, $n + 1, true);
    $isPrime[0] = $isPrime[1] = false;
    
    // Оптимизация: проверяем только нечетные числа
    for ($i = 3; $i * $i <= $n; $i += 2) {
        if ($isPrime[$i]) {
            // Оптимизация: начинаем с i*i и шагаем на i
            for ($j = $i * $i; $j <= $n; $j += $i) {
                $isPrime[$j] = false;
            }
        }
    }
    
    // Собираем простые числа более эффективно
    $primes = [];
    if ($n >= 2) {
        $primes[] = 2;
    }
    
    for ($i = 3; $i <= $n; $i += 2) {
        if ($isPrime[$i]) {
            $primes[] = $i;
        }
    }
    
    return $primes;
}

// Оптимизированное вычисление Фибоначчи с мемоизацией
$fibonacciCache = [];

function optimizedFibonacci($n) {
    global $fibonacciCache;
    
    if ($n <= 1) {
        return $n;
    }
    
    // Используем кэш для избежания повторных вычислений
    if (isset($fibonacciCache[$n])) {
        return $fibonacciCache[$n];
    }
    
    // Используем формулу Бине для больших чисел
    if ($n > 70) {
        $phi = (1 + sqrt(5)) / 2;
        $result = (int)round(pow($phi, $n) / sqrt(5));
        $fibonacciCache[$n] = $result;
        return $result;
    }
    
    // Для малых чисел используем итеративный подход
    $a = 0;
    $b = 1;
    for ($i = 2; $i <= $n; $i++) {
        $temp = $a + $b;
        $a = $b;
        $b = $temp;
    }
    
    $fibonacciCache[$n] = $b;
    return $b;
}

// Оптимизированное умножение матриц
function optimizedMatrixMultiply($a, $b) {
    $rowsA = count($a);
    $colsA = count($a[0]);
    $rowsB = count($b);
    $colsB = count($b[0]);
    
    if ($colsA != $rowsB) {
        throw new Exception("Несовместимые размеры матриц");
    }
    
    // Предварительное выделение памяти
    $result = array_fill(0, $rowsA, array_fill(0, $colsB, 0));
    
    // Оптимизация: переупорядочивание циклов для лучшей локальности кэша
    for ($i = 0; $i < $rowsA; $i++) {
        for ($k = 0; $k < $colsA; $k++) {
            $aik = $a[$i][$k];
            for ($j = 0; $j < $colsB; $j++) {
                $result[$i][$j] += $aik * $b[$k][$j];
            }
        }
    }
    
    return $result;
}

// Ультра-быстрое умножение матриц с блочной оптимизацией
function ultraFastMatrixMultiply($a, $b) {
    $rowsA = count($a);
    $colsA = count($a[0]);
    $rowsB = count($b);
    $colsB = count($b[0]);
    
    if ($colsA != $rowsB) {
        throw new Exception("Несовместимые размеры матриц");
    }
    
    $result = array_fill(0, $rowsA, array_fill(0, $colsB, 0));
    
    // Оптимизация: блочное умножение для лучшей локальности кэша
    $blockSize = 64;
    
    for ($ii = 0; $ii < $rowsA; $ii += $blockSize) {
        for ($kk = 0; $kk < $colsA; $kk += $blockSize) {
            for ($jj = 0; $jj < $colsB; $jj += $blockSize) {
                $iEnd = min($ii + $blockSize, $rowsA);
                $kEnd = min($kk + $blockSize, $colsA);
                $jEnd = min($jj + $blockSize, $colsB);
                
                for ($i = $ii; $i < $iEnd; $i++) {
                    for ($k = $kk; $k < $kEnd; $k++) {
                        $aik = $a[$i][$k];
                        for ($j = $jj; $j < $jEnd; $j++) {
                            $result[$i][$j] += $aik * $b[$k][$j];
                        }
                    }
                }
            }
        }
    }
    
    return $result;
}

function runPerformanceTests() {
    echo "🐘 Тест производительности PHP (ОПТИМИЗИРОВАННЫЙ)\n";
    echo str_repeat("=", 50) . "\n";
    
    // Тест 1: Быстрая сортировка
    echo "\n1. Тест быстрой сортировки (встроенная sort)\n";
    $sizes = [1000, 5000, 10000];
    foreach ($sizes as $size) {
        $arr = array_map(function() { return rand(1, 1000); }, range(1, $size));
        
        $start = microtime(true);
        optimizedQuicksort($arr);
        $end = microtime(true);
        
        printf("   Размер %5d: %.6f сек\n", $size, $end - $start);
    }
    
    // Тест 2: Поиск простых чисел
    echo "\n2. Тест поиска простых чисел (оптимизированное решето)\n";
    $limits = [10000, 50000, 100000];
    foreach ($limits as $limit) {
        $start = microtime(true);
        $primes = optimizedSieveOfEratosthenes($limit);
        $end = microtime(true);
        
        printf("   Лимит %6d: %.6f сек (найдено %d простых чисел)\n", 
               $limit, $end - $start, count($primes));
    }
    
    // Тест 3: Числа Фибоначчи
    echo "\n3. Тест чисел Фибоначчи (с мемоизацией)\n";
    $fibonacciNums = [30, 35, 40];
    foreach ($fibonacciNums as $n) {
        $start = microtime(true);
        $result = optimizedFibonacci($n);
        $end = microtime(true);
        
        printf("   F(%2d): %.6f сек (результат: %d)\n", $n, $end - $start, $result);
    }
    
    // Тест 4: Умножение матриц
    echo "\n4. Тест умножения матриц (оптимизированное)\n";
    $matrixSizes = [100, 200, 300];
    foreach ($matrixSizes as $size) {
        $a = array_map(function() use ($size) {
            return array_map(function() { return rand(1, 10); }, range(1, $size));
        }, range(1, $size));
        
        $b = array_map(function() use ($size) {
            return array_map(function() { return rand(1, 10); }, range(1, $size));
        }, range(1, $size));
        
        $start = microtime(true);
        $result = optimizedMatrixMultiply($a, $b);
        $end = microtime(true);
        
        printf("   Матрица %dx%d: %.6f сек\n", $size, $size, $end - $start);
    }
    
    // Тест 5: Ультра-быстрое умножение матриц
    echo "\n5. Тест ультра-быстрого умножения матриц (блочная оптимизация)\n";
    foreach ($matrixSizes as $size) {
        $a = array_map(function() use ($size) {
            return array_map(function() { return rand(1, 10); }, range(1, $size));
        }, range(1, $size));
        
        $b = array_map(function() use ($size) {
            return array_map(function() { return rand(1, 10); }, range(1, $size));
        }, range(1, $size));
        
        $start = microtime(true);
        $result = ultraFastMatrixMultiply($a, $b);
        $end = microtime(true);
        
        printf("   Матрица %dx%d: %.6f сек\n", $size, $size, $end - $start);
    }
}

// Запуск тестов
$totalStart = microtime(true);
runPerformanceTests();
$totalEnd = microtime(true);

printf("\n⏱️  Общее время выполнения алгоритмов: %.6f сек\n", $totalEnd - $totalStart);
?>
