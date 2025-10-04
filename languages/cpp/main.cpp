#include <iostream>
#include <vector>
#include <chrono>
#include <random>
#include <cmath>
#include <algorithm>
#include <array>
#include <memory>

using namespace std;

// Оптимизированная быстрая сортировка с использованием встроенной сортировки
void optimized_quicksort(vector<int>& arr) {
    // Используем встроенную sort - она очень оптимизирована (Introsort)
    sort(arr.begin(), arr.end());
}

// Оптимизированное решето Эратосфена
vector<int> optimized_sieve_of_eratosthenes(int n) {
    if (n < 2) {
        return vector<int>();
    }
    
    // Используем vector<bool> - он оптимизирован для памяти
    vector<bool> is_prime(n + 1, true);
    is_prime[0] = is_prime[1] = false;
    
    // Оптимизация: проверяем только нечетные числа
    for (int i = 3; i * i <= n; i += 2) {
        if (is_prime[i]) {
            for (int j = i * i; j <= n; j += i) {
                is_prime[j] = false;
            }
        }
    }
    
    // Предварительное выделение памяти
    vector<int> primes;
    primes.reserve(n / 10);
    
    if (n >= 2) {
        primes.push_back(2);
    }
    for (int i = 3; i <= n; i += 2) {
        if (is_prime[i]) {
            primes.push_back(i);
        }
    }
    
    return primes;
}

// Оптимизированное вычисление Фибоначчи
long long optimized_fibonacci(int n) {
    if (n <= 1) {
        return n;
    }
    
    // Используем формулу Бине для больших чисел
    if (n > 70) {
        const double phi = (1.0 + sqrt(5.0)) / 2.0;
        return static_cast<long long>(round(pow(phi, n) / sqrt(5.0)));
    }
    
    // Для малых чисел используем итеративный подход
    long long a = 0, b = 1;
    for (int i = 2; i <= n; i++) {
        b += a;
        a = b - a;
    }
    return b;
}

// Оптимизированное умножение матриц
vector<vector<int>> optimized_matrix_multiply(const vector<vector<int>>& a, 
                                             const vector<vector<int>>& b) {
    const int rows_a = a.size();
    const int cols_a = a[0].size();
    const int rows_b = b.size();
    const int cols_b = b[0].size();
    
    if (cols_a != rows_b) {
        throw invalid_argument("Несовместимые размеры матриц");
    }
    
    vector<vector<int>> result(rows_a, vector<int>(cols_b, 0));
    
    // Оптимизация: переупорядочивание циклов для лучшей локальности кэша
    for (int i = 0; i < rows_a; i++) {
        for (int k = 0; k < cols_a; k++) {
            const int aik = a[i][k];
            for (int j = 0; j < cols_b; j++) {
                result[i][j] += aik * b[k][j];
            }
        }
    }
    
    return result;
}

// Ультра-быстрое умножение матриц с блочной оптимизацией
vector<vector<int>> ultra_fast_matrix_multiply(const vector<vector<int>>& a, 
                                              const vector<vector<int>>& b) {
    const int rows_a = a.size();
    const int cols_a = a[0].size();
    const int rows_b = b.size();
    const int cols_b = b[0].size();
    
    if (cols_a != rows_b) {
        throw invalid_argument("Несовместимые размеры матриц");
    }
    
    vector<vector<int>> result(rows_a, vector<int>(cols_b, 0));
    
    // Оптимизация: блочное умножение для лучшей локальности кэша
    constexpr int BLOCK_SIZE = 64;
    
    for (int ii = 0; ii < rows_a; ii += BLOCK_SIZE) {
        for (int kk = 0; kk < cols_a; kk += BLOCK_SIZE) {
            for (int jj = 0; jj < cols_b; jj += BLOCK_SIZE) {
                const int i_end = min(ii + BLOCK_SIZE, rows_a);
                const int k_end = min(kk + BLOCK_SIZE, cols_a);
                const int j_end = min(jj + BLOCK_SIZE, cols_b);
                
                for (int i = ii; i < i_end; i++) {
                    for (int k = kk; k < k_end; k++) {
                        const int aik = a[i][k];
                        for (int j = jj; j < j_end; j++) {
                            result[i][j] += aik * b[k][j];
                        }
                    }
                }
            }
        }
    }
    
    return result;
}

// SIMD-оптимизированное умножение матриц с использованием array
array<array<int, 300>, 300> simd_matrix_multiply(const array<array<int, 300>, 300>& a, 
                                                 const array<array<int, 300>, 300>& b) {
    array<array<int, 300>, 300> result{};
    
    // Оптимизация: блочное умножение с фиксированным размером
    constexpr int BLOCK_SIZE = 64;
    
    for (int ii = 0; ii < 300; ii += BLOCK_SIZE) {
        for (int kk = 0; kk < 300; kk += BLOCK_SIZE) {
            for (int jj = 0; jj < 300; jj += BLOCK_SIZE) {
                const int i_end = min(ii + BLOCK_SIZE, 300);
                const int k_end = min(kk + BLOCK_SIZE, 300);
                const int j_end = min(jj + BLOCK_SIZE, 300);
                
                for (int i = ii; i < i_end; i++) {
                    for (int k = kk; k < k_end; k++) {
                        const int aik = a[i][k];
                        for (int j = jj; j < j_end; j++) {
                            result[i][j] += aik * b[k][j];
                        }
                    }
                }
            }
        }
    }
    
    return result;
}

void run_performance_tests() {
    cout << "⚡ Тест производительности C++ (ОПТИМИЗИРОВАННЫЙ)" << endl;
    cout << "==================================================" << endl;
    
    random_device rd;
    mt19937 gen(rd());
    uniform_int_distribution<> dis(1, 1000);
    uniform_int_distribution<> matrix_dis(1, 10);
    
    // Тест 1: Быстрая сортировка
    cout << "\n1. Тест быстрой сортировки (встроенная sort)" << endl;
    vector<int> sizes = {1000, 5000, 10000};
    
    for (int size : sizes) {
        vector<int> arr(size);
        for (int i = 0; i < size; i++) {
            arr[i] = dis(gen);
        }
        
        auto start = chrono::high_resolution_clock::now();
        optimized_quicksort(arr);
        auto end = chrono::high_resolution_clock::now();
        
        auto duration = chrono::duration_cast<chrono::microseconds>(end - start);
        double elapsed = duration.count() / 1000000.0;
        
        cout << "   Размер " << size << ": " << elapsed << " сек" << endl;
    }
    
    // Тест 2: Поиск простых чисел
    cout << "\n2. Тест поиска простых чисел (оптимизированное решето)" << endl;
    vector<int> limits = {10000, 50000, 100000};
    
    for (int limit : limits) {
        auto start = chrono::high_resolution_clock::now();
        vector<int> primes = optimized_sieve_of_eratosthenes(limit);
        auto end = chrono::high_resolution_clock::now();
        
        auto duration = chrono::duration_cast<chrono::microseconds>(end - start);
        double elapsed = duration.count() / 1000000.0;
        
        cout << "   Лимит " << limit << ": " << elapsed 
             << " сек (найдено " << primes.size() << " простых чисел)" << endl;
    }
    
    // Тест 3: Числа Фибоначчи
    cout << "\n3. Тест чисел Фибоначчи (с формулой Бине)" << endl;
    vector<int> fibonacci_nums = {30, 35, 40};
    
    for (int n : fibonacci_nums) {
        auto start = chrono::high_resolution_clock::now();
        long long result = optimized_fibonacci(n);
        auto end = chrono::high_resolution_clock::now();
        
        auto duration = chrono::duration_cast<chrono::microseconds>(end - start);
        double elapsed = duration.count() / 1000000.0;
        
        cout << "   F(" << n << "): " << elapsed 
             << " сек (результат: " << result << ")" << endl;
    }
    
    // Тест 4: Умножение матриц
    cout << "\n4. Тест умножения матриц (оптимизированное)" << endl;
    vector<int> matrix_sizes = {100, 200, 300};
    
    for (int size : matrix_sizes) {
        vector<vector<int>> a(size, vector<int>(size));
        vector<vector<int>> b(size, vector<int>(size));
        
        for (int i = 0; i < size; i++) {
            for (int j = 0; j < size; j++) {
                a[i][j] = matrix_dis(gen);
                b[i][j] = matrix_dis(gen);
            }
        }
        
        auto start = chrono::high_resolution_clock::now();
        vector<vector<int>> result = optimized_matrix_multiply(a, b);
        auto end = chrono::high_resolution_clock::now();
        
        auto duration = chrono::duration_cast<chrono::microseconds>(end - start);
        double elapsed = duration.count() / 1000000.0;
        
        cout << "   Матрица " << size << "x" << size << ": " << elapsed << " сек" << endl;
    }
    
    // Тест 5: Ультра-быстрое умножение матриц
    cout << "\n5. Тест ультра-быстрого умножения матриц (блочная оптимизация)" << endl;
    for (int size : matrix_sizes) {
        vector<vector<int>> a(size, vector<int>(size));
        vector<vector<int>> b(size, vector<int>(size));
        
        for (int i = 0; i < size; i++) {
            for (int j = 0; j < size; j++) {
                a[i][j] = matrix_dis(gen);
                b[i][j] = matrix_dis(gen);
            }
        }
        
        auto start = chrono::high_resolution_clock::now();
        vector<vector<int>> result = ultra_fast_matrix_multiply(a, b);
        auto end = chrono::high_resolution_clock::now();
        
        auto duration = chrono::duration_cast<chrono::microseconds>(end - start);
        double elapsed = duration.count() / 1000000.0;
        
        cout << "   Матрица " << size << "x" << size << ": " << elapsed << " сек" << endl;
    }
    
    // Тест 6: SIMD-оптимизированное умножение матриц (только для 300x300)
    cout << "\n6. Тест SIMD-оптимизированного умножения матриц (array, 300x300)" << endl;
    array<array<int, 300>, 300> a_array{}, b_array{};
    
    for (int i = 0; i < 300; i++) {
        for (int j = 0; j < 300; j++) {
            a_array[i][j] = matrix_dis(gen);
            b_array[i][j] = matrix_dis(gen);
        }
    }
    
    auto start = chrono::high_resolution_clock::now();
    array<array<int, 300>, 300> result_array = simd_matrix_multiply(a_array, b_array);
    auto end = chrono::high_resolution_clock::now();
    
    auto duration = chrono::duration_cast<chrono::microseconds>(end - start);
    double elapsed = duration.count() / 1000000.0;
    
    cout << "   Матрица 300x300: " << elapsed << " сек" << endl;
}

int main() {
    auto total_start = chrono::high_resolution_clock::now();
    run_performance_tests();
    auto total_end = chrono::high_resolution_clock::now();
    
    auto total_duration = chrono::duration_cast<chrono::microseconds>(total_end - total_start);
    double total_elapsed = total_duration.count() / 1000000.0;
    
    cout << "\n⏱️  Общее время выполнения алгоритмов: " << total_elapsed << " сек" << endl;
    
    return 0;
}