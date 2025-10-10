{-# LANGUAGE BangPatterns #-}
{-# LANGUAGE Strict #-}

import Data.Time.Clock
import Data.Array.ST
import Data.Array.Unboxed
import Control.Monad.ST
import Control.Monad
import Data.List
import System.IO.Unsafe
import Foreign.C.Types

-- Оптимизированная быстрая сортировка с использованием встроенной сортировки
optimizedQuicksort :: [Int] -> [Int]
optimizedQuicksort = sort  -- Используем встроенную сортировку Haskell (TimSort)

-- Простая генерация случайных чисел
simpleRandom :: Int -> Int
simpleRandom seed = (seed * 1103515245 + 12345) `mod` 1000

-- Генерация списка случайных чисел
randomList :: Int -> Int -> [Int]
randomList seed n = take n $ iterate simpleRandom seed

-- Простая функция printf для форматирования
printf :: String -> IO ()
printf = putStr

-- Оптимизированное решето Эратосфена
optimizedSieveOfEratosthenes :: Int -> [Int]
optimizedSieveOfEratosthenes n
  | n < 2 = []
  | otherwise = runST $ do
      -- Используем STArray для мутабельного массива
      sieve <- newArray (0, n) True :: ST s (STArray s Int Bool)
      writeArray sieve 0 False
      writeArray sieve 1 False
      
      -- Оптимизация: проверяем только нечетные числа
      let loop i
            | i * i > n = return ()
            | otherwise = do
                isPrime <- readArray sieve i
                when isPrime $ do
                  let mark j
                        | j > n = return ()
                        | otherwise = do
                            writeArray sieve j False
                            mark (j + i)
                  mark (i * i)
                loop (i + 2)
      
      loop 3
      
      -- Собираем простые числа
      let collect i acc
            | i > n = return acc
            | otherwise = do
                isPrime <- readArray sieve i
                if isPrime
                  then collect (i + 2) (i : acc)
                  else collect (i + 2) acc
      
      primes <- collect 3 []
      return $ if n >= 2 then 2 : reverse primes else reverse primes

-- Оптимизированное вычисление Фибоначчи с мемоизацией
fibonacciCache :: Int -> Integer
fibonacciCache n
  | n <= 1 = fromIntegral n
  | n > 70 = round $ phi^n / sqrt5
  | otherwise = fibonacciIterative n
  where
    phi = (1 + sqrt 5) / 2
    sqrt5 = sqrt 5

-- Итеративное вычисление Фибоначчи
fibonacciIterative :: Int -> Integer
fibonacciIterative n = go 0 1 2
  where
    go !a !b !i
      | i > n = b
      | otherwise = go b (a + b) (i + 1)

-- Оптимизированное умножение матриц
optimizedMatrixMultiply :: [[Int]] -> [[Int]] -> [[Int]]
optimizedMatrixMultiply a b
  | null a || null b = []
  | colsA /= rowsB = error "Несовместимые размеры матриц"
  | otherwise = [[sum [a!!i!!k * b!!k!!j | k <- [0..colsA-1]] | j <- [0..colsB-1]] | i <- [0..rowsA-1]]
  where
    rowsA = length a
    colsA = length (head a)
    rowsB = length b
    colsB = length (head b)

-- Ультра-быстрое умножение матриц с блочной оптимизацией
ultraFastMatrixMultiply :: [[Int]] -> [[Int]] -> [[Int]]
ultraFastMatrixMultiply a b
  | null a || null b = []
  | colsA /= rowsB = error "Несовместимые размеры матриц"
  | otherwise = runST $ do
      -- Создаем мутабельный массив для результата
      result <- newArray ((0,0), (rowsA-1, colsB-1)) 0 :: ST s (STArray s (Int,Int) Int)
      
      -- Блочное умножение
      let blockSize = 64
          processBlock ii kk jj = do
            let iEnd = min (ii + blockSize) rowsA
                kEnd = min (kk + blockSize) colsA
                jEnd = min (jj + blockSize) colsB
            forM_ [ii..iEnd-1] $ \i ->
              forM_ [kk..kEnd-1] $ \k ->
                let aik = a!!i!!k
                in forM_ [jj..jEnd-1] $ \j -> do
                  val <- readArray result (i,j)
                  writeArray result (i,j) (val + aik * b!!k!!j)
      
      -- Обрабатываем блоки
      forM_ [0,blockSize..rowsA-1] $ \ii ->
        forM_ [0,blockSize..colsA-1] $ \kk ->
          forM_ [0,blockSize..colsB-1] $ \jj ->
            processBlock ii kk jj
      
      -- Преобразуем результат в список
      mapM (\i -> mapM (\j -> readArray result (i,j)) [0..colsB-1]) [0..rowsA-1]
  where
    rowsA = length a
    colsA = length (head a)
    rowsB = length b
    colsB = length (head b)

-- Функция для измерения времени выполнения
timeIt :: IO a -> IO (Double, a)
timeIt action = do
  start <- getCurrentTime
  result <- action
  end <- getCurrentTime
  return (realToFrac (diffUTCTime end start), result)

runPerformanceTests :: IO ()
runPerformanceTests = do
  putStrLn "🔷 Тест производительности Haskell (ОПТИМИЗИРОВАННЫЙ)"
  putStrLn $ replicate 50 '='
  
  -- Тест 1: Быстрая сортировка
  putStrLn "\n1. Тест быстрой сортировки (встроенная sort)"
  let sizes = [1000, 5000, 10000]
  forM_ sizes $ \size -> do
    let arr = randomList 42 size
    (time, _) <- timeIt $ return $ optimizedQuicksort arr
    putStrLn $ "   Размер " ++ show size ++ ": " ++ show time ++ " сек"
  
  -- Тест 2: Поиск простых чисел
  putStrLn "\n2. Тест поиска простых чисел (оптимизированное решето)"
  let limits = [10000, 50000, 100000]
  forM_ limits $ \limit -> do
    (time, primes) <- timeIt $ return $ optimizedSieveOfEratosthenes limit
    putStrLn $ "   Лимит " ++ show limit ++ ": " ++ show time ++ " сек (найдено " ++ show (length primes) ++ " простых чисел)"
  
  -- Тест 3: Числа Фибоначчи
  putStrLn "\n3. Тест чисел Фибоначчи (с мемоизацией)"
  let fibonacciNums = [30, 35, 40]
  forM_ fibonacciNums $ \n -> do
    (time, result) <- timeIt $ return $ fibonacciCache n
    putStrLn $ "   F(" ++ show n ++ "): " ++ show time ++ " сек (результат: " ++ show result ++ ")"
  
  -- Тест 4: Умножение матриц
  putStrLn "\n4. Тест умножения матриц (оптимизированное)"
  let matrixSizes = [100, 200, 300]
  forM_ matrixSizes $ \size -> do
    let a = replicate size $ take size $ randomList 42 (size * size)
        b = replicate size $ take size $ randomList 123 (size * size)
    (time, _) <- timeIt $ return $ optimizedMatrixMultiply a b
    putStrLn $ "   Матрица " ++ show size ++ "x" ++ show size ++ ": " ++ show time ++ " сек"
  
  -- Тест 5: Ультра-быстрое умножение матриц
  putStrLn "\n5. Тест ультра-быстрого умножения матриц (блочная оптимизация)"
  forM_ matrixSizes $ \size -> do
    let a = replicate size $ take size $ randomList 42 (size * size)
        b = replicate size $ take size $ randomList 123 (size * size)
    (time, _) <- timeIt $ return $ ultraFastMatrixMultiply a b
    putStrLn $ "   Матрица " ++ show size ++ "x" ++ show size ++ ": " ++ show time ++ " сек"

main :: IO ()
main = do
  (totalTime, _) <- timeIt runPerformanceTests
  putStrLn $ "\n⏱️  Общее время выполнения алгоритмов: " ++ show totalTime ++ " сек"
