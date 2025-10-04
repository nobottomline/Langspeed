#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <math.h>
#include <string.h>

// Оптимизированная быстрая сортировка с использованием встроенной qsort
int compare_ints(const void* a, const void* b) {
    int arg1 = *(const int*)a;
    int arg2 = *(const int*)b;
    return (arg1 > arg2) - (arg1 < arg2);
}

void optimized_quicksort(int arr[], int n) {
    // Используем встроенную qsort - она очень оптимизирована
    qsort(arr, n, sizeof(int), compare_ints);
}

// Оптимизированное решето Эратосфена
int* optimized_sieve_of_eratosthenes(int n, int* count) {
    if (n < 2) {
        *count = 0;
        return NULL;
    }
    
    // Используем char вместо int для экономии памяти
    char* is_prime = (char*)calloc(n + 1, sizeof(char));
    for (int i = 0; i <= n; i++) {
        is_prime[i] = 1;
    }
    is_prime[0] = is_prime[1] = 0;
    
    // Оптимизация: проверяем только нечетные числа
    for (int i = 3; i * i <= n; i += 2) {
        if (is_prime[i]) {
            for (int j = i * i; j <= n; j += i) {
                is_prime[j] = 0;
            }
        }
    }
    
    // Подсчитываем простые числа
    int prime_count = (n >= 2) ? 1 : 0; // 2 - единственное четное простое
    for (int i = 3; i <= n; i += 2) {
        if (is_prime[i]) prime_count++;
    }
    
    // Предварительное выделение памяти
    int* primes = (int*)malloc(prime_count * sizeof(int));
    int index = 0;
    
    if (n >= 2) {
        primes[index++] = 2;
    }
    for (int i = 3; i <= n; i += 2) {
        if (is_prime[i]) {
            primes[index++] = i;
        }
    }
    
    free(is_prime);
    *count = prime_count;
    return primes;
}

// Оптимизированное вычисление Фибоначчи
long long optimized_fibonacci(int n) {
    if (n <= 1) {
        return n;
    }
    
    // Используем формулу Бине для больших чисел
    if (n > 70) {
        double phi = (1.0 + sqrt(5.0)) / 2.0;
        return (long long)round(pow(phi, n) / sqrt(5.0));
    }
    
    // Для малых чисел используем итеративный подход
    long long a = 0, b = 1;
    for (int i = 2; i <= n; i++) {
        long long temp = a + b;
        a = b;
        b = temp;
    }
    return b;
}

// Оптимизированное умножение матриц
void optimized_matrix_multiply(int** a, int** b, int** result, int size) {
    // Оптимизация: переупорядочивание циклов для лучшей локальности кэша
    for (int i = 0; i < size; i++) {
        for (int k = 0; k < size; k++) {
            int aik = a[i][k];
            for (int j = 0; j < size; j++) {
                result[i][j] += aik * b[k][j];
            }
        }
    }
}

// Ультра-быстрое умножение матриц с блочной оптимизацией
void ultra_fast_matrix_multiply(int** a, int** b, int** result, int size) {
    const int BLOCK_SIZE = 64;
    
    // Оптимизация: блочное умножение для лучшей локальности кэша
    for (int ii = 0; ii < size; ii += BLOCK_SIZE) {
        for (int kk = 0; kk < size; kk += BLOCK_SIZE) {
            for (int jj = 0; jj < size; jj += BLOCK_SIZE) {
                int i_end = (ii + BLOCK_SIZE < size) ? ii + BLOCK_SIZE : size;
                int k_end = (kk + BLOCK_SIZE < size) ? kk + BLOCK_SIZE : size;
                int j_end = (jj + BLOCK_SIZE < size) ? jj + BLOCK_SIZE : size;
                
                for (int i = ii; i < i_end; i++) {
                    for (int k = kk; k < k_end; k++) {
                        int aik = a[i][k];
                        for (int j = jj; j < j_end; j++) {
                            result[i][j] += aik * b[k][j];
                        }
                    }
                }
            }
        }
    }
}

// Освобождение памяти матрицы
void free_matrix(int** matrix, int size) {
    for (int i = 0; i < size; i++) {
        free(matrix[i]);
    }
    free(matrix);
}

// Создание матрицы с предварительным выделением памяти
int** create_matrix(int size) {
    int** matrix = (int**)malloc(size * sizeof(int*));
    for (int i = 0; i < size; i++) {
        matrix[i] = (int*)calloc(size, sizeof(int));
    }
    return matrix;
}

