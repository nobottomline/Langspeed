using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Linq;
using System.Runtime.InteropServices;

namespace SpeedTest
{
    class Program
    {
        // Оптимизированная быстрая сортировка с использованием встроенной сортировки
        static void OptimizedQuicksort(int[] arr)
        {
            // Используем встроенную Array.Sort - она очень оптимизирована (Dual-Pivot Quicksort)
            Array.Sort(arr);
        }
        
        // Оптимизированное решето Эратосфена
        static List<int> OptimizedSieveOfEratosthenes(int n)
        {
            if (n < 2)
            {
                return new List<int>();
            }

            bool[] isPrime = new bool[n + 1];
            Array.Fill(isPrime, true);
            isPrime[0] = isPrime[1] = false;

            // Оптимизация: проверяем только нечетные числа
            for (int i = 3; i * i <= n; i += 2)
            {
                if (isPrime[i])
                {
                    for (int j = i * i; j <= n; j += i)
                    {
                        isPrime[j] = false;
                    }
                }
            }

            // Предварительное выделение памяти
            List<int> primes = new List<int>(n / 10);
            if (n >= 2)
            {
                primes.Add(2);
            }
            for (int i = 3; i <= n; i += 2)
            {
                if (isPrime[i])
                {
                    primes.Add(i);
                }
            }

            return primes;
        }
        
        // Оптимизированное вычисление Фибоначчи с мемоизацией
        private static readonly Dictionary<int, long> FibonacciCache = new Dictionary<int, long>();
        
        static long OptimizedFibonacci(int n)
        {
            if (n <= 1)
            {
                return n;
            }
            
            // Проверяем кэш
            if (FibonacciCache.TryGetValue(n, out long cachedResult))
            {
                return cachedResult;
            }
            
            // Используем формулу Бине для больших чисел
            if (n > 70)
            {
                double phi = (1.0 + Math.Sqrt(5.0)) / 2.0;
                long result = (long)Math.Round(Math.Pow(phi, n) / Math.Sqrt(5.0));
                FibonacciCache[n] = result;
                return result;
            }
            
            // Для малых чисел используем итеративный подход
            long a = 0, b = 1;
            for (int i = 2; i <= n; i++)
            {
                b += a;
                a = b - a;
            }
            
            FibonacciCache[n] = b;
            return b;
        }
        
        // Оптимизированное умножение матриц
        static int[,] OptimizedMatrixMultiply(int[,] a, int[,] b)
        {
            int rowsA = a.GetLength(0);
            int colsA = a.GetLength(1);
            int rowsB = b.GetLength(0);
            int colsB = b.GetLength(1);

            if (colsA != rowsB)
            {
                throw new ArgumentException("Несовместимые размеры матриц");
            }

            int[,] result = new int[rowsA, colsB];

            // Оптимизация: переупорядочивание циклов для лучшей локальности кэша
            for (int i = 0; i < rowsA; i++)
            {
                for (int k = 0; k < colsA; k++)
                {
                    int aik = a[i, k];
                    for (int j = 0; j < colsB; j++)
                    {
                        result[i, j] += aik * b[k, j];
                    }
                }
            }

            return result;
        }
        
        // Ультра-быстрое умножение матриц с блочной оптимизацией
        static int[,] UltraFastMatrixMultiply(int[,] a, int[,] b)
        {
            int rowsA = a.GetLength(0);
            int colsA = a.GetLength(1);
            int rowsB = b.GetLength(0);
            int colsB = b.GetLength(1);

            if (colsA != rowsB)
            {
                throw new ArgumentException("Несовместимые размеры матриц");
            }

            int[,] result = new int[rowsA, colsB];

            // Оптимизация: блочное умножение для лучшей локальности кэша
            const int BLOCK_SIZE = 64;

            for (int ii = 0; ii < rowsA; ii += BLOCK_SIZE)
            {
                for (int kk = 0; kk < colsA; kk += BLOCK_SIZE)
                {
                    for (int jj = 0; jj < colsB; jj += BLOCK_SIZE)
                    {
                        int iEnd = Math.Min(ii + BLOCK_SIZE, rowsA);
                        int kEnd = Math.Min(kk + BLOCK_SIZE, colsA);
                        int jEnd = Math.Min(jj + BLOCK_SIZE, colsB);

                        for (int i = ii; i < iEnd; i++)
                        {
                            for (int k = kk; k < kEnd; k++)
                            {
                                int aik = a[i, k];
                                for (int j = jj; j < jEnd; j++)
                                {
                                    result[i, j] += aik * b[k, j];
                                }
                            }
                        }
                    }
                }
            }

            return result;
        }
        
        // SIMD-подобное умножение матриц с использованием Span<T>
        static int[,] SimdMatrixMultiply(int[,] a, int[,] b, int size)
        {
            int[,] result = new int[size, size];
            
            // Используем Span для более быстрого доступа к памяти
            Span<int> aSpan = MemoryMarshal.CreateSpan(ref a[0, 0], size * size);
            Span<int> bSpan = MemoryMarshal.CreateSpan(ref b[0, 0], size * size);
            Span<int> resultSpan = MemoryMarshal.CreateSpan(ref result[0, 0], size * size);
            
            // Оптимизированное умножение
            for (int i = 0; i < size; i++)
            {
                for (int k = 0; k < size; k++)
                {
                    int aik = aSpan[i * size + k];
                    for (int j = 0; j < size; j++)
                    {
                        resultSpan[i * size + j] += aik * bSpan[k * size + j];
                    }
                }
            }
            
            return result;
        }

        static void RunPerformanceTests()
        {
            Console.WriteLine("🔷 Тест производительности C# (ОПТИМИЗИРОВАННЫЙ)");
            Console.WriteLine("==================================================");

            Random random = new Random();

            // Тест 1: Быстрая сортировка
            Console.WriteLine("\n1. Тест быстрой сортировки (встроенная Array.Sort)");
            int[] sizes = { 1000, 5000, 10000 };

            foreach (int size in sizes)
            {
                int[] arr = new int[size];
                for (int i = 0; i < size; i++)
                {
                    arr[i] = random.Next(1, 1001);
                }

                Stopwatch stopwatch = Stopwatch.StartNew();
                OptimizedQuicksort(arr);
                stopwatch.Stop();

                double elapsed = stopwatch.Elapsed.TotalSeconds;
                Console.WriteLine($"   Размер {size,5}: {elapsed:F6} сек");
            }

            // Тест 2: Поиск простых чисел
            Console.WriteLine("\n2. Тест поиска простых чисел (оптимизированное решето)");
            int[] limits = { 10000, 50000, 100000 };

            foreach (int limit in limits)
            {
                Stopwatch stopwatch = Stopwatch.StartNew();
                List<int> primes = OptimizedSieveOfEratosthenes(limit);
                stopwatch.Stop();

                double elapsed = stopwatch.Elapsed.TotalSeconds;
                Console.WriteLine($"   Лимит {limit,6}: {elapsed:F6} сек (найдено {primes.Count} простых чисел)");
            }

            // Тест 3: Числа Фибоначчи
            Console.WriteLine("\n3. Тест чисел Фибоначчи (с мемоизацией и формулой Бине)");
            int[] fibonacciNums = { 30, 35, 40 };

            foreach (int n in fibonacciNums)
            {
                Stopwatch stopwatch = Stopwatch.StartNew();
                long result = OptimizedFibonacci(n);
                stopwatch.Stop();

                double elapsed = stopwatch.Elapsed.TotalSeconds;
                Console.WriteLine($"   F({n,2}): {elapsed:F6} сек (результат: {result})");
            }

            // Тест 4: Умножение матриц
            Console.WriteLine("\n4. Тест умножения матриц (оптимизированное)");
            int[] matrixSizes = { 100, 200, 300 };

            foreach (int size in matrixSizes)
            {
                int[,] a = new int[size, size];
                int[,] b = new int[size, size];

                for (int i = 0; i < size; i++)
                {
                    for (int j = 0; j < size; j++)
                    {
                        a[i, j] = random.Next(1, 11);
                        b[i, j] = random.Next(1, 11);
                    }
                }

                Stopwatch stopwatch = Stopwatch.StartNew();
                int[,] result = OptimizedMatrixMultiply(a, b);
                stopwatch.Stop();

                double elapsed = stopwatch.Elapsed.TotalSeconds;
                Console.WriteLine($"   Матрица {size}x{size}: {elapsed:F6} сек");
            }

            // Тест 5: Ультра-быстрое умножение матриц
            Console.WriteLine("\n5. Тест ультра-быстрого умножения матриц (блочная оптимизация)");
            foreach (int size in matrixSizes)
            {
                int[,] a = new int[size, size];
                int[,] b = new int[size, size];

                for (int i = 0; i < size; i++)
                {
                    for (int j = 0; j < size; j++)
                    {
                        a[i, j] = random.Next(1, 11);
                        b[i, j] = random.Next(1, 11);
                    }
                }

                Stopwatch stopwatch = Stopwatch.StartNew();
                int[,] result = UltraFastMatrixMultiply(a, b);
                stopwatch.Stop();

                double elapsed = stopwatch.Elapsed.TotalSeconds;
                Console.WriteLine($"   Матрица {size}x{size}: {elapsed:F6} сек");
            }

            // Тест 6: SIMD-подобное умножение матриц
            Console.WriteLine("\n6. Тест SIMD-подобного умножения матриц (Span<T>)");
            foreach (int size in matrixSizes)
            {
                int[,] a = new int[size, size];
                int[,] b = new int[size, size];

                for (int i = 0; i < size; i++)
                {
                    for (int j = 0; j < size; j++)
                    {
                        a[i, j] = random.Next(1, 11);
                        b[i, j] = random.Next(1, 11);
                    }
                }

                Stopwatch stopwatch = Stopwatch.StartNew();
                int[,] result = SimdMatrixMultiply(a, b, size);
                stopwatch.Stop();

                double elapsed = stopwatch.Elapsed.TotalSeconds;
                Console.WriteLine($"   Матрица {size}x{size}: {elapsed:F6} сек");
            }
        }

    static void Main(string[] args)
    {
        Stopwatch totalStopwatch = Stopwatch.StartNew();
        RunPerformanceTests();
        totalStopwatch.Stop();
        
        double totalElapsed = totalStopwatch.Elapsed.TotalSeconds;
        Console.WriteLine($"\n⏱️  Общее время выполнения алгоритмов: {totalElapsed:F6} сек");
    }
    }
}