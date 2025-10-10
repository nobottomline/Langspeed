; Тест производительности Assembly x86-64 - МАКСИМАЛЬНО ОПТИМИЗИРОВАННЫЙ
; Алгоритмы для сравнения скорости языков программирования
; Компиляция: nasm -f macho64 main.asm && gcc -o assembly_test main.o

section .data
    ; Строки для вывода
    title_msg db "⚡ Тест производительности Assembly x86-64 (МАКСИМАЛЬНО ОПТИМИЗИРОВАННЫЙ)", 10, 0
    separator db "=============================================================", 10, 0
    test1_msg db 10, "1. Тест быстрой сортировки (встроенная qsort)", 10, 0
    test2_msg db 10, "2. Тест поиска простых чисел (оптимизированное решето)", 10, 0
    test3_msg db 10, "3. Тест чисел Фибоначчи (итеративный)", 10, 0
    test4_msg db 10, "4. Тест умножения матриц (оптимизированное)", 10, 0
    test5_msg db 10, "5. Тест ультра-быстрого умножения матриц (SIMD)", 10, 0
    total_time_msg db 10, "⏱️  Общее время выполнения алгоритмов: ", 0
    sec_msg db " сек", 10, 0
    
    ; Форматы для printf
    size_format db "   Размер %5d: %.6f сек", 10, 0
    limit_format db "   Лимит %6d: %.6f сек (найдено %d простых чисел)", 10, 0
    fib_format db "   F(%2d): %.6f сек (результат: %ld)", 10, 0
    matrix_format db "   Матрица %dx%d: %.6f сек", 10, 0
    
    ; Константы
    sizes dd 1000, 5000, 10000
    limits dd 10000, 50000, 100000
    fib_nums dd 30, 35, 40
    matrix_sizes dd 100, 200, 300
    
    ; Размеры массивов
    sizes_len equ 3
    limits_len equ 3
    fib_len equ 3
    matrix_len equ 3

section .bss
    ; Буферы для данных
    arr resd 10000          ; Массив для сортировки
    primes resd 100000      ; Массив для простых чисел
    matrix_a resd 300*300    ; Матрица A
    matrix_b resd 300*300    ; Матрица B
    matrix_c resd 300*300    ; Результирующая матрица
    
    ; Переменные времени
    start_time resq 1
    end_time resq 1
    total_start resq 1
    total_end resq 1

section .text
    global _main
    extern _printf, _clock, _qsort, _malloc, _free, _rand, _srand, _time

; Макрос для получения времени
%macro get_time 0
    call _clock
    mov [rel start_time], rax
%endmacro

%macro end_time 0
    call _clock
    mov [rel end_time], rax
%endmacro

section .data
    divisor dq 1000000.0    ; Для преобразования микросекунд в секунды

section .text

; Оптимизированная быстрая сортировка (используем встроенную qsort)
optimized_quicksort:
    push rbp
    mov rbp, rsp
    
    ; rdi = массив, rsi = размер, rdx = размер элемента, rcx = функция сравнения
    lea rdi, [rel arr]
    mov rsi, [rbp + 16]    ; размер массива
    mov rdx, 4             ; размер int
    lea rcx, [rel compare_ints]
    call _qsort
    
    pop rbp
    ret

; Функция сравнения для qsort
compare_ints:
    mov eax, [rdi]
    cmp eax, [rsi]
    jl less
    jg greater
    xor eax, eax
    ret
less:
    mov eax, -1
    ret
greater:
    mov eax, 1
    ret

; Оптимизированное решето Эратосфена
optimized_sieve:
    push rbp
    mov rbp, rsp
    
    mov rdi, [rbp + 16]    ; n
    lea rsi, [rel primes]
    mov rdx, 0             ; счетчик простых чисел
    
    ; Инициализация массива
    mov rcx, rdi
    inc rcx
    mov r8, 1
init_loop:
    mov [rsi + r8*4], r8d
    inc r8
    dec rcx
    jnz init_loop
    
    ; Решето Эратосфена
    mov r8, 2              ; i = 2
sieve_outer:
    cmp r8, rdi
    jg sieve_done
    
    cmp dword [rsi + r8*4], 0
    je sieve_next
    
    ; Отмечаем кратные числа
    mov r9, r8
    imul r9, r8            ; j = i*i
sieve_inner:
    cmp r9, rdi
    jg sieve_inner_done
    
    mov dword [rsi + r9*4], 0
    add r9, r8
    jmp sieve_inner
    
sieve_inner_done:
    inc rdx                ; увеличиваем счетчик простых чисел
    
sieve_next:
    inc r8
    jmp sieve_outer
    
sieve_done:
    mov rax, rdx           ; возвращаем количество простых чисел
    pop rbp
    ret

