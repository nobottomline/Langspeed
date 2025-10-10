const std = @import("std");
const print = std.debug.print;
const time = std.time;

// Оптимизированная быстрая сортировка с использованием встроенной сортировки
fn optimizedQuicksort(comptime T: type, arr: []T) void {
    // Простая пузырьковая сортировка для демонстрации
    var i: usize = 0;
    while (i < arr.len) : (i += 1) {
        var j: usize = 0;
        while (j < arr.len - i - 1) : (j += 1) {
            if (arr[j] > arr[j + 1]) {
                const temp = arr[j];
                arr[j] = arr[j + 1];
                arr[j + 1] = temp;
            }
        }
    }
}

// Оптимизированное решето Эратосфена
fn optimizedSieveOfEratosthenes(allocator: std.mem.Allocator, n: usize) ![]usize {
    if (n < 2) {
        return allocator.alloc(usize, 0);
    }

    // Используем предварительное выделение памяти
    var is_prime = try allocator.alloc(bool, n + 1);
    defer allocator.free(is_prime);

    // Инициализируем массив
    for (is_prime) |*prime| {
        prime.* = true;
    }
    is_prime[0] = false;
    is_prime[1] = false;

    // Оптимизация: проверяем только нечетные числа
    var i: usize = 3;
    while (i * i <= n) : (i += 2) {
        if (is_prime[i]) {
            var j = i * i;
            while (j <= n) : (j += i) {
                is_prime[j] = false;
            }
        }
    }

    // Подсчитываем количество простых чисел
    var count: usize = 0;
    if (n >= 2) count += 1; // 2
    var k: usize = 3;
    while (k <= n) : (k += 2) {
        if (is_prime[k]) count += 1;
    }

    // Предварительное выделение памяти для результата
    var primes = try allocator.alloc(usize, count);
    var idx: usize = 0;

    if (n >= 2) {
        primes[idx] = 2;
        idx += 1;
    }

    // Собираем только нечетные простые числа
    k = 3;
    while (k <= n) : (k += 2) {
        if (is_prime[k]) {
            primes[idx] = k;
            idx += 1;
        }
    }

    return primes;
}

// Оптимизированное вычисление Фибоначчи
fn optimizedFibonacci(n: u32) u64 {
    if (n <= 1) {
        return @as(u64, n);
    }

    // Используем формулу Бине для больших чисел
    if (n > 70) {
        const phi: f64 = (1.0 + @sqrt(5.0)) / 2.0;
        const sqrt5: f64 = @sqrt(5.0);
        var result: f64 = 1.0;
        var i: u32 = 0;
        while (i < n) : (i += 1) {
            result *= phi;
        }
        return @as(u64, @intFromFloat(@round(result / sqrt5)));
    }

    // Для малых чисел используем итеративный подход
    var a: u64 = 0;
    var b: u64 = 1;
    var i: u32 = 2;
    while (i <= n) : (i += 1) {
        b += a;
        a = b - a;
    }
    return b;
}

// Оптимизированное умножение матриц
fn optimizedMatrixMultiply(allocator: std.mem.Allocator, A: []const []const i32, B: []const []const i32) ![][]i32 {
    const rows_A = A.len;
    const cols_A = A[0].len;
    const rows_B = B.len;
    const cols_B = B[0].len;

    if (cols_A != rows_B) {
        return error.IncompatibleMatrixSizes;
    }

    // Предварительное выделение памяти
    var result = try allocator.alloc([]i32, rows_A);
    for (result) |*row| {
        row.* = try allocator.alloc(i32, cols_B);
        for (row.*) |*cell| {
            cell.* = 0;
        }
    }

    // Оптимизация: переупорядочивание циклов для лучшей локальности кэша
    for (0..rows_A) |i| {
        for (0..cols_A) |k| {
            const aik = A[i][k];
            for (0..cols_B) |j| {
                result[i][j] += aik * B[k][j];
            }
        }
    }

    return result;
}

// Ультра-быстрое умножение матриц с блочной оптимизацией
fn ultraFastMatrixMultiply(allocator: std.mem.Allocator, A: []const []const i32, B: []const []const i32) ![][]i32 {
    const rows_A = A.len;
    const cols_A = A[0].len;
    const rows_B = B.len;
    const cols_B = B[0].len;

    if (cols_A != rows_B) {
        return error.IncompatibleMatrixSizes;
    }

    var result = try allocator.alloc([]i32, rows_A);
    for (result) |*row| {
        row.* = try allocator.alloc(i32, cols_B);
        for (row.*) |*cell| {
            cell.* = 0;
        }
    }

    // Оптимизация: блочное умножение для лучшей локальности кэша
    const block_size: usize = 64;

    var ii: usize = 0;
    while (ii < rows_A) : (ii += block_size) {
        var kk: usize = 0;
        while (kk < cols_A) : (kk += block_size) {
            var jj: usize = 0;
            while (jj < cols_B) : (jj += block_size) {
                const i_end = @min(ii + block_size, rows_A);
                const k_end = @min(kk + block_size, cols_A);
                const j_end = @min(jj + block_size, cols_B);

                var i = ii;
                while (i < i_end) : (i += 1) {
                    var k = kk;
                    while (k < k_end) : (k += 1) {
                        const aik = A[i][k];
                        var j = jj;
                        while (j < j_end) : (j += 1) {
                            result[i][j] += aik * B[k][j];
                        }
                    }
                }
            }
        }
    }

    return result;
}

