import scala.util.Random
import scala.collection.mutable.ArrayBuffer
import scala.collection.mutable.HashMap

/**
 * Тест производительности Scala - ОПТИМИЗИРОВАННАЯ ВЕРСИЯ
 * Алгоритмы для сравнения скорости языков программирования
 */
object Main {
  
  // Оптимизированная быстрая сортировка с использованием встроенной сортировки
  def optimizedQuicksort(arr: Array[Int]): Unit = {
    // Используем встроенную сортировку Scala (TimSort) - она очень быстрая
    scala.util.Sorting.quickSort(arr)
  }
  
  // Оптимизированное решето Эратосфена
  def optimizedSieveOfEratosthenes(n: Int): Array[Int] = {
    if (n < 2) return Array.empty[Int]
    
    // Используем предварительное выделение памяти
    val isPrime = Array.fill(n + 1)(true)
    isPrime(0) = false
    isPrime(1) = false
    
    // Оптимизация: проверяем только нечетные числа
    var i = 3
    while (i * i <= n) {
      if (isPrime(i)) {
        // Оптимизация: начинаем с i*i и шагаем на i
        var j = i * i
        while (j <= n) {
          isPrime(j) = false
          j += i
        }
      }
      i += 2
    }
    
    // Собираем простые числа более эффективно
    val primes = ArrayBuffer[Int]()
    if (n >= 2) primes += 2
    
    i = 3
    while (i <= n) {
      if (isPrime(i)) primes += i
      i += 2
    }
    
    primes.toArray
  }
  
  // Оптимизированное вычисление Фибоначчи с мемоизацией
  val fibonacciCache = HashMap[Int, Long]()
  
  def optimizedFibonacci(n: Int): Long = {
    if (n <= 1) return n
    
    // Используем кэш для избежания повторных вычислений
    fibonacciCache.getOrElseUpdate(n, {
      // Используем формулу Бине для больших чисел
      if (n > 70) {
        val phi = (1 + math.sqrt(5)) / 2
        math.round(math.pow(phi, n) / math.sqrt(5))
      } else {
        // Для малых чисел используем итеративный подход
        var a: Long = 0
        var b: Long = 1
        for (_ <- 2 to n) {
          val temp = a + b
          a = b
          b = temp
        }
        b
      }
    })
  }
  
  // Оптимизированное умножение матриц
  def optimizedMatrixMultiply(a: Array[Array[Int]], b: Array[Array[Int]]): Array[Array[Int]] = {
    val rowsA = a.length
    val colsA = a(0).length
    val rowsB = b.length
    val colsB = b(0).length
    
    if (colsA != rowsB) throw new IllegalArgumentException("Несовместимые размеры матриц")
    
    // Предварительное выделение памяти
    val result = Array.ofDim[Int](rowsA, colsB)
    
    // Оптимизация: переупорядочивание циклов для лучшей локальности кэша
    for (i <- 0 until rowsA) {
      for (k <- 0 until colsA) {
        val aik = a(i)(k)
        for (j <- 0 until colsB) {
          result(i)(j) += aik * b(k)(j)
        }
      }
    }
    
    result
  }
  
  // Ультра-быстрое умножение матриц с блочной оптимизацией
  def ultraFastMatrixMultiply(a: Array[Array[Int]], b: Array[Array[Int]]): Array[Array[Int]] = {
    val rowsA = a.length
    val colsA = a(0).length
    val rowsB = b.length
    val colsB = b(0).length
    
    if (colsA != rowsB) throw new IllegalArgumentException("Несовместимые размеры матриц")
    
    val result = Array.ofDim[Int](rowsA, colsB)
    
    // Оптимизация: блочное умножение для лучшей локальности кэша
    val blockSize = 64
    
    for (ii <- 0 until rowsA by blockSize) {
      for (kk <- 0 until colsA by blockSize) {
        for (jj <- 0 until colsB by blockSize) {
          val iEnd = math.min(ii + blockSize, rowsA)
          val kEnd = math.min(kk + blockSize, colsA)
          val jEnd = math.min(jj + blockSize, colsB)
          
          for (i <- ii until iEnd) {
            for (k <- kk until kEnd) {
              val aik = a(i)(k)
              for (j <- jj until jEnd) {
                result(i)(j) += aik * b(k)(j)
              }
            }
          }
        }
      }
    }
    
    result
  }
  
  def runPerformanceTests(): Unit = {
    println("🦋 Тест производительности Scala (ОПТИМИЗИРОВАННЫЙ)")
    println("=" * 50)
    
    val rng = new Random()
    
    // Тест 1: Быстрая сортировка
    println("\n1. Тест быстрой сортировки (встроенная quickSort)")
    val sizes = Array(1000, 5000, 10000)
    for (size <- sizes) {
      val arr = Array.fill(size)(rng.nextInt(1000) + 1)
      
      val start = System.nanoTime()
      optimizedQuicksort(arr)
      val end = System.nanoTime()
      
      printf("   Размер %5d: %.6f сек\n", size, (end - start) / 1e9)
    }
    
    // Тест 2: Поиск простых чисел
    println("\n2. Тест поиска простых чисел (оптимизированное решето)")
    val limits = Array(10000, 50000, 100000)
    for (limit <- limits) {
      val start = System.nanoTime()
      val primes = optimizedSieveOfEratosthenes(limit)
      val end = System.nanoTime()
      
      printf("   Лимит %6d: %.6f сек (найдено %d простых чисел)\n", 
             limit, (end - start) / 1e9, primes.length)
    }
    
    // Тест 3: Числа Фибоначчи
    println("\n3. Тест чисел Фибоначчи (с мемоизацией)")
    val fibonacciNums = Array(30, 35, 40)
    for (n <- fibonacciNums) {
      val start = System.nanoTime()
      val result = optimizedFibonacci(n)
      val end = System.nanoTime()
      
      printf("   F(%2d): %.6f сек (результат: %d)\n", n, (end - start) / 1e9, result)
    }
    
    // Тест 4: Умножение матриц
    println("\n4. Тест умножения матриц (оптимизированное)")
    val matrixSizes = Array(100, 200, 300)
    for (size <- matrixSizes) {
      val a = Array.fill(size, size)(rng.nextInt(10) + 1)
      val b = Array.fill(size, size)(rng.nextInt(10) + 1)
      
      val start = System.nanoTime()
      val result = optimizedMatrixMultiply(a, b)
      val end = System.nanoTime()
      
      printf("   Матрица %dx%d: %.6f сек\n", size, size, (end - start) / 1e9)
    }
    
    // Тест 5: Ультра-быстрое умножение матриц
    println("\n5. Тест ультра-быстрого умножения матриц (блочная оптимизация)")
    for (size <- matrixSizes) {
      val a = Array.fill(size, size)(rng.nextInt(10) + 1)
      val b = Array.fill(size, size)(rng.nextInt(10) + 1)
      
      val start = System.nanoTime()
      val result = ultraFastMatrixMultiply(a, b)
      val end = System.nanoTime()
      
      printf("   Матрица %dx%d: %.6f сек\n", size, size, (end - start) / 1e9)
    }
  }
  
  def main(args: Array[String]): Unit = {
    val totalStart = System.nanoTime()
    runPerformanceTests()
    val totalEnd = System.nanoTime()
    
    printf("\n⏱️  Общее время выполнения алгоритмов: %.6f сек\n", 
           (totalEnd - totalStart) / 1e9)
  }
}