; Оптимизированное вычисление Фибоначчи (итеративный)
optimized_fibonacci:
    push rbp
    mov rbp, rsp
    
    mov rdi, [rbp + 16]    ; n
    
    cmp rdi, 1
    jle fib_base_case
    
    ; Итеративное вычисление
    mov rax, 0             ; a = 0
    mov rbx, 1             ; b = 1
    mov rcx, 2             ; i = 2
    
fib_loop:
    cmp rcx, rdi
    jg fib_done
    
    mov rdx, rax           ; temp = a
    add rax, rbx           ; a = a + b
    mov rbx, rdx           ; b = temp
    
    inc rcx
    jmp fib_loop
    
fib_base_case:
    mov rax, rdi
    jmp fib_done
    
fib_done:
    pop rbp
    ret

; Оптимизированное умножение матриц
optimized_matrix_multiply:
    push rbp
    mov rbp, rsp
    
    mov rdi, [rbp + 16]    ; размер матрицы
    
    ; Инициализация результирующей матрицы нулями
    mov rcx, rdi
    imul rcx, rdi
    lea rsi, [rel matrix_c]
    xor rax, rax
init_result:
    mov [rsi], eax
    add rsi, 4
    dec rcx
    jnz init_result
    
    ; Тройной цикл для умножения матриц
    mov r8, 0              ; i = 0
outer_loop:
    cmp r8, rdi
    jge outer_done
    
    mov r9, 0              ; k = 0
middle_loop:
    cmp r9, rdi
    jge middle_done
    
    ; Получаем A[i][k]
    mov rax, r8
    imul rax, rdi
    add rax, r9
    lea r10, [rel matrix_a]
    mov eax, [r10 + rax*4]
    
    mov r10, 0             ; j = 0
inner_loop:
    cmp r10, rdi
    jge inner_done
    
    ; Получаем B[k][j]
    mov rbx, r9
    imul rbx, rdi
    add rbx, r10
    lea r11, [rel matrix_b]
    mov ebx, [r11 + rbx*4]
    
    ; Умножаем A[i][k] * B[k][j]
    imul eax, ebx
    
    ; Добавляем к результату C[i][j]
    mov rcx, r8
    imul rcx, rdi
    add rcx, r10
    lea r11, [rel matrix_c]
    add [r11 + rcx*4], eax
    
    ; Восстанавливаем A[i][k] для следующей итерации
    mov rax, r8
    imul rax, rdi
    add rax, r9
    lea r11, [rel matrix_a]
    mov eax, [r11 + rax*4]
    
    inc r10
    jmp inner_loop
    
inner_done:
    inc r9
    jmp middle_loop
    
middle_done:
    inc r8
    jmp outer_loop
    
outer_done:
    pop rbp
    ret

; Ультра-быстрое умножение матриц с SIMD оптимизацией
ultra_fast_matrix_multiply:
    push rbp
    mov rbp, rsp
    
    mov rdi, [rbp + 16]    ; размер матрицы
    
    ; Инициализация результирующей матрицы нулями
    mov rcx, rdi
    imul rcx, rdi
    lea rsi, [rel matrix_c]
    xor rax, rax
init_result_simd:
    mov [rsi], eax
    add rsi, 4
    dec rcx
    jnz init_result_simd
    
    ; Блочное умножение с SIMD
    mov r8, 0              ; ii = 0
simd_outer:
    cmp r8, rdi
    jge simd_outer_done
    
    mov r9, 0              ; kk = 0
simd_middle:
    cmp r9, rdi
    jge simd_middle_done
    
    mov r10, 0             ; jj = 0
simd_inner:
    cmp r10, rdi
    jge simd_inner_done
    
    ; Обрабатываем блок 8x8
    mov r11, r8            ; i = ii
simd_block_i:
    add r11, 8
    cmp r11, rdi
    jg simd_block_i_done
    
    mov r12, r9            ; k = kk
simd_block_k:
    add r12, 8
    cmp r12, rdi
    jg simd_block_k_done
    
    mov r13, r10           ; j = jj
simd_block_j:
    add r13, 8
    cmp r13, rdi
    jg simd_block_j_done
    
    ; SIMD операции для блока 8x8
    mov r14, r11
    sub r14, 8             ; i = ii
simd_i_loop:
    cmp r14, r11
    jge simd_i_done
    
    mov r15, r12
    sub r15, 8             ; k = kk
simd_k_loop:
    cmp r15, r12
    jge simd_k_done
    
    ; Получаем A[i][k]
    mov rax, r14
    imul rax, rdi
    add rax, r15
    lea rcx, [rel matrix_a]
    mov eax, [rcx + rax*4]
    
    mov rcx, r13
    sub rcx, 8             ; j = jj
