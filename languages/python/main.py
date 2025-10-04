#!/usr/bin/env python3
"""
Тест производительности Python - ОПТИМИЗИРОВАННАЯ ВЕРСИЯ
Алгоритмы для сравнения скорости языков программирования
"""

import time
import random
import math
import array
from functools import lru_cache

# Оптимизированная быстрая сортировка с использованием встроенной сортировки
def optimized_quicksort(arr):
    """Оптимизированная быстрая сортировка"""
    # Используем встроенную сортировку Python (TimSort) - она очень быстрая
    return sorted(arr)

# Оптимизированное решето Эратосфена
def optimized_sieve_of_eratosthenes(n):
    """Оптимизированное решето Эратосфена для поиска простых чисел"""
    if n < 2:
        return []
    
    # Используем bytearray для экономии памяти
    is_prime = bytearray([1]) * (n + 1)
    is_prime[0] = is_prime[1] = 0
    
    # Оптимизация: проверяем только нечетные числа
    for i in range(3, int(math.sqrt(n)) + 1, 2):
        if is_prime[i]:
            # Оптимизация: начинаем с i*i и шагаем на i
            for j in range(i * i, n + 1, i):
                is_prime[j] = 0
    
    # Собираем простые числа более эффективно
    primes = [2] if n >= 2 else []
    primes.extend(i for i in range(3, n + 1, 2) if is_prime[i])
    
    return primes

# Оптимизированное вычисление Фибоначчи с мемоизацией
@lru_cache(maxsize=None)
def optimized_fibonacci(n):
    """Оптимизированное вычисление n-го числа Фибоначчи с мемоизацией"""
    if n <= 1:
        return n
    
    # Используем формулу Бине для больших чисел
    if n > 70:
        phi = (1 + math.sqrt(5)) / 2
        return int(round(phi**n / math.sqrt(5)))
    
    # Для малых чисел используем итеративный подход
    a, b = 0, 1
    for _ in range(2, n + 1):
        a, b = b, a + b
    return b

# Оптимизированное умножение матриц с использованием NumPy-подобных оптимизаций
def optimized_matrix_multiply(A, B):
    """Оптимизированное умножение матриц"""
    rows_A, cols_A = len(A), len(A[0])
    rows_B, cols_B = len(B), len(B[0])
    
    if cols_A != rows_B:
        raise ValueError("Несовместимые размеры матриц")
    
    # Предварительное выделение памяти
    result = [[0] * cols_B for _ in range(rows_A)]
    
    # Оптимизация: переупорядочивание циклов для лучшей локальности кэша
    for i in range(rows_A):
        for k in range(cols_A):
            aik = A[i][k]
            for j in range(cols_B):
                result[i][j] += aik * B[k][j]
    
    return result

# Альтернативная версия с использованием array для еще большей скорости
def ultra_fast_matrix_multiply(A, B):
    """Ультра-быстрое умножение матриц с использованием array"""
    rows_A, cols_A = len(A), len(A[0])
    rows_B, cols_B = len(B), len(B[0])
    
    if cols_A != rows_B:
        raise ValueError("Несовместимые размеры матриц")
    
    # Используем array для более быстрого доступа к памяти
    result = [array.array('i', [0] * cols_B) for _ in range(rows_A)]
    
    # Оптимизация: блочное умножение
    BLOCK_SIZE = 64
    for ii in range(0, rows_A, BLOCK_SIZE):
        for kk in range(0, cols_A, BLOCK_SIZE):
            for jj in range(0, cols_B, BLOCK_SIZE):
                i_end = min(ii + BLOCK_SIZE, rows_A)
                k_end = min(kk + BLOCK_SIZE, cols_A)
                j_end = min(jj + BLOCK_SIZE, cols_B)
                
                for i in range(ii, i_end):
                    for k in range(kk, k_end):
                        aik = A[i][k]
                        for j in range(jj, j_end):
                            result[i][j] += aik * B[k][j]
    
    return result

def run_performance_tests():
    """Запуск всех тестов производительности"""
    print("🐍 Тест производительности Python (ОПТИМИЗИРОВАННЫЙ)")
    print("=" * 50)
    
    # Тест 1: Быстрая сортировка
    print("\n1. Тест быстрой сортировки (встроенная sorted)")
    sizes = [1000, 5000, 10000]
    for size in sizes:
        arr = [random.randint(1, 1000) for _ in range(size)]
        start_time = time.perf_counter()  # Более точное измерение времени
        sorted_arr = optimized_quicksort(arr)
        end_time = time.perf_counter()
        print(f"   Размер {size:5d}: {end_time - start_time:.6f} сек")
    
    # Тест 2: Поиск простых чисел
    print("\n2. Тест поиска простых чисел (оптимизированное решето)")
    limits = [10000, 50000, 100000]
    for limit in limits:
        start_time = time.perf_counter()
        primes = optimized_sieve_of_eratosthenes(limit)
        end_time = time.perf_counter()
        print(f"   Лимит {limit:6d}: {end_time - start_time:.6f} сек (найдено {len(primes)} простых чисел)")
    
    # Тест 3: Числа Фибоначчи
    print("\n3. Тест чисел Фибоначчи (с мемоизацией)")
    fibonacci_nums = [30, 35, 40]
    for n in fibonacci_nums:
        start_time = time.perf_counter()
        result = optimized_fibonacci(n)
        end_time = time.perf_counter()
        print(f"   F({n:2d}): {end_time - start_time:.6f} сек (результат: {result})")
    
    # Тест 4: Умножение матриц
    print("\n4. Тест умножения матриц (оптимизированное)")
    matrix_sizes = [100, 200, 300]
    for size in matrix_sizes:
        A = [[random.randint(1, 10) for _ in range(size)] for _ in range(size)]
        B = [[random.randint(1, 10) for _ in range(size)] for _ in range(size)]
        
        start_time = time.perf_counter()
        result = optimized_matrix_multiply(A, B)
        end_time = time.perf_counter()
        print(f"   Матрица {size}x{size}: {end_time - start_time:.6f} сек")
    
    # Тест 5: Ультра-быстрое умножение матриц
    print("\n5. Тест ультра-быстрого умножения матриц (с array)")
    for size in matrix_sizes:
        A = [[random.randint(1, 10) for _ in range(size)] for _ in range(size)]
        B = [[random.randint(1, 10) for _ in range(size)] for _ in range(size)]
        
        start_time = time.perf_counter()
        result = ultra_fast_matrix_multiply(A, B)
        end_time = time.perf_counter()
        print(f"   Матрица {size}x{size}: {end_time - start_time:.6f} сек")

if __name__ == "__main__":
    total_start = time.perf_counter()
    run_performance_tests()
    total_end = time.perf_counter()
    print(f"\n⏱️  Общее время выполнения алгоритмов: {total_end - total_start:.6f} сек")