void run_performance_tests() {
    printf("⚡ Тест производительности C (ОПТИМИЗИРОВАННЫЙ)\n");
    printf("==================================================\n");
    
    srand(time(NULL));
    
    // Тест 1: Быстрая сортировка
    printf("\n1. Тест быстрой сортировки (встроенная qsort)\n");
    int sizes[] = {1000, 5000, 10000};
    int sizes_count = sizeof(sizes) / sizeof(sizes[0]);
    
    for (int i = 0; i < sizes_count; i++) {
        int size = sizes[i];
        int* arr = (int*)malloc(size * sizeof(int));
        
        for (int j = 0; j < size; j++) {
            arr[j] = rand() % 1000 + 1;
        }
        
        clock_t start = clock();
        optimized_quicksort(arr, size);
        clock_t end = clock();
        
        double elapsed = ((double)(end - start)) / CLOCKS_PER_SEC;
        printf("   Размер %5d: %.6f сек\n", size, elapsed);
        
        free(arr);
    }
    
    // Тест 2: Поиск простых чисел
    printf("\n2. Тест поиска простых чисел (оптимизированное решето)\n");
    int limits[] = {10000, 50000, 100000};
    int limits_count = sizeof(limits) / sizeof(limits[0]);
    
    for (int i = 0; i < limits_count; i++) {
        int limit = limits[i];
        int count;
        
        clock_t start = clock();
        int* primes = optimized_sieve_of_eratosthenes(limit, &count);
        clock_t end = clock();
        
        double elapsed = ((double)(end - start)) / CLOCKS_PER_SEC;
        printf("   Лимит %6d: %.6f сек (найдено %d простых чисел)\n", 
               limit, elapsed, count);
        
        free(primes);
    }
    
    // Тест 3: Числа Фибоначчи
    printf("\n3. Тест чисел Фибоначчи (с формулой Бине)\n");
    int fibonacci_nums[] = {30, 35, 40};
    int fib_count = sizeof(fibonacci_nums) / sizeof(fibonacci_nums[0]);
    
    for (int i = 0; i < fib_count; i++) {
        int n = fibonacci_nums[i];
        
        clock_t start = clock();
        long long result = optimized_fibonacci(n);
        clock_t end = clock();
        
        double elapsed = ((double)(end - start)) / CLOCKS_PER_SEC;
        printf("   F(%2d): %.6f сек (результат: %lld)\n", n, elapsed, result);
    }
    
    // Тест 4: Умножение матриц
    printf("\n4. Тест умножения матриц (оптимизированное)\n");
    int matrix_sizes[] = {100, 200, 300};
    int matrix_count = sizeof(matrix_sizes) / sizeof(matrix_sizes[0]);
    
    for (int i = 0; i < matrix_count; i++) {
        int size = matrix_sizes[i];
        
        // Создание матриц
        int** a = create_matrix(size);
        int** b = create_matrix(size);
        int** result = create_matrix(size);
        
        for (int j = 0; j < size; j++) {
            for (int k = 0; k < size; k++) {
                a[j][k] = rand() % 10 + 1;
                b[j][k] = rand() % 10 + 1;
            }
        }
        
        clock_t start = clock();
        optimized_matrix_multiply(a, b, result, size);
        clock_t end = clock();
        
        double elapsed = ((double)(end - start)) / CLOCKS_PER_SEC;
        printf("   Матрица %dx%d: %.6f сек\n", size, size, elapsed);
        
        // Освобождение памяти
        free_matrix(a, size);
        free_matrix(b, size);
        free_matrix(result, size);
    }
    
    // Тест 5: Ультра-быстрое умножение матриц
    printf("\n5. Тест ультра-быстрого умножения матриц (блочная оптимизация)\n");
    for (int i = 0; i < matrix_count; i++) {
        int size = matrix_sizes[i];
        
        // Создание матриц
        int** a = create_matrix(size);
        int** b = create_matrix(size);
        int** result = create_matrix(size);
        
        for (int j = 0; j < size; j++) {
            for (int k = 0; k < size; k++) {
                a[j][k] = rand() % 10 + 1;
                b[j][k] = rand() % 10 + 1;
            }
        }
        
        clock_t start = clock();
        ultra_fast_matrix_multiply(a, b, result, size);
        clock_t end = clock();
        
        double elapsed = ((double)(end - start)) / CLOCKS_PER_SEC;
        printf("   Матрица %dx%d: %.6f сек\n", size, size, elapsed);
        
        // Освобождение памяти
        free_matrix(a, size);
        free_matrix(b, size);
        free_matrix(result, size);
    }
}

int main() {
    clock_t total_start = clock();
    run_performance_tests();
    clock_t total_end = clock();
    
    double total_elapsed = ((double)(total_end - total_start)) / CLOCKS_PER_SEC;
    printf("\n⏱️  Общее время выполнения алгоритмов: %.6f сек\n", total_elapsed);
    
    return 0;
}