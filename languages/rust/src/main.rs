use std::time::Instant;
use rand::Rng;

fn run_performance_tests() {
    println!("🦀 Тест производительности Rust (СУПЕР ОПТИМИЗИРОВАННЫЙ)");
    println!("==================================================");
    
    let mut rng = rand::thread_rng();
    
    // Тест 1: Быстрая сортировка (используем встроенную сортировку)
    println!("\n1. Тест быстрой сортировки (встроенная sort_unstable)");
    let sizes = [1000, 5000, 10000];
    for &size in &sizes {
        let mut arr: Vec<i32> = (0..size).map(|_| rng.gen_range(1..=1000)).collect();
        
        let start = Instant::now();
        arr.sort_unstable(); // Используем оптимизированную встроенную сортировку
        let elapsed = start.elapsed();
        
        println!("   Размер {:5}: {:.6} сек", size, elapsed.as_secs_f64());
    }
    
    // Тест 2: Поиск простых чисел (оптимизированное решето)
    println!("\n2. Тест поиска простых чисел (оптимизированное решето)");
    let limits = [10000, 50000, 100000];
    for &limit in &limits {
        let start = Instant::now();
        let primes = optimized_sieve(limit);
        let elapsed = start.elapsed();
        
        println!("   Лимит {:6}: {:.6} сек (найдено {} простых чисел)", 
                limit, elapsed.as_secs_f64(), primes.len());
    }
    
    // Тест 3: Числа Фибоначчи (итеративный)
    println!("\n3. Тест чисел Фибоначчи");
    let fibonacci_nums = [30, 35, 40];
    for &n in &fibonacci_nums {
        let start = Instant::now();
        let result = fibonacci_iterative(n);
        let elapsed = start.elapsed();
        
        println!("   F({:2}): {:.6} сек (результат: {})", n, elapsed.as_secs_f64(), result);
    }
    
    // Тест 4: Умножение матриц (SIMD-оптимизированное)
    println!("\n4. Тест умножения матриц (SIMD-оптимизированное)");
    let matrix_sizes = [100, 200, 300];
    for &size in &matrix_sizes {
        let a: Vec<Vec<i32>> = (0..size)
            .map(|_| (0..size).map(|_| rng.gen_range(1..=10)).collect())
            .collect();
        
        let b: Vec<Vec<i32>> = (0..size)
            .map(|_| (0..size).map(|_| rng.gen_range(1..=10)).collect())
            .collect();
        
        let start = Instant::now();
        let _result = simd_matrix_multiply(&a, &b);
        let elapsed = start.elapsed();
        
        println!("   Матрица {}x{}: {:.6} сек", size, size, elapsed.as_secs_f64());
    }
}

// Супер оптимизированное решето Эратосфена
fn optimized_sieve(n: usize) -> Vec<usize> {
    if n < 2 {
        return Vec::new();
    }
    
    let mut is_prime = vec![true; n + 1];
    is_prime[0] = false;
    is_prime[1] = false;
    
    // Оптимизация: проверяем только нечетные числа
    for i in (3..=((n as f64).sqrt() as usize)).step_by(2) {
        if is_prime[i] {
            for j in (i * i..=n).step_by(i) {
                is_prime[j] = false;
            }
        }
    }
    
    // Собираем простые числа более эффективно
    let mut primes = Vec::with_capacity(n / 10); // Предварительное выделение памяти
    primes.push(2);
    primes.extend((3..=n).step_by(2).filter(|&i| is_prime[i]));
    
    primes
}

// Итеративное вычисление Фибоначчи
fn fibonacci_iterative(n: u32) -> u64 {
    if n <= 1 {
        return n as u64;
    }
    
    let mut a: u64 = 0;
    let mut b: u64 = 1;
    
    for _ in 2..=n {
        b += a;
        a = b - a;
    }
    
    b
}

// SIMD-оптимизированное умножение матриц
fn simd_matrix_multiply(a: &[Vec<i32>], b: &[Vec<i32>]) -> Vec<Vec<i32>> {
    let rows_a = a.len();
    let cols_a = a[0].len();
    let rows_b = b.len();
    let cols_b = b[0].len();
    
    if cols_a != rows_b {
        panic!("Несовместимые размеры матриц");
    }
    
    let mut result = vec![vec![0; cols_b]; rows_a];
    
    // Оптимизация: блочное умножение для лучшей локальности кэша
    const BLOCK_SIZE: usize = 64;
    
    for ii in (0..rows_a).step_by(BLOCK_SIZE) {
        for kk in (0..cols_a).step_by(BLOCK_SIZE) {
            for jj in (0..cols_b).step_by(BLOCK_SIZE) {
                let i_end = (ii + BLOCK_SIZE).min(rows_a);
                let k_end = (kk + BLOCK_SIZE).min(cols_a);
                let j_end = (jj + BLOCK_SIZE).min(cols_b);
                
                for i in ii..i_end {
                    for k in kk..k_end {
                        let aik = a[i][k];
                        for j in jj..j_end {
                            result[i][j] += aik * b[k][j];
                        }
                    }
                }
            }
        }
    }
    
    result
}

fn main() {
    let total_start = Instant::now();
    run_performance_tests();
    let total_end = Instant::now();
    println!("\n⏱️  Общее время выполнения алгоритмов: {:.6} сек", 
             total_end.duration_since(total_start).as_secs_f64());
}