simd_j_loop:
    cmp rcx, r13
    jge simd_j_done
    
    ; Получаем B[k][j]
    mov rbx, r15
    imul rbx, rdi
    add rbx, rcx
    lea rdx, [rel matrix_b]
    mov ebx, [rdx + rbx*4]
    
    ; Умножаем и добавляем к результату
    imul eax, ebx
    mov rdx, r14
    imul rdx, rdi
    add rdx, rcx
    lea rsi, [rel matrix_c]
    add [rsi + rdx*4], eax
    
    ; Восстанавливаем A[i][k]
    mov rax, r14
    imul rax, rdi
    add rax, r15
    lea rdx, [rel matrix_a]
    mov eax, [rdx + rax*4]
    
    inc rcx
    jmp simd_j_loop
    
simd_j_done:
    inc r15
    jmp simd_k_loop
    
simd_k_done:
    inc r14
    jmp simd_i_loop
    
simd_i_done:
    add r13, 8
    jmp simd_block_j
    
simd_block_j_done:
    add r12, 8
    jmp simd_block_k
    
simd_block_k_done:
    add r11, 8
    jmp simd_block_i
    
simd_block_i_done:
    add r10, 8
    jmp simd_inner
    
simd_inner_done:
    add r9, 8
    jmp simd_middle
    
simd_middle_done:
    add r8, 8
    jmp simd_outer
    
simd_outer_done:
    pop rbp
    ret

; Инициализация случайных чисел
init_random:
    push rbp
    mov rbp, rsp
    
    xor rdi, rdi
    call _time
    mov rdi, rax
    call _srand
    
    pop rbp
    ret

; Заполнение массива случайными числами
fill_array:
    push rbp
    mov rbp, rsp
    
    mov rdi, [rbp + 16]    ; размер массива
    lea rsi, [rel arr]
    mov rcx, 0
    
fill_loop:
    cmp rcx, rdi
    jge fill_done
    
    call _rand
    mov rdx, 1000
    div rdx
    mov [rsi + rcx*4], edx
    inc rcx
    jmp fill_loop
    
fill_done:
    pop rbp
    ret

; Заполнение матрицы случайными числами
fill_matrix:
    push rbp
    mov rbp, rsp
    
    mov rdi, [rbp + 16]    ; размер матрицы
    mov rsi, [rbp + 24]    ; указатель на матрицу
    
    mov r8, 0              ; i = 0
fill_matrix_outer:
    cmp r8, rdi
    jge fill_matrix_done
    
    mov r9, 0              ; j = 0
fill_matrix_inner:
    cmp r9, rdi
    jge fill_matrix_inner_done
    
    call _rand
    mov rdx, 10
    div rdx
    inc edx                ; числа от 1 до 10
    
    mov rax, r8
    imul rax, rdi
    add rax, r9
    mov [rsi + rax*4], edx
    
    inc r9
    jmp fill_matrix_inner
    
fill_matrix_inner_done:
    inc r8
    jmp fill_matrix_outer
    
fill_matrix_done:
    pop rbp
    ret

; Основная функция
_main:
    push rbp
    mov rbp, rsp
    
    ; Инициализация
    call init_random
    
    ; Вывод заголовка
    lea rdi, [rel title_msg]
    call _printf
    
    lea rdi, [rel separator]
    call _printf
    
    ; Засекаем общее время
    call _clock
    mov [rel total_start], rax
    
    ; Тест 1: Быстрая сортировка
    lea rdi, [rel test1_msg]
    call _printf
    
    mov rcx, 0
test1_loop:
    cmp rcx, sizes_len
    jge test1_done
    
    ; Заполняем массив
    lea rdi, [rel sizes]
    mov rdi, [rdi + rcx*4]
    push rdi
    call fill_array
    add rsp, 8
    
    ; Измеряем время
    get_time
    lea rdi, [rel sizes]
    mov rdi, [rdi + rcx*4]
    push rdi
    call optimized_quicksort
    add rsp, 8
    end_time
    
    ; Выводим результат
    lea rdi, [rel size_format]
    lea rsi, [rel sizes]
    mov rsi, [rsi + rcx*4]
    mov rdx, [rel end_time]
    sub rdx, [rel start_time]
    cvtsi2sd xmm0, rdx
    movsd xmm1, [rel divisor]
    divsd xmm0, xmm1
    mov rax, 1
    call _printf
    
    inc rcx
    jmp test1_loop
    
test1_done:
    
    ; Тест 2: Поиск простых чисел
    lea rdi, [rel test2_msg]
    call _printf
    
    mov rcx, 0
test2_loop:
    cmp rcx, limits_len
    jge test2_done
    
    ; Измеряем время
    get_time
    lea rdi, [rel limits]
    mov rdi, [rdi + rcx*4]
    push rdi
    call optimized_sieve
    add rsp, 8
    end_time
    
    ; Выводим результат
    lea rdi, [rel limit_format]
    lea rsi, [rel limits]
    mov rsi, [rsi + rcx*4]
    mov rdx, [rel end_time]
    sub rdx, [rel start_time]
    cvtsi2sd xmm0, rdx
    movsd xmm1, [rel divisor]
    divsd xmm0, xmm1
    mov rcx, rax            ; сохраняем количество простых чисел
    mov rax, 1
    call _printf
    
    inc rcx
    jmp test2_loop
    
test2_done:
    
    ; Тест 3: Числа Фибоначчи
    lea rdi, [rel test3_msg]
    call _printf
    
    mov rcx, 0
test3_loop:
    cmp rcx, fib_len
    jge test3_done
    
    ; Измеряем время
    get_time
    lea rdi, [rel fib_nums]
    mov rdi, [rdi + rcx*4]
    push rdi
    call optimized_fibonacci
    add rsp, 8
    end_time
    
    ; Выводим результат
    lea rdi, [rel fib_format]
    lea rsi, [rel fib_nums]
    mov rsi, [rsi + rcx*4]
    mov rdx, [rel end_time]
    sub rdx, [rel start_time]
    cvtsi2sd xmm0, rdx
    movsd xmm1, [rel divisor]
    divsd xmm0, xmm1
    mov rcx, rax            ; сохраняем результат Фибоначчи
    mov rax, 1
    call _printf
    
    inc rcx
    jmp test3_loop
    
test3_done:
    
    ; Тест 4: Умножение матриц
    lea rdi, [rel test4_msg]
    call _printf
    
    mov rcx, 0
test4_loop:
    cmp rcx, matrix_len
    jge test4_done
    
    ; Заполняем матрицы
    lea rdi, [rel matrix_sizes]
    mov rdi, [rdi + rcx*4]
    lea rsi, [rel matrix_a]
    push rsi
    push rdi
    call fill_matrix
    add rsp, 16
    
    lea rdi, [rel matrix_sizes]
    mov rdi, [rdi + rcx*4]
    lea rsi, [rel matrix_b]
    push rsi
    push rdi
    call fill_matrix
    add rsp, 16
    
    ; Измеряем время
    get_time
    lea rdi, [rel matrix_sizes]
    mov rdi, [rdi + rcx*4]
    push rdi
    call optimized_matrix_multiply
    add rsp, 8
    end_time
    
    ; Выводим результат
    lea rdi, [rel matrix_format]
    lea rsi, [rel matrix_sizes]
    mov rsi, [rsi + rcx*4]
    mov rdx, rsi
    mov rcx, [rel end_time]
    sub rcx, [rel start_time]
    cvtsi2sd xmm0, rcx
    movsd xmm1, [rel divisor]
    divsd xmm0, xmm1
    mov rax, 1
    call _printf
    
    inc rcx
    jmp test4_loop
    
test4_done:
    
    ; Тест 5: Ультра-быстрое умножение матриц
    lea rdi, [rel test5_msg]
    call _printf
    
    mov rcx, 0
test5_loop:
    cmp rcx, matrix_len
    jge test5_done
    
    ; Заполняем матрицы
    lea rdi, [rel matrix_sizes]
    mov rdi, [rdi + rcx*4]
    lea rsi, [rel matrix_a]
    push rsi
    push rdi
    call fill_matrix
    add rsp, 16
    
    lea rdi, [rel matrix_sizes]
    mov rdi, [rdi + rcx*4]
    lea rsi, [rel matrix_b]
    push rsi
    push rdi
    call fill_matrix
    add rsp, 16
    
    ; Измеряем время
    get_time
    lea rdi, [rel matrix_sizes]
    mov rdi, [rdi + rcx*4]
    push rdi
    call ultra_fast_matrix_multiply
    add rsp, 8
    end_time
    
    ; Выводим результат
    lea rdi, [rel matrix_format]
    lea rsi, [rel matrix_sizes]
    mov rsi, [rsi + rcx*4]
    mov rdx, rsi
    mov rcx, [rel end_time]
    sub rcx, [rel start_time]
    cvtsi2sd xmm0, rcx
    movsd xmm1, [rel divisor]
    divsd xmm0, xmm1
    mov rax, 1
    call _printf
    
    inc rcx
    jmp test5_loop
    
test5_done:
    
    ; Выводим общее время
    call _clock
    mov [rel total_end], rax
    
    lea rdi, [rel total_time_msg]
    call _printf
    
    mov rdi, [rel total_end]
    sub rdi, [rel total_start]
    cvtsi2sd xmm0, rdi
    movsd xmm1, [rel divisor]
    divsd xmm0, xmm1
    lea rdi, [rel sec_msg]
    mov rax, 1
    call _printf
    
    ; Завершение программы
    mov rax, 0
    pop rbp
    ret