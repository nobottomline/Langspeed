; Простой тест производительности Assembly ARM64
; Компиляция: as main.s -o main.o && gcc -o assembly_test main.o

.section __DATA,__data
    title_msg: .asciz "⚡ Тест производительности Assembly ARM64\n"
    separator: .asciz "==========================================\n"
    test1_msg: .asciz "\n1. Тест быстрой сортировки\n"
    test2_msg: .asciz "\n2. Тест поиска простых чисел\n"
    test3_msg: .asciz "\n3. Тест чисел Фибоначчи\n"
    test4_msg: .asciz "\n4. Тест умножения матриц\n"
    total_msg: .asciz "\n⏱️  Общее время: "
    sec_msg: .asciz " сек\n"
    
    size_format: .asciz "   Размер %d: %.6f сек\n"
    limit_format: .asciz "   Лимит %d: %.6f сек (найдено %d простых)\n"
    fib_format: .asciz "   F(%d): %.6f сек (результат: %ld)\n"
    matrix_format: .asciz "   Матрица %dx%d: %.6f сек\n"
    
    sizes: .word 1000, 5000, 10000
    limits: .word 10000, 50000, 100000
    fib_nums: .word 30, 35, 40
    matrix_sizes: .word 100, 200, 300

.section __BSS,__bss
    arr: .space 10000 * 4
    primes: .space 100000 * 4
    matrix_a: .space 300 * 300 * 4
    matrix_b: .space 300 * 300 * 4
    matrix_c: .space 300 * 300 * 4
    
    start_time: .space 8
    end_time: .space 8
    total_start: .space 8
    total_end: .space 8

.section __DATA,__data
    divisor: .double 1000000.0

.section __TEXT,__text
    .globl _main
    .extern _printf, _clock, _qsort, _rand, _srand, _time

; Простая быстрая сортировка
optimized_quicksort:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
    
    adrp x0, arr@PAGE
    add x0, x0, arr@PAGEOFF
    mov x1, x19
    mov x2, #4
    adrp x3, compare_ints@PAGE
    add x3, x3, compare_ints@PAGEOFF
    bl _qsort
    
    ldp x29, x30, [sp], #16
    ret

compare_ints:
    ldr w0, [x0]
    ldr w1, [x1]
    cmp w0, w1
    b.lt less
    b.gt greater
    mov x0, #0
    ret
less:
    mov x0, #-1
    ret
greater:
    mov x0, #1
    ret

; Простое решето Эратосфена
optimized_sieve:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
    
    mov x19, x0
    adrp x20, primes@PAGE
    add x20, x20, primes@PAGEOFF
    mov x21, #0
    
    ; Инициализация
    mov x22, #1
