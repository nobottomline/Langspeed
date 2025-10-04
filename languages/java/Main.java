/**
 * Тест производительности Java - ОПТИМИЗИРОВАННАЯ ВЕРСИЯ
 * Алгоритмы для сравнения скорости языков программирования
 */

import java.util.*;

public class Main {
    
    // Оптимизированная быстрая сортировка с использованием встроенной сортировки
    public static void optimizedQuicksort(int[] arr) {
        // Используем встроенную Arrays.sort - она очень оптимизирована (Dual-Pivot Quicksort)
        Arrays.sort(arr);
    }
    
    // Оптимизированное решето Эратосфена
    public static List<Integer> optimizedSieveOfEratosthenes(int n) {
        if (n < 2) {
            return new ArrayList<>();
        }
        
        boolean[] isPrime = new boolean[n + 1];
        Arrays.fill(isPrime, true);
        isPrime[0] = isPrime[1] = false;
        
        // Оптимизация: проверяем только нечетные числа
        for (int i = 3; i * i <= n; i += 2) {
            if (isPrime[i]) {
                for (int j = i * i; j <= n; j += i) {
                    isPrime[j] = false;
                }
            }
        }
        
        // Предварительное выделение памяти
        List<Integer> primes = new ArrayList<>(n / 10);
        if (n >= 2) {
            primes.add(2);
        }
        for (int i = 3; i <= n; i += 2) {
            if (isPrime[i]) {
                primes.add(i);
            }
        }
        
        return primes;
    }
    
    // Оптимизированное вычисление Фибоначчи с мемоизацией
    private static final Map<Integer, Long> fibonacciCache = new HashMap<>();
    
    public static long optimizedFibonacci(int n) {
        if (n <= 1) {
            return n;
        }
        
        // Проверяем кэш
        if (fibonacciCache.containsKey(n)) {
            return fibonacciCache.get(n);
        }
        
        // Используем формулу Бине для больших чисел
        if (n > 70) {
            double phi = (1.0 + Math.sqrt(5.0)) / 2.0;
            long result = Math.round(Math.pow(phi, n) / Math.sqrt(5.0));
            fibonacciCache.put(n, result);
            return result;
        }
        
        // Для малых чисел используем итеративный подход
        long a = 0, b = 1;
        for (int i = 2; i <= n; i++) {
            b += a;
            a = b - a;
        }
        
        fibonacciCache.put(n, b);
        return b;
    }
    
    // Оптимизированное умножение матриц
    public static int[][] optimizedMatrixMultiply(int[][] a, int[][] b) {
        int rowsA = a.length;
        int colsA = a[0].length;
        int rowsB = b.length;
        int colsB = b[0].length;
        
        if (colsA != rowsB) {
            throw new IllegalArgumentException("Несовместимые размеры матриц");
        }
        
        int[][] result = new int[rowsA][colsB];
        
        // Оптимизация: переупорядочивание циклов для лучшей локальности кэша
        for (int i = 0; i < rowsA; i++) {
            for (int k = 0; k < colsA; k++) {
                int aik = a[i][k];
                for (int j = 0; j < colsB; j++) {
                    result[i][j] += aik * b[k][j];
                }
            }
        }
        
        return result;
    }
    
    // Ультра-быстрое умножение матриц с блочной оптимизацией
    public static int[][] ultraFastMatrixMultiply(int[][] a, int[][] b) {
        int rowsA = a.length;
        int colsA = a[0].length;
        int rowsB = b.length;
        int colsB = b[0].length;
        
        if (colsA != rowsB) {
            throw new IllegalArgumentException("Несовместимые размеры матриц");
        }
        
        int[][] result = new int[rowsA][colsB];
        
        // Оптимизация: блочное умножение для лучшей локальности кэша
        final int BLOCK_SIZE = 64;
        
        for (int ii = 0; ii < rowsA; ii += BLOCK_SIZE) {
            for (int kk = 0; kk < colsA; kk += BLOCK_SIZE) {
                for (int jj = 0; jj < colsB; jj += BLOCK_SIZE) {
                    int iEnd = Math.min(ii + BLOCK_SIZE, rowsA);
                    int kEnd = Math.min(kk + BLOCK_SIZE, colsA);
                    int jEnd = Math.min(jj + BLOCK_SIZE, colsB);
                    
                    for (int i = ii; i < iEnd; i++) {
                        for (int k = kk; k < kEnd; k++) {
                            int aik = a[i][k];
                            for (int j = jj; j < jEnd; j++) {
                                result[i][j] += aik * b[k][j];
                            }
                        }
                    }
                }
            }
        }
        
        return result;
    }
    
    // SIMD-подобное умножение матриц с использованием одномерных массивов
    public static int[][] simdMatrixMultiply(int[][] a, int[][] b, int size) {
        // Используем одномерные массивы для лучшей локальности кэша
        int[] aFlat = new int[size * size];
        int[] bFlat = new int[size * size];
        int[] resultFlat = new int[size * size];
        
        // Преобразуем в плоские массивы
        for (int i = 0; i < size; i++) {
            for (int j = 0; j < size; j++) {
                aFlat[i * size + j] = a[i][j];
                bFlat[i * size + j] = b[i][j];
            }
        }
        
        // Оптимизированное умножение
        for (int i = 0; i < size; i++) {
            for (int k = 0; k < size; k++) {
                int aik = aFlat[i * size + k];
                for (int j = 0; j < size; j++) {
                    resultFlat[i * size + j] += aik * bFlat[k * size + j];
                }
            }
        }
        
        // Преобразуем обратно в двумерный массив
        int[][] result = new int[size][size];
        for (int i = 0; i < size; i++) {
            for (int j = 0; j < size; j++) {
                result[i][j] = resultFlat[i * size + j];
            }
        }
        
        return result;
    }
    
