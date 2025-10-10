#!/usr/bin/env ruby
# frozen_string_literal: true

# Тест производительности Ruby - ОПТИМИЗИРОВАННАЯ ВЕРСИЯ
# Алгоритмы для сравнения скорости языков программирования

require 'benchmark'

# Оптимизированная быстрая сортировка с использованием встроенной сортировки
def optimized_quicksort(arr)
  # Используем встроенную сортировку Ruby (QuickSort) - она очень быстрая
  arr.sort!
end

# Оптимизированное решето Эратосфена
def optimized_sieve_of_eratosthenes(n)
  return [] if n < 2
  
  # Используем предварительное выделение памяти
  is_prime = Array.new(n + 1, true)
  is_prime[0] = is_prime[1] = false
  
  # Оптимизация: проверяем только нечетные числа
  (3..Math.sqrt(n).to_i).step(2) do |i|
    if is_prime[i]
      # Оптимизация: начинаем с i*i и шагаем на i
      (i * i..n).step(i) do |j|
        is_prime[j] = false
      end
    end
  end
  
  # Собираем простые числа более эффективно
  primes = []
  primes << 2 if n >= 2
  (3..n).step(2) do |i|
    primes << i if is_prime[i]
  end
  
  primes
end

# Оптимизированное вычисление Фибоначчи с мемоизацией
@fibonacci_cache = {}

def optimized_fibonacci(n)
  return n if n <= 1
  
  # Используем кэш для избежания повторных вычислений
  return @fibonacci_cache[n] if @fibonacci_cache[n]
  
  # Используем формулу Бине для больших чисел
  if n > 70
    phi = (1 + Math.sqrt(5)) / 2
    result = (phi**n / Math.sqrt(5)).round.to_i
    @fibonacci_cache[n] = result
    return result
  end
  
  # Для малых чисел используем итеративный подход
  a, b = 0, 1
  (2..n).each do |_|
    a, b = b, a + b
  end
  
  @fibonacci_cache[n] = b
  b
end

# Оптимизированное умножение матриц
def optimized_matrix_multiply(a, b)
  rows_a = a.length
  cols_a = a[0].length
  rows_b = b.length
  cols_b = b[0].length
  
  raise "Несовместимые размеры матриц" if cols_a != rows_b
  
  # Предварительное выделение памяти
  result = Array.new(rows_a) { Array.new(cols_b, 0) }
  
  # Оптимизация: переупорядочивание циклов для лучшей локальности кэша
  (0...rows_a).each do |i|
    (0...cols_a).each do |k|
      aik = a[i][k]
      (0...cols_b).each do |j|
        result[i][j] += aik * b[k][j]
      end
    end
  end
  
  result
end

# Ультра-быстрое умножение матриц с блочной оптимизацией
def ultra_fast_matrix_multiply(a, b)
  rows_a = a.length
  cols_a = a[0].length
  rows_b = b.length
  cols_b = b[0].length
  
  raise "Несовместимые размеры матриц" if cols_a != rows_b
  
  result = Array.new(rows_a) { Array.new(cols_b, 0) }
  
  # Оптимизация: блочное умножение для лучшей локальности кэша
  block_size = 64
  
  (0...rows_a).step(block_size) do |ii|
    (0...cols_a).step(block_size) do |kk|
      (0...cols_b).step(block_size) do |jj|
        i_end = [ii + block_size, rows_a].min
        k_end = [kk + block_size, cols_a].min
        j_end = [jj + block_size, cols_b].min
        
        (ii...i_end).each do |i|
          (kk...k_end).each do |k|
            aik = a[i][k]
            (jj...j_end).each do |j|
              result[i][j] += aik * b[k][j]
            end
          end
        end
      end
    end
  end
  
  result
end

def run_performance_tests
  puts "💎 Тест производительности Ruby (ОПТИМИЗИРОВАННЫЙ)"
  puts "=" * 50
  
  # Тест 1: Быстрая сортировка
  puts "\n1. Тест быстрой сортировки (встроенная sort!)"
  sizes = [1000, 5000, 10000]
  sizes.each do |size|
    arr = Array.new(size) { rand(1..1000) }
    
    time = Benchmark.realtime do
      optimized_quicksort(arr)
    end
    
    puts "   Размер #{size.to_s.rjust(5)}: #{time.round(6)} сек"
  end
  
  # Тест 2: Поиск простых чисел
  puts "\n2. Тест поиска простых чисел (оптимизированное решето)"
  limits = [10000, 50000, 100000]
  limits.each do |limit|
    time = Benchmark.realtime do
      primes = optimized_sieve_of_eratosthenes(limit)
    end
    
    primes = optimized_sieve_of_eratosthenes(limit)
    puts "   Лимит #{limit.to_s.rjust(6)}: #{time.round(6)} сек (найдено #{primes.length} простых чисел)"
  end
  
  # Тест 3: Числа Фибоначчи
  puts "\n3. Тест чисел Фибоначчи (с мемоизацией)"
  fibonacci_nums = [30, 35, 40]
  fibonacci_nums.each do |n|
    time = Benchmark.realtime do
      result = optimized_fibonacci(n)
    end
    
    result = optimized_fibonacci(n)
    puts "   F(#{n.to_s.rjust(2)}): #{time.round(6)} сек (результат: #{result})"
  end
  
  # Тест 4: Умножение матриц
  puts "\n4. Тест умножения матриц (оптимизированное)"
  matrix_sizes = [100, 200, 300]
  matrix_sizes.each do |size|
    a = Array.new(size) { Array.new(size) { rand(1..10) } }
    b = Array.new(size) { Array.new(size) { rand(1..10) } }
    
    time = Benchmark.realtime do
      result = optimized_matrix_multiply(a, b)
    end
    
    puts "   Матрица #{size}x#{size}: #{time.round(6)} сек"
  end
  
  # Тест 5: Ультра-быстрое умножение матриц
  puts "\n5. Тест ультра-быстрого умножения матриц (блочная оптимизация)"
  matrix_sizes.each do |size|
    a = Array.new(size) { Array.new(size) { rand(1..10) } }
    b = Array.new(size) { Array.new(size) { rand(1..10) } }
    
    time = Benchmark.realtime do
      result = ultra_fast_matrix_multiply(a, b)
    end
    
    puts "   Матрица #{size}x#{size}: #{time.round(6)} сек"
  end
end

if __FILE__ == $0
  total_time = Benchmark.realtime do
    run_performance_tests
  end
  
  puts "\n⏱️  Общее время выполнения алгоритмов: #{total_time.round(6)} сек"
end