init_loop:
    cmp x22, x19
    b.gt init_done
    str w22, [x20, x22, lsl #2]
    add x22, x22, #1
    b init_loop
    
init_done:
    ; Решето
    mov x22, #2
sieve_outer:
    cmp x22, x19
    b.gt sieve_done
    
    ldr w23, [x20, x22, lsl #2]
    cmp w23, #0
    b.eq sieve_next
    
    mul x24, x22, x22
sieve_inner:
    cmp x24, x19
    b.gt sieve_inner_done
    
    mov w25, #0
    str w25, [x20, x24, lsl #2]
    add x24, x24, x22
    b sieve_inner
    
sieve_inner_done:
    add x21, x21, #1
    
sieve_next:
    add x22, x22, #1
    b sieve_outer
    
sieve_done:
    mov x0, x21
    ldp x29, x30, [sp], #16
    ret

; Простое вычисление Фибоначчи
optimized_fibonacci:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
    
    mov x19, x0
    cmp x19, #1
    b.le fib_base_case
    
    mov x20, #0
    mov x21, #1
    mov x22, #2
    
fib_loop:
    cmp x22, x19
    b.gt fib_done
    
    mov x23, x20
    add x20, x20, x21
    mov x21, x23
    
    add x22, x22, #1
    b fib_loop
    
fib_base_case:
    mov x0, x19
    b fib_done
    
fib_done:
    mov x0, x20
    ldp x29, x30, [sp], #16
    ret

; Простое умножение матриц
optimized_matrix_multiply:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
    
    mov x19, x0
    
    ; Инициализация результата
    mul x20, x19, x19
    adrp x21, matrix_c@PAGE
    add x21, x21, matrix_c@PAGEOFF
    mov x22, #0
init_result:
    cmp x22, x20
    b.ge init_result_done
    str wzr, [x21, x22, lsl #2]
    add x22, x22, #1
    b init_result
    
init_result_done:
    ; Умножение матриц
    mov x22, #0
outer_loop:
    cmp x22, x19
    b.ge outer_done
    
    mov x23, #0
middle_loop:
    cmp x23, x19
    b.ge middle_done
    
    mul x24, x22, x19
    add x24, x24, x23
    adrp x25, matrix_a@PAGE
    add x25, x25, matrix_a@PAGEOFF
    ldr w26, [x25, x24, lsl #2]
    
    mov x27, #0
inner_loop:
    cmp x27, x19
    b.ge inner_done
    
    mul x28, x23, x19
    add x28, x28, x27
    adrp x29, matrix_b@PAGE
    add x29, x29, matrix_b@PAGEOFF
    ldr w30, [x29, x28, lsl #2]
    
    mul w26, w26, w30
    
    mul x28, x22, x19
    add x28, x28, x27
    adrp x29, matrix_c@PAGE
    add x29, x29, matrix_c@PAGEOFF
    ldr w30, [x29, x28, lsl #2]
    add w30, w30, w26
    str w30, [x29, x28, lsl #2]
    
    mul x24, x22, x19
    add x24, x24, x23
    adrp x25, matrix_a@PAGE
    add x25, x25, matrix_a@PAGEOFF
    ldr w26, [x25, x24, lsl #2]
    
    add x27, x27, #1
    b inner_loop
    
inner_done:
    add x23, x23, #1
    b middle_loop
    
middle_done:
    add x22, x22, #1
    b outer_loop
    
outer_done:
    ldp x29, x30, [sp], #16
    ret

; Инициализация случайных чисел
init_random:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
    
    mov x0, #0
    bl _time
    mov x0, x0
    bl _srand
    
    ldp x29, x30, [sp], #16
    ret

; Заполнение массива
fill_array:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
    
    mov x19, x0
    adrp x20, arr@PAGE
    add x20, x20, arr@PAGEOFF
    mov x21, #0
    
fill_loop:
    cmp x21, x19
    b.ge fill_done
    
    bl _rand
    mov x22, #1000
    udiv x23, x0, x22
    msub x24, x23, x22, x0
    str w24, [x20, x21, lsl #2]
    add x21, x21, #1
    b fill_loop
    
fill_done:
    ldp x29, x30, [sp], #16
    ret

; Заполнение матрицы
fill_matrix:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
    
    mov x19, x0
    mov x20, x1
    
    mov x21, #0
fill_matrix_outer:
    cmp x21, x19
    b.ge fill_matrix_done
    
    mov x22, #0
fill_matrix_inner:
    cmp x22, x19
    b.ge fill_matrix_inner_done
    
    bl _rand
    mov x23, #10
    udiv x24, x0, x23
    msub x25, x24, x23, x0
    add x25, x25, #1
    
    mul x26, x21, x19
    add x26, x26, x22
    str w25, [x20, x26, lsl #2]
    
    add x22, x22, #1
    b fill_matrix_inner
    
fill_matrix_inner_done:
    add x21, x21, #1
    b fill_matrix_outer
    
fill_matrix_done:
    ldp x29, x30, [sp], #16
    ret

; Основная функция
_main:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
    
    bl init_random
    
    adrp x0, title_msg@PAGE
    add x0, x0, title_msg@PAGEOFF
    bl _printf
    
    adrp x0, separator@PAGE
    add x0, x0, separator@PAGEOFF
    bl _printf
    
    bl _clock
    adrp x1, total_start@PAGE
    add x1, x1, total_start@PAGEOFF
    str x0, [x1]
    
    ; Тест 1: Быстрая сортировка
    adrp x0, test1_msg@PAGE
    add x0, x0, test1_msg@PAGEOFF
    bl _printf
    
    mov x19, #0
test1_loop:
    cmp x19, #3
    b.ge test1_done
    
    adrp x0, sizes@PAGE
    add x0, x0, sizes@PAGEOFF
    ldr w0, [x0, x19, lsl #2]
    bl fill_array
    
    bl _clock
    adrp x1, start_time@PAGE
    add x1, x1, start_time@PAGEOFF
    str x0, [x1]
    
    adrp x0, sizes@PAGE
    add x0, x0, sizes@PAGEOFF
    ldr w0, [x0, x19, lsl #2]
    bl optimized_quicksort
    
    bl _clock
    adrp x1, end_time@PAGE
    add x1, x1, end_time@PAGEOFF
    str x0, [x1]
    
    adrp x0, size_format@PAGE
    add x0, x0, size_format@PAGEOFF
    adrp x1, sizes@PAGE
    add x1, x1, sizes@PAGEOFF
    ldr w1, [x1, x19, lsl #2]
    adrp x2, end_time@PAGE
    add x2, x2, end_time@PAGEOFF
    ldr x2, [x2]
    adrp x3, start_time@PAGE
    add x3, x3, start_time@PAGEOFF
    ldr x3, [x3]
    sub x2, x2, x3
    scvtf d0, x2
    adrp x4, divisor@PAGE
    add x4, x4, divisor@PAGEOFF
    ldr d1, [x4]
    fdiv d0, d0, d1
    bl _printf
    
    add x19, x19, #1
    b test1_loop
    
test1_done:
    
    ; Тест 2: Поиск простых чисел
    adrp x0, test2_msg@PAGE
    add x0, x0, test2_msg@PAGEOFF
    bl _printf
    
    mov x19, #0
test2_loop:
    cmp x19, #3
    b.ge test2_done
    
    bl _clock
    adrp x1, start_time@PAGE
    add x1, x1, start_time@PAGEOFF
    str x0, [x1]
    
    adrp x0, limits@PAGE
    add x0, x0, limits@PAGEOFF
    ldr w0, [x0, x19, lsl #2]
    bl optimized_sieve
    
    bl _clock
    adrp x1, end_time@PAGE
    add x1, x1, end_time@PAGEOFF
    str x0, [x1]
    
    adrp x0, limit_format@PAGE
    add x0, x0, limit_format@PAGEOFF
    adrp x1, limits@PAGE
    add x1, x1, limits@PAGEOFF
    ldr w1, [x1, x19, lsl #2]
    adrp x2, end_time@PAGE
    add x2, x2, end_time@PAGEOFF
    ldr x2, [x2]
    adrp x3, start_time@PAGE
    add x3, x3, start_time@PAGEOFF
    ldr x3, [x3]
    sub x2, x2, x3
    scvtf d0, x2
    adrp x4, divisor@PAGE
    add x4, x4, divisor@PAGEOFF
    ldr d1, [x4]
    fdiv d0, d0, d1
    mov x2, x0
    bl _printf
    
    add x19, x19, #1
    b test2_loop
    
test2_done:
    
    ; Тест 3: Числа Фибоначчи
    adrp x0, test3_msg@PAGE
    add x0, x0, test3_msg@PAGEOFF
    bl _printf
    
    mov x19, #0
test3_loop:
    cmp x19, #3
    b.ge test3_done
    
    bl _clock
    adrp x1, start_time@PAGE
    add x1, x1, start_time@PAGEOFF
    str x0, [x1]
    
    adrp x0, fib_nums@PAGE
    add x0, x0, fib_nums@PAGEOFF
    ldr w0, [x0, x19, lsl #2]
    bl optimized_fibonacci
    
    bl _clock
    adrp x1, end_time@PAGE
    add x1, x1, end_time@PAGEOFF
    str x0, [x1]
    
    adrp x0, fib_format@PAGE
    add x0, x0, fib_format@PAGEOFF
    adrp x1, fib_nums@PAGE
    add x1, x1, fib_nums@PAGEOFF
    ldr w1, [x1, x19, lsl #2]
    adrp x2, end_time@PAGE
    add x2, x2, end_time@PAGEOFF
    ldr x2, [x2]
    adrp x3, start_time@PAGE
    add x3, x3, start_time@PAGEOFF
    ldr x3, [x3]
    sub x2, x2, x3
    scvtf d0, x2
    adrp x4, divisor@PAGE
    add x4, x4, divisor@PAGEOFF
    ldr d1, [x4]
    fdiv d0, d0, d1
    mov x2, x0
    bl _printf
    
    add x19, x19, #1
    b test3_loop
    
test3_done:
    
    ; Тест 4: Умножение матриц
    adrp x0, test4_msg@PAGE
    add x0, x0, test4_msg@PAGEOFF
    bl _printf
    
    mov x19, #0
test4_loop:
    cmp x19, #3
    b.ge test4_done
    
    adrp x0, matrix_sizes@PAGE
    add x0, x0, matrix_sizes@PAGEOFF
    ldr w0, [x0, x19, lsl #2]
    adrp x1, matrix_a@PAGE
    add x1, x1, matrix_a@PAGEOFF
    bl fill_matrix
    
    adrp x0, matrix_sizes@PAGE
    add x0, x0, matrix_sizes@PAGEOFF
    ldr w0, [x0, x19, lsl #2]
    adrp x1, matrix_b@PAGE
    add x1, x1, matrix_b@PAGEOFF
    bl fill_matrix
    
    bl _clock
    adrp x1, start_time@PAGE
    add x1, x1, start_time@PAGEOFF
    str x0, [x1]
    
    adrp x0, matrix_sizes@PAGE
    add x0, x0, matrix_sizes@PAGEOFF
    ldr w0, [x0, x19, lsl #2]
    bl optimized_matrix_multiply
    
    bl _clock
    adrp x1, end_time@PAGE
    add x1, x1, end_time@PAGEOFF
    str x0, [x1]
    
    adrp x0, matrix_format@PAGE
    add x0, x0, matrix_format@PAGEOFF
    adrp x1, matrix_sizes@PAGE
    add x1, x1, matrix_sizes@PAGEOFF
    ldr w1, [x1, x19, lsl #2]
    mov x2, x1
    adrp x3, end_time@PAGE
    add x3, x3, end_time@PAGEOFF
    ldr x3, [x3]
    adrp x4, start_time@PAGE
    add x4, x4, start_time@PAGEOFF
    ldr x4, [x4]
    sub x3, x3, x4
    scvtf d0, x3
    adrp x5, divisor@PAGE
    add x5, x5, divisor@PAGEOFF
    ldr d1, [x5]
    fdiv d0, d0, d1
    bl _printf
    
    add x19, x19, #1
    b test4_loop
    
test4_done:
    
    bl _clock
    adrp x1, total_end@PAGE
    add x1, x1, total_end@PAGEOFF
    str x0, [x1]
    
    adrp x0, total_msg@PAGE
    add x0, x0, total_msg@PAGEOFF
    bl _printf
    
    adrp x0, total_end@PAGE
    add x0, x0, total_end@PAGEOFF
    ldr x0, [x0]
    adrp x1, total_start@PAGE
    add x1, x1, total_start@PAGEOFF
    ldr x1, [x1]
    sub x0, x0, x1
    scvtf d0, x0
    adrp x1, divisor@PAGE
    add x1, x1, divisor@PAGEOFF
    ldr d1, [x1]
    fdiv d0, d0, d1
    adrp x0, sec_msg@PAGE
    add x0, x0, sec_msg@PAGEOFF
    bl _printf
    
    mov x0, #0
    ldp x29, x30, [sp], #16
    ret