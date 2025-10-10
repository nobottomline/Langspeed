-- Тест производительности Lua - ОПТИМИЗИРОВАННАЯ ВЕРСИЯ
-- Алгоритмы для сравнения скорости языков программирования

-- Оптимизированная быстрая сортировка с использованием встроенной сортировки
function optimized_quicksort(arr)
    -- Используем встроенную сортировку Lua (QuickSort) - она очень быстрая
    table.sort(arr)
end

-- Оптимизированное решето Эратосфена
function optimized_sieve_of_eratosthenes(n)
    if n < 2 then
        return {}
    end
    
    -- Используем предварительное выделение памяти
    local is_prime = {}
    for i = 0, n do
        is_prime[i] = true
    end
    is_prime[0] = false
    is_prime[1] = false
    
    -- Оптимизация: проверяем только нечетные числа
    for i = 3, math.sqrt(n), 2 do
        if is_prime[i] then
            -- Оптимизация: начинаем с i*i и шагаем на i
            for j = i * i, n, i do
                is_prime[j] = false
            end
        end
    end
    
    -- Собираем простые числа более эффективно
    local primes = {}
    if n >= 2 then
        table.insert(primes, 2)
    end
    
    for i = 3, n, 2 do
        if is_prime[i] then
            table.insert(primes, i)
        end
    end
    
    return primes
end

-- Оптимизированное вычисление Фибоначчи с мемоизацией
local fibonacci_cache = {}

function optimized_fibonacci(n)
    if n <= 1 then
        return n
    end
    
    -- Используем кэш для избежания повторных вычислений
    if fibonacci_cache[n] then
        return fibonacci_cache[n]
    end
    
    local result
    -- Используем формулу Бине для больших чисел
    if n > 70 then
        local phi = (1 + math.sqrt(5)) / 2
        result = math.floor(phi^n / math.sqrt(5) + 0.5)
    else
        -- Для малых чисел используем итеративный подход
        local a, b = 0, 1
        for i = 2, n do
            local temp = a + b
            a = b
            b = temp
        end
        result = b
    end
    
    fibonacci_cache[n] = result
    return result
end

-- Оптимизированное умножение матриц
function optimized_matrix_multiply(a, b)
    local rows_a = #a
    local cols_a = #a[1]
    local rows_b = #b
    local cols_b = #b[1]
    
    if cols_a ~= rows_b then
        error("Несовместимые размеры матриц")
    end
    
    -- Предварительное выделение памяти
    local result = {}
    for i = 1, rows_a do
        result[i] = {}
        for j = 1, cols_b do
            result[i][j] = 0
        end
    end
    
    -- Оптимизация: переупорядочивание циклов для лучшей локальности кэша
    for i = 1, rows_a do
        for k = 1, cols_a do
            local aik = a[i][k]
            for j = 1, cols_b do
                result[i][j] = result[i][j] + aik * b[k][j]
            end
        end
    end
    
    return result
end

-- Ультра-быстрое умножение матриц с блочной оптимизацией
function ultra_fast_matrix_multiply(a, b)
    local rows_a = #a
    local cols_a = #a[1]
    local rows_b = #b
    local cols_b = #b[1]
    
    if cols_a ~= rows_b then
        error("Несовместимые размеры матриц")
    end
    
    local result = {}
    for i = 1, rows_a do
        result[i] = {}
        for j = 1, cols_b do
            result[i][j] = 0
        end
    end
    
    -- Оптимизация: блочное умножение для лучшей локальности кэша
    local block_size = 64
    
    for ii = 1, rows_a, block_size do
        for kk = 1, cols_a, block_size do
            for jj = 1, cols_b, block_size do
                local i_end = math.min(ii + block_size - 1, rows_a)
                local k_end = math.min(kk + block_size - 1, cols_a)
                local j_end = math.min(jj + block_size - 1, cols_b)
                
                for i = ii, i_end do
                    for k = kk, k_end do
                        local aik = a[i][k]
                        for j = jj, j_end do
                            result[i][j] = result[i][j] + aik * b[k][j]
                        end
                    end
                end
            end
        end
    end
    
    return result
end

function run_performance_tests()
    print("🌙 Тест производительности Lua (ОПТИМИЗИРОВАННЫЙ)")
    print(string.rep("=", 50))
    
    -- Тест 1: Быстрая сортировка
    print("\n1. Тест быстрой сортировки (встроенная table.sort)")
    local sizes = {1000, 5000, 10000}
    for _, size in ipairs(sizes) do
        local arr = {}
        for i = 1, size do
            arr[i] = math.random(1, 1000)
        end
        
        local start_time = os.clock()
        optimized_quicksort(arr)
        local end_time = os.clock()
        
        print(string.format("   Размер %5d: %.6f сек", size, end_time - start_time))
    end
    
    -- Тест 2: Поиск простых чисел
    print("\n2. Тест поиска простых чисел (оптимизированное решето)")
    local limits = {10000, 50000, 100000}
    for _, limit in ipairs(limits) do
        local start_time = os.clock()
        local primes = optimized_sieve_of_eratosthenes(limit)
        local end_time = os.clock()
        
        print(string.format("   Лимит %6d: %.6f сек (найдено %d простых чисел)", 
              limit, end_time - start_time, #primes))
    end
    
    -- Тест 3: Числа Фибоначчи
    print("\n3. Тест чисел Фибоначчи (с мемоизацией)")
    local fibonacci_nums = {30, 35, 40}
    for _, n in ipairs(fibonacci_nums) do
        local start_time = os.clock()
        local result = optimized_fibonacci(n)
        local end_time = os.clock()
        
        print(string.format("   F(%2d): %.6f сек (результат: %d)", n, end_time - start_time, result))
    end
    
    -- Тест 4: Умножение матриц
    print("\n4. Тест умножения матриц (оптимизированное)")
    local matrix_sizes = {100, 200, 300}
    for _, size in ipairs(matrix_sizes) do
        local a = {}
        local b = {}
        for i = 1, size do
            a[i] = {}
            b[i] = {}
            for j = 1, size do
                a[i][j] = math.random(1, 10)
                b[i][j] = math.random(1, 10)
            end
        end
        
        local start_time = os.clock()
        local result = optimized_matrix_multiply(a, b)
        local end_time = os.clock()
        
        print(string.format("   Матрица %dx%d: %.6f сек", size, size, end_time - start_time))
    end
    
    -- Тест 5: Ультра-быстрое умножение матриц
    print("\n5. Тест ультра-быстрого умножения матриц (блочная оптимизация)")
    for _, size in ipairs(matrix_sizes) do
        local a = {}
        local b = {}
        for i = 1, size do
            a[i] = {}
            b[i] = {}
            for j = 1, size do
                a[i][j] = math.random(1, 10)
                b[i][j] = math.random(1, 10)
            end
        end
        
        local start_time = os.clock()
        local result = ultra_fast_matrix_multiply(a, b)
        local end_time = os.clock()
        
        print(string.format("   Матрица %dx%d: %.6f сек", size, size, end_time - start_time))
    end
end

-- Запуск тестов
local total_start_time = os.clock()
run_performance_tests()
local total_end_time = os.clock()

print(string.format("\n⏱️  Общее время выполнения алгоритмов: %.6f сек", 
      total_end_time - total_start_time))