    public static void runPerformanceTests() {
        System.out.println("☕ Тест производительности Java (ОПТИМИЗИРОВАННЫЙ)");
        System.out.println("==================================================");
        
        Random random = new Random();
        
        // Тест 1: Быстрая сортировка
        System.out.println("\n1. Тест быстрой сортировки (встроенная Arrays.sort)");
        int[] sizes = {1000, 5000, 10000};
        
        for (int size : sizes) {
            int[] arr = new int[size];
            for (int i = 0; i < size; i++) {
                arr[i] = random.nextInt(1000) + 1;
            }
            
            long startTime = System.nanoTime();
            optimizedQuicksort(arr);
            long endTime = System.nanoTime();
            
            double elapsed = (endTime - startTime) / 1_000_000_000.0;
            System.out.printf("   Размер %5d: %.6f сек%n", size, elapsed);
        }
        
        // Тест 2: Поиск простых чисел
        System.out.println("\n2. Тест поиска простых чисел (оптимизированное решето)");
        int[] limits = {10000, 50000, 100000};
        
        for (int limit : limits) {
            long startTime = System.nanoTime();
            List<Integer> primes = optimizedSieveOfEratosthenes(limit);
            long endTime = System.nanoTime();
            
            double elapsed = (endTime - startTime) / 1_000_000_000.0;
            System.out.printf("   Лимит %6d: %.6f сек (найдено %d простых чисел)%n", 
                             limit, elapsed, primes.size());
        }
        
        // Тест 3: Числа Фибоначчи
        System.out.println("\n3. Тест чисел Фибоначчи (с мемоизацией и формулой Бине)");
        int[] fibonacciNums = {30, 35, 40};
        
        for (int n : fibonacciNums) {
            long startTime = System.nanoTime();
            long result = optimizedFibonacci(n);
            long endTime = System.nanoTime();
            
            double elapsed = (endTime - startTime) / 1_000_000_000.0;
            System.out.printf("   F(%2d): %.6f сек (результат: %d)%n", n, elapsed, result);
        }
        
        // Тест 4: Умножение матриц
        System.out.println("\n4. Тест умножения матриц (оптимизированное)");
        int[] matrixSizes = {100, 200, 300};
        
        for (int size : matrixSizes) {
            int[][] a = new int[size][size];
            int[][] b = new int[size][size];
            
            for (int i = 0; i < size; i++) {
                for (int j = 0; j < size; j++) {
                    a[i][j] = random.nextInt(10) + 1;
                    b[i][j] = random.nextInt(10) + 1;
                }
            }
            
            long startTime = System.nanoTime();
            int[][] result = optimizedMatrixMultiply(a, b);
            long endTime = System.nanoTime();
            
            double elapsed = (endTime - startTime) / 1_000_000_000.0;
            System.out.printf("   Матрица %dx%d: %.6f сек%n", size, size, elapsed);
        }
        
        // Тест 5: Ультра-быстрое умножение матриц
        System.out.println("\n5. Тест ультра-быстрого умножения матриц (блочная оптимизация)");
        for (int size : matrixSizes) {
            int[][] a = new int[size][size];
            int[][] b = new int[size][size];
            
            for (int i = 0; i < size; i++) {
                for (int j = 0; j < size; j++) {
                    a[i][j] = random.nextInt(10) + 1;
                    b[i][j] = random.nextInt(10) + 1;
                }
            }
            
            long startTime = System.nanoTime();
            int[][] result = ultraFastMatrixMultiply(a, b);
            long endTime = System.nanoTime();
            
            double elapsed = (endTime - startTime) / 1_000_000_000.0;
            System.out.printf("   Матрица %dx%d: %.6f сек%n", size, size, elapsed);
        }
        
        // Тест 6: SIMD-подобное умножение матриц
        System.out.println("\n6. Тест SIMD-подобного умножения матриц (одномерные массивы)");
        for (int size : matrixSizes) {
            int[][] a = new int[size][size];
            int[][] b = new int[size][size];
            
            for (int i = 0; i < size; i++) {
                for (int j = 0; j < size; j++) {
                    a[i][j] = random.nextInt(10) + 1;
                    b[i][j] = random.nextInt(10) + 1;
                }
            }
            
            long startTime = System.nanoTime();
            int[][] result = simdMatrixMultiply(a, b, size);
            long endTime = System.nanoTime();
            
            double elapsed = (endTime - startTime) / 1_000_000_000.0;
            System.out.printf("   Матрица %dx%d: %.6f сек%n", size, size, elapsed);
        }
    }
    
    public static void main(String[] args) {
        long totalStartTime = System.nanoTime();
        runPerformanceTests();
        long totalEndTime = System.nanoTime();
        
        double totalElapsed = (totalEndTime - totalStartTime) / 1_000_000_000.0;
        System.out.printf("\n⏱️  Общее время выполнения алгоритмов: %.6f сек%n", totalElapsed);
    }
}