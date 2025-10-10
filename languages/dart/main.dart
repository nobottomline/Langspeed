import 'dart:math';

// Тест производительности Dart - ОПТИМИЗИРОВАННАЯ ВЕРСИЯ
// Алгоритмы для сравнения скорости языков программирования

// Оптимизированная быстрая сортировка с использованием встроенной сортировки
void optimizedQuicksort(List<int> arr) {
  // Используем встроенную сортировку Dart (TimSort) - она очень быстрая
  arr.sort();
}

// Оптимизированное решето Эратосфена
List<int> optimizedSieveOfEratosthenes(int n) {
  if (n < 2) return [];
  
  // Используем предварительное выделение памяти
  List<bool> isPrime = List.filled(n + 1, true);
  isPrime[0] = false;
  isPrime[1] = false;
  
  // Оптимизация: проверяем только нечетные числа
  for (int i = 3; i * i <= n; i += 2) {
    if (isPrime[i]) {
      // Оптимизация: начинаем с i*i и шагаем на i
      for (int j = i * i; j <= n; j += i) {
        isPrime[j] = false;
      }
    }
  }
  
  // Собираем простые числа более эффективно
  List<int> primes = [];
  if (n >= 2) primes.add(2);
  
  for (int i = 3; i <= n; i += 2) {
    if (isPrime[i]) primes.add(i);
  }
  
  return primes;
}

// Оптимизированное вычисление Фибоначчи с мемоизацией
Map<int, int> fibonacciCache = {};

int optimizedFibonacci(int n) {
  if (n <= 1) return n;
  
  // Используем кэш для избежания повторных вычислений
  if (fibonacciCache.containsKey(n)) {
    return fibonacciCache[n]!;
  }
  
  int result;
  // Используем формулу Бине для больших чисел
  if (n > 70) {
    double phi = (1 + sqrt(5)) / 2;
    result = (pow(phi, n) / sqrt(5)).round();
  } else {
    // Для малых чисел используем итеративный подход
    int a = 0, b = 1;
    for (int i = 2; i <= n; i++) {
      int temp = a + b;
      a = b;
      b = temp;
    }
    result = b;
  }
  
  fibonacciCache[n] = result;
  return result;
}

// Оптимизированное умножение матриц
List<List<int>> optimizedMatrixMultiply(List<List<int>> a, List<List<int>> b) {
  int rowsA = a.length;
  int colsA = a[0].length;
  int rowsB = b.length;
  int colsB = b[0].length;
  
  if (colsA != rowsB) {
    throw Exception('Несовместимые размеры матриц');
  }
  
  // Предварительное выделение памяти
  List<List<int>> result = List.generate(rowsA, (_) => List.filled(colsB, 0));
  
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
List<List<int>> ultraFastMatrixMultiply(List<List<int>> a, List<List<int>> b) {
  int rowsA = a.length;
  int colsA = a[0].length;
  int rowsB = b.length;
  int colsB = b[0].length;
  
  if (colsA != rowsB) {
    throw Exception('Несовместимые размеры матриц');
  }
  
  List<List<int>> result = List.generate(rowsA, (_) => List.filled(colsB, 0));
  
  // Оптимизация: блочное умножение для лучшей локальности кэша
  const int blockSize = 64;
  
  for (int ii = 0; ii < rowsA; ii += blockSize) {
    for (int kk = 0; kk < colsA; kk += blockSize) {
      for (int jj = 0; jj < colsB; jj += blockSize) {
        int iEnd = (ii + blockSize < rowsA) ? ii + blockSize : rowsA;
        int kEnd = (kk + blockSize < colsA) ? kk + blockSize : colsA;
        int jEnd = (jj + blockSize < colsB) ? jj + blockSize : colsB;
        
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

void runPerformanceTests() {
  print('🎯 Тест производительности Dart (ОПТИМИЗИРОВАННЫЙ)');
  print('=' * 50);
  
  Random rng = Random();
  
  // Тест 1: Быстрая сортировка
  print('\n1. Тест быстрой сортировки (встроенная sort)');
  List<int> sizes = [1000, 5000, 10000];
  for (int size in sizes) {
    List<int> arr = List.generate(size, (_) => rng.nextInt(1000) + 1);
    
    Stopwatch stopwatch = Stopwatch()..start();
    optimizedQuicksort(arr);
    stopwatch.stop();
    
    print('   Размер ${size.toString().padLeft(5)}: ${(stopwatch.elapsedMicroseconds / 1000000.0).toStringAsFixed(6)} сек');
  }
  
  // Тест 2: Поиск простых чисел
  print('\n2. Тест поиска простых чисел (оптимизированное решето)');
  List<int> limits = [10000, 50000, 100000];
  for (int limit in limits) {
    Stopwatch stopwatch = Stopwatch()..start();
    List<int> primes = optimizedSieveOfEratosthenes(limit);
    stopwatch.stop();
    
    print('   Лимит ${limit.toString().padLeft(6)}: ${(stopwatch.elapsedMicroseconds / 1000000.0).toStringAsFixed(6)} сек (найдено ${primes.length} простых чисел)');
  }
  
  // Тест 3: Числа Фибоначчи
  print('\n3. Тест чисел Фибоначчи (с мемоизацией)');
  List<int> fibonacciNums = [30, 35, 40];
  for (int n in fibonacciNums) {
    Stopwatch stopwatch = Stopwatch()..start();
    int result = optimizedFibonacci(n);
    stopwatch.stop();
    
    print('   F(${n.toString().padLeft(2)}): ${(stopwatch.elapsedMicroseconds / 1000000.0).toStringAsFixed(6)} сек (результат: $result)');
  }
  
  // Тест 4: Умножение матриц
  print('\n4. Тест умножения матриц (оптимизированное)');
  List<int> matrixSizes = [100, 200, 300];
  for (int size in matrixSizes) {
    List<List<int>> a = List.generate(size, (_) => List.generate(size, (_) => rng.nextInt(10) + 1));
    List<List<int>> b = List.generate(size, (_) => List.generate(size, (_) => rng.nextInt(10) + 1));
    
    Stopwatch stopwatch = Stopwatch()..start();
    optimizedMatrixMultiply(a, b);
    stopwatch.stop();
    
    print('   Матрица ${size}x$size: ${(stopwatch.elapsedMicroseconds / 1000000.0).toStringAsFixed(6)} сек');
  }
  
  // Тест 5: Ультра-быстрое умножение матриц
  print('\n5. Тест ультра-быстрого умножения матриц (блочная оптимизация)');
  for (int size in matrixSizes) {
    List<List<int>> a = List.generate(size, (_) => List.generate(size, (_) => rng.nextInt(10) + 1));
    List<List<int>> b = List.generate(size, (_) => List.generate(size, (_) => rng.nextInt(10) + 1));
    
    Stopwatch stopwatch = Stopwatch()..start();
    ultraFastMatrixMultiply(a, b);
    stopwatch.stop();
    
    print('   Матрица ${size}x$size: ${(stopwatch.elapsedMicroseconds / 1000000.0).toStringAsFixed(6)} сек');
  }
}

void main() {
  Stopwatch totalStopwatch = Stopwatch()..start();
  runPerformanceTests();
  totalStopwatch.stop();
  
  print('\n⏱️  Общее время выполнения алгоритмов: ${(totalStopwatch.elapsedMicroseconds / 1000000.0).toStringAsFixed(6)} сек');
}