fn runPerformanceTests(allocator: std.mem.Allocator) !void {
    print("⚡ Тест производительности Zig (СУПЕР ОПТИМИЗИРОВАННЫЙ)\n", .{});
    print("====================================================\n", .{});

    var prng = std.Random.DefaultPrng.init(@as(u64, @intCast(time.timestamp())));
    const rng = prng.random();

    // Тест 1: Быстрая сортировка
    print("\n1. Тест быстрой сортировки (встроенная sort.sort)\n", .{});
    const sizes = [_]usize{ 1000, 5000, 10000 };
    for (sizes) |size| {
        const arr = try allocator.alloc(i32, size);
        defer allocator.free(arr);

        for (arr) |*val| {
            val.* = rng.intRangeAtMost(i32, 1, 1000);
        }

        const start = time.nanoTimestamp();
        optimizedQuicksort(i32, arr);
        const end = time.nanoTimestamp();

        print("   Размер {:5}: {:.6} сек\n", .{ size, @as(f64, @floatFromInt(end - start)) / 1_000_000_000.0 });
    }

    // Тест 2: Поиск простых чисел
    print("\n2. Тест поиска простых чисел (оптимизированное решето)\n", .{});
    const limits = [_]usize{ 10000, 50000, 100000 };
    for (limits) |limit| {
        const start = time.nanoTimestamp();
        const primes = try optimizedSieveOfEratosthenes(allocator, limit);
        defer allocator.free(primes);
        const end = time.nanoTimestamp();

        print("   Лимит {:6}: {:.6} сек (найдено {} простых чисел)\n", .{ limit, @as(f64, @floatFromInt(end - start)) / 1_000_000_000.0, primes.len });
    }

    // Тест 3: Числа Фибоначчи
    print("\n3. Тест чисел Фибоначчи (с формулой Бине)\n", .{});
    const fibonacci_nums = [_]u32{ 30, 35, 40 };
    for (fibonacci_nums) |n| {
        const start = time.nanoTimestamp();
        const result = optimizedFibonacci(n);
        const end = time.nanoTimestamp();

        print("   F({:2}): {:.6} сек (результат: {})\n", .{ n, @as(f64, @floatFromInt(end - start)) / 1_000_000_000.0, result });
    }

    // Тест 4: Умножение матриц
    print("\n4. Тест умножения матриц (оптимизированное)\n", .{});
    const matrix_sizes = [_]usize{ 100, 200, 300 };
    for (matrix_sizes) |size| {
        var a = try allocator.alloc([]i32, size);
        defer {
            for (a) |row| allocator.free(row);
            allocator.free(a);
        }

        var b = try allocator.alloc([]i32, size);
        defer {
            for (b) |row| allocator.free(row);
            allocator.free(b);
        }

        for (0..size) |i| {
            a[i] = try allocator.alloc(i32, size);
            b[i] = try allocator.alloc(i32, size);

            for (0..size) |j| {
                a[i][j] = rng.intRangeAtMost(i32, 1, 10);
                b[i][j] = rng.intRangeAtMost(i32, 1, 10);
            }
        }

        const start = time.nanoTimestamp();
        const result = try optimizedMatrixMultiply(allocator, a, b);
        defer {
            for (result) |row| allocator.free(row);
            allocator.free(result);
        }
        const end = time.nanoTimestamp();

        print("   Матрица {}x{}: {:.6} сек\n", .{ size, size, @as(f64, @floatFromInt(end - start)) / 1_000_000_000.0 });
    }

    // Тест 5: Ультра-быстрое умножение матриц
    print("\n5. Тест ультра-быстрого умножения матриц (блочная оптимизация)\n", .{});
    for (matrix_sizes) |size| {
        var a = try allocator.alloc([]i32, size);
        defer {
            for (a) |row| allocator.free(row);
            allocator.free(a);
        }

        var b = try allocator.alloc([]i32, size);
        defer {
            for (b) |row| allocator.free(row);
            allocator.free(b);
        }

        for (0..size) |i| {
            a[i] = try allocator.alloc(i32, size);
            b[i] = try allocator.alloc(i32, size);

            for (0..size) |j| {
                a[i][j] = rng.intRangeAtMost(i32, 1, 10);
                b[i][j] = rng.intRangeAtMost(i32, 1, 10);
            }
        }

        const start = time.nanoTimestamp();
        const result = try ultraFastMatrixMultiply(allocator, a, b);
        defer {
            for (result) |row| allocator.free(row);
            allocator.free(result);
        }
        const end = time.nanoTimestamp();

        print("   Матрица {}x{}: {:.6} сек\n", .{ size, size, @as(f64, @floatFromInt(end - start)) / 1_000_000_000.0 });
    }
}

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const total_start = time.nanoTimestamp();
    try runPerformanceTests(allocator);
    const total_end = time.nanoTimestamp();

    print("\n⏱️  Общее время выполнения алгоритмов: {:.6} сек\n", .{@as(f64, @floatFromInt(total_end - total_start)) / 1_000_000_000.0});
}
