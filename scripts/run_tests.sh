#!/bin/bash

# Скрипт для автоматического запуска всех тестов производительности
# Тест скорости языков программирования - РЕОРГАНИЗОВАННАЯ ВЕРСИЯ

set -e

# Цвета для вывода
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Получаем путь к корневой директории проекта
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LANGUAGES_DIR="$PROJECT_ROOT/languages"
RESULTS_DIR="$PROJECT_ROOT/results"
SCRIPTS_DIR="$PROJECT_ROOT/scripts"

# Массивы для хранения результатов
RESULTS_FILE="/tmp/speed_test_results.txt"
DETAILED_FILE="/tmp/speed_test_detailed.txt"
ALGORITHM_TIMES_FILE="/tmp/algorithm_times.txt"

echo -e "${BLUE}🚀 Запуск тестов производительности языков программирования${NC}"
echo -e "${BLUE}==========================================================${NC}"
echo ""

# Засекаем общее время выполнения всех тестов
TOTAL_START_TIME=$(date +%s.%N)

# Инициализация временных файлов
> "$RESULTS_FILE"
> "$DETAILED_FILE"
> "$ALGORITHM_TIMES_FILE"

# Функция для измерения времени выполнения
run_test() {
    local name="$1"
    local command="$2"
    local language_dir="$3"
    
    echo -e "${YELLOW}▶️  Запуск: $name${NC}"
    echo "Команда: $command"
    echo "Директория: $language_dir"
    echo "----------------------------------------"
    
    cd "$language_dir"
    start_time=$(date +%s.%N)
    output=$(eval "$command" 2>&1)
    end_time=$(date +%s.%N)
    cd "$PROJECT_ROOT"
    
    execution_time=$(echo "$end_time - $start_time" | bc)
    
    # Извлекаем время выполнения алгоритмов из вывода программы
    algorithm_time=$(echo "$output" | grep -E "⏱️.*Общее время выполнения|Общее время выполнения|Total time|Total execution time" | tail -1 | grep -oE "[0-9]+[,\.][0-9]+" | head -1)
    if [ -z "$algorithm_time" ]; then
        # Если не найдено, попробуем найти любое время в конце вывода
        algorithm_time=$(echo "$output" | tail -5 | grep -oE "[0-9]+[,\.][0-9]+" | tail -1)
    fi
    if [ -z "$algorithm_time" ]; then
        algorithm_time="N/A"
    fi
    
    # Сохраняем результаты в файлы
    echo "$name:$execution_time" >> "$RESULTS_FILE"
    echo "$name:$algorithm_time" >> "$ALGORITHM_TIMES_FILE"
    echo "=== $name ===" >> "$DETAILED_FILE"
    echo "$output" >> "$DETAILED_FILE"
    echo "" >> "$DETAILED_FILE"
    
    echo ""
    echo -e "${GREEN}⏱️  Общее время выполнения: ${execution_time} сек${NC}"
    if [ "$algorithm_time" != "N/A" ]; then
        echo -e "${GREEN}⚡ Время выполнения алгоритмов: ${algorithm_time} сек${NC}"
    fi
    echo "=========================================================="
    echo ""
}

# Проверка наличия необходимых компиляторов и интерпретаторов
check_dependencies() {
    echo -e "${BLUE}🔍 Проверка зависимостей...${NC}"
    
    local missing_deps=()
    
    # Python
    if command -v python3 &> /dev/null; then
        echo -e "${GREEN}✅ Python3 найден${NC}"
    else
        echo -e "${RED}❌ Python3 не найден${NC}"
        missing_deps+=("python3")
    fi
    
    # Go
    if command -v go &> /dev/null; then
        echo -e "${GREEN}✅ Go найден${NC}"
    else
        echo -e "${RED}❌ Go не найден${NC}"
        missing_deps+=("go")
    fi
    
    # Rust
    if command -v cargo &> /dev/null; then
        echo -e "${GREEN}✅ Rust найден${NC}"
    else
        echo -e "${RED}❌ Rust не найден${NC}"
        missing_deps+=("rust")
    fi
    
    # C
    if command -v gcc &> /dev/null; then
        echo -e "${GREEN}✅ GCC найден${NC}"
    else
        echo -e "${RED}❌ GCC не найден${NC}"
        missing_deps+=("gcc")
    fi
    
    # C++
    if command -v g++ &> /dev/null; then
        echo -e "${GREEN}✅ G++ найден${NC}"
    else
        echo -e "${RED}❌ G++ не найден${NC}"
        missing_deps+=("g++")
    fi
    
    # Node.js
    if command -v node &> /dev/null; then
        echo -e "${GREEN}✅ Node.js найден${NC}"
    else
        echo -e "${RED}❌ Node.js не найден${NC}"
        missing_deps+=("node")
    fi
    
    # Java
    if command -v javac &> /dev/null && command -v java &> /dev/null; then
        echo -e "${GREEN}✅ Java найден${NC}"
    else
        echo -e "${RED}❌ Java не найден${NC}"
        missing_deps+=("java")
    fi
    
    # C#
    if command -v dotnet &> /dev/null; then
        echo -e "${GREEN}✅ .NET найден${NC}"
    else
        echo -e "${RED}❌ .NET не найден${NC}"
        missing_deps+=("dotnet")
    fi
    
    # Swift
    if command -v swiftc &> /dev/null && command -v swift &> /dev/null; then
        echo -e "${GREEN}✅ Swift найден${NC}"
    else
        echo -e "${RED}❌ Swift не найден${NC}"
        missing_deps+=("swift")
    fi
    
    # Kotlin
    if command -v kotlinc &> /dev/null && command -v kotlin &> /dev/null; then
        echo -e "${GREEN}✅ Kotlin найден${NC}"
    else
        echo -e "${RED}❌ Kotlin не найден${NC}"
        missing_deps+=("kotlin")
    fi
    
    # TypeScript
    if command -v tsc &> /dev/null; then
        echo -e "${GREEN}✅ TypeScript найден${NC}"
    else
        echo -e "${RED}❌ TypeScript не найден${NC}"
        missing_deps+=("typescript")
    fi
    
    # Zig
    if command -v zig &> /dev/null; then
        echo -e "${GREEN}✅ Zig найден${NC}"
    else
        echo -e "${RED}❌ Zig не найден${NC}"
        missing_deps+=("zig")
    fi
    
    # Ruby
    if command -v ruby &> /dev/null; then
        echo -e "${GREEN}✅ Ruby найден${NC}"
    else
        echo -e "${RED}❌ Ruby не найден${NC}"
        missing_deps+=("ruby")
    fi
    
    # PHP
    if command -v php &> /dev/null; then
        echo -e "${GREEN}✅ PHP найден${NC}"
    else
        echo -e "${RED}❌ PHP не найден${NC}"
        missing_deps+=("php")
    fi
    
    # Scala
    if command -v scalac &> /dev/null && command -v scala &> /dev/null; then
        echo -e "${GREEN}✅ Scala найден${NC}"
    else
        echo -e "${RED}❌ Scala не найден${NC}"
        missing_deps+=("scala")
    fi
    
    # Haskell
    if command -v ghc &> /dev/null; then
        echo -e "${GREEN}✅ Haskell найден${NC}"
    else
        echo -e "${RED}❌ Haskell не найден${NC}"
        missing_deps+=("haskell")
    fi
    
    # Dart
    if command -v dart &> /dev/null; then
        echo -e "${GREEN}✅ Dart найден${NC}"
    else
        echo -e "${RED}❌ Dart не найден${NC}"
        missing_deps+=("dart")
    fi
    
    # Lua
    if command -v lua &> /dev/null; then
        echo -e "${GREEN}✅ Lua найден${NC}"
    else
        echo -e "${RED}❌ Lua не найден${NC}"
        missing_deps+=("lua")
    fi
    
    # Assembly
    if command -v nasm &> /dev/null && command -v gcc &> /dev/null; then
        echo -e "${GREEN}✅ Assembly (nasm + gcc) найден${NC}"
    else
        echo -e "${RED}❌ Assembly (nasm + gcc) не найден${NC}"
        missing_deps+=("assembly")
    fi
    
    if [ ${#missing_deps[@]} -eq 0 ]; then
        echo -e "${GREEN}✅ Все зависимости найдены!${NC}"
        echo ""
        return 0
    else
        echo -e "${RED}❌ Отсутствуют зависимости: ${missing_deps[*]}${NC}"
        echo -e "${YELLOW}💡 Установите недостающие зависимости и попробуйте снова${NC}"
        return 1
    fi
}

# Компиляция всех программ
compile_programs() {
    echo -e "${BLUE}🔨 Компиляция программ...${NC}"
    
    # Python - не требует компиляции
    echo -e "${GREEN}✅ Python готов${NC}"
    
    # Go
    echo "Компилируем Go..."
    cd "$LANGUAGES_DIR/go"
    go mod init speedtest 2>/dev/null || true
    go build -o go_test main.go
    cd "$PROJECT_ROOT"
    
    # Rust
    echo "Компилируем Rust..."
    cd "$LANGUAGES_DIR/rust"
    mkdir -p src
    cp main.rs src/main.rs 2>/dev/null || true
    cargo build --release
    cd "$PROJECT_ROOT"
    
    # C
    echo "Компилируем C..."
    cd "$LANGUAGES_DIR/c"
    gcc -O3 -o c_test main.c -lm
    cd "$PROJECT_ROOT"
    
    # C++
    echo "Компилируем C++..."
    cd "$LANGUAGES_DIR/cpp"
    g++ -O3 -o cpp_test main.cpp
    cd "$PROJECT_ROOT"
    
    # Java
    echo "Компилируем Java..."
    cd "$LANGUAGES_DIR/java"
    javac Main.java
    cd "$PROJECT_ROOT"
    
    # JavaScript - не требует компиляции
    echo -e "${GREEN}✅ JavaScript готов${NC}"
    
    # C#
    echo "Компилируем C#..."
    cd "$LANGUAGES_DIR/csharp"
    dotnet new console -n SpeedTest --force 2>/dev/null || true
    cp Program.cs SpeedTest/Program.cs
    cd SpeedTest && dotnet build -c Release && cd ..
    cd "$PROJECT_ROOT"
    
    # Swift
    echo "Компилируем Swift..."
    cd "$LANGUAGES_DIR/swift"
    swiftc -O main.swift -o swift_test
    cd "$PROJECT_ROOT"
    
    # Kotlin
    echo "Компилируем Kotlin..."
    cd "$LANGUAGES_DIR/kotlin"
    kotlinc main.kt -include-runtime -d kotlin_test.jar
    cd "$PROJECT_ROOT"
    
    # TypeScript
    echo "Компилируем TypeScript..."
    cd "$LANGUAGES_DIR/typescript"
    npm install --silent 2>/dev/null || true
    tsc main.ts --target ES2020 --module commonjs
    cd "$PROJECT_ROOT"
    
    # Zig
    echo "Компилируем Zig..."
    cd "$LANGUAGES_DIR/zig"
    zig build-exe main.zig -O ReleaseFast --name zig_test
    cd "$PROJECT_ROOT"
    
    # Ruby - не требует компиляции
    echo -e "${GREEN}✅ Ruby готов${NC}"
    
    # PHP - не требует компиляции
    echo -e "${GREEN}✅ PHP готов${NC}"
    
    # Scala
    echo "Компилируем Scala..."
    cd "$LANGUAGES_DIR/scala"
    scalac Main.scala
    cd "$PROJECT_ROOT"
    
    # Haskell
    echo "Компилируем Haskell..."
    cd "$LANGUAGES_DIR/haskell"
    ghc -O2 -o haskell_test Main.hs
    cd "$PROJECT_ROOT"
    
    # Dart
    echo "Компилируем Dart..."
    cd "$LANGUAGES_DIR/dart"
    dart compile exe main.dart -o dart_test
    cd "$PROJECT_ROOT"
    
    # Lua - не требует компиляции
    echo -e "${GREEN}✅ Lua готов${NC}"
    
    # Assembly
    echo "Компилируем Assembly..."
    cd "$LANGUAGES_DIR/assembly"
    as main.s -o main.o
    gcc -o assembly_test main.o
    cd "$PROJECT_ROOT"
    
    echo -e "${GREEN}✅ Компиляция завершена!${NC}"
    echo ""
}

# Запуск всех тестов
run_all_tests() {
    echo -e "${BLUE}🏃 Запуск всех тестов...${NC}"
    echo ""
    
    # Создаем директорию для результатов
    mkdir -p "$RESULTS_DIR"
    
    # Python
    run_test "Python" "python3 main.py" "$LANGUAGES_DIR/python"
    
    # Go
    run_test "Go" "./go_test" "$LANGUAGES_DIR/go"
    
    # Rust
    run_test "Rust" "cargo run --release" "$LANGUAGES_DIR/rust"
    
    # C
    run_test "C" "./c_test" "$LANGUAGES_DIR/c"
    
    # C++
    run_test "C++" "./cpp_test" "$LANGUAGES_DIR/cpp"
    
    # JavaScript
    run_test "JavaScript (Node.js)" "node main.js" "$LANGUAGES_DIR/javascript"
    
    # Java
    run_test "Java" "java Main" "$LANGUAGES_DIR/java"
    
    # C#
    run_test "C#" "cd SpeedTest && dotnet run -c Release" "$LANGUAGES_DIR/csharp"
    
    # Swift
    run_test "Swift" "./swift_test" "$LANGUAGES_DIR/swift"
    
    # Kotlin
    run_test "Kotlin" "kotlin kotlin_test.jar" "$LANGUAGES_DIR/kotlin"
    
    # TypeScript
    run_test "TypeScript" "node main.js" "$LANGUAGES_DIR/typescript"
    
    # Zig
    run_test "Zig" "./zig_test" "$LANGUAGES_DIR/zig"
    
    # Ruby
    run_test "Ruby" "ruby main.rb" "$LANGUAGES_DIR/ruby"
    
    # PHP
    run_test "PHP" "php main.php" "$LANGUAGES_DIR/php"
    
    # Scala
    run_test "Scala" "scala Main.scala" "$LANGUAGES_DIR/scala"
    
    # Haskell
    run_test "Haskell" "./haskell_test" "$LANGUAGES_DIR/haskell"
    
    # Dart
    run_test "Dart" "./dart_test" "$LANGUAGES_DIR/dart"
    
    # Lua
    run_test "Lua" "lua main.lua" "$LANGUAGES_DIR/lua"
    
    # Assembly
    run_test "Assembly (x86-64)" "./assembly_test" "$LANGUAGES_DIR/assembly"
}

# Функция для создания файла результатов
create_results_file() {
    local timestamp=$(date "+%Y-%m-%d_%H-%M-%S")
    local results_file="$RESULTS_DIR/speed_test_results_$timestamp.txt"
    
    echo -e "${YELLOW}📝 Создание файла результатов...${NC}"
    
    cat > "$results_file" << EOF
🏆 РЕЗУЛЬТАТЫ ТЕСТОВ ПРОИЗВОДИТЕЛЬНОСТИ ЯЗЫКОВ ПРОГРАММИРОВАНИЯ
================================================================
Дата и время: $(date)
Тестовая система: macOS $(uname -r)
Процессор: $(sysctl -n machdep.cpu.brand_string 2>/dev/null || echo "Неизвестно")

📊 РЕЙТИНГ 1: ОБЩЕЕ ВРЕМЯ ВЫПОЛНЕНИЯ ПРОГРАММ (с учетом компиляции) (от быстрого к медленному):
================================================================

EOF

    # Сортируем результаты по общему времени выполнения
    if [ -f "$RESULTS_FILE" ]; then
        sort -t: -k2 -n "$RESULTS_FILE" >> "$results_file"
    fi

    echo "" >> "$results_file"
    echo "📊 РЕЙТИНГ 2: ВРЕМЯ ВЫПОЛНЕНИЯ АЛГОРИТМОВ (от быстрого к медленному):" >> "$results_file"
    echo "=================================================================" >> "$results_file"
    echo "" >> "$results_file"

    # Сортируем результаты по времени выполнения алгоритмов
    if [ -f "$ALGORITHM_TIMES_FILE" ]; then
        # Заменяем запятые на точки для правильной сортировки
        sed 's/,/./g' "$ALGORITHM_TIMES_FILE" | sort -t: -k2 -n >> "$results_file"
    fi

    # Добавляем детальную информацию
    echo "" >> "$results_file"
    echo "📋 ДЕТАЛЬНЫЕ РЕЗУЛЬТАТЫ:" >> "$results_file"
    echo "=================================================================" >> "$results_file"
    echo "" >> "$results_file"

    if [ -f "$DETAILED_FILE" ]; then
        cat "$DETAILED_FILE" >> "$results_file"
    fi

    echo -e "${GREEN}✅ Файл результатов создан: $results_file${NC}"
    
    # Также создаем краткий файл с рейтингом
    local ranking_file="$RESULTS_DIR/ranking_$timestamp.txt"
    cat > "$ranking_file" << EOF
🏆 РЕЙТИНГ ЯЗЫКОВ ПРОГРАММИРОВАНИЯ ПО СКОРОСТИ
=============================================
Дата: $(date)

🥇 РЕЙТИНГ 1: ОБЩЕЕ ВРЕМЯ ВЫПОЛНЕНИЯ ПРОГРАММ (от быстрого к медленному):
EOF

    if [ -f "$RESULTS_FILE" ]; then
        rank=1
        sort -t: -k2 -n "$RESULTS_FILE" | while IFS=: read -r lang time; do
            case $rank in
                1) medal="🥇" ;;
                2) medal="🥈" ;;
                3) medal="🥉" ;;
                *) medal="$rank." ;;
            esac
            echo "$medal $lang: $time сек" >> "$ranking_file"
            ((rank++))
        done
    fi

    echo "" >> "$ranking_file"
    echo "🥇 РЕЙТИНГ 2: ВРЕМЯ ВЫПОЛНЕНИЯ АЛГОРИТМОВ (от быстрого к медленному):" >> "$ranking_file"

    if [ -f "$ALGORITHM_TIMES_FILE" ]; then
        rank=1
        # Заменяем запятые на точки для правильной сортировки
        sed 's/,/./g' "$ALGORITHM_TIMES_FILE" | sort -t: -k2 -n | while IFS=: read -r lang time; do
            case $rank in
                1) medal="🥇" ;;
                2) medal="🥈" ;;
                3) medal="🥉" ;;
                *) medal="$rank." ;;
            esac
            echo "$medal $lang: $time сек" >> "$ranking_file"
            ((rank++))
        done
    fi

    echo -e "${GREEN}✅ Файл рейтинга создан: $ranking_file${NC}"
}

# Очистка временных файлов
cleanup() {
    echo -e "${BLUE}🧹 Очистка временных файлов...${NC}"
    
    # Удаляем скомпилированные файлы
    find "$LANGUAGES_DIR" -name "*.exe" -delete 2>/dev/null || true
    find "$LANGUAGES_DIR" -name "*_test" -delete 2>/dev/null || true
    find "$LANGUAGES_DIR" -name "*.class" -delete 2>/dev/null || true
    find "$LANGUAGES_DIR" -name "*.jar" -delete 2>/dev/null || true
    find "$LANGUAGES_DIR" -name "*.js" -delete 2>/dev/null || true
    find "$LANGUAGES_DIR" -name "SpeedTest" -type d -exec rm -rf {} + 2>/dev/null || true
    find "$LANGUAGES_DIR" -name "target" -type d -exec rm -rf {} + 2>/dev/null || true
    find "$LANGUAGES_DIR" -name "zig_test" -delete 2>/dev/null || true
    find "$LANGUAGES_DIR" -name "haskell_test" -delete 2>/dev/null || true
    find "$LANGUAGES_DIR" -name "dart_test" -delete 2>/dev/null || true
    find "$LANGUAGES_DIR" -name "Main.class" -delete 2>/dev/null || true
    find "$LANGUAGES_DIR" -name "Main.hi" -delete 2>/dev/null || true
    find "$LANGUAGES_DIR" -name "Main.o" -delete 2>/dev/null || true
    find "$LANGUAGES_DIR" -name "assembly_test" -delete 2>/dev/null || true
    find "$LANGUAGES_DIR" -name "main.o" -delete 2>/dev/null || true
    
    # Удаляем временные файлы результатов
    rm -f "$RESULTS_FILE" "$DETAILED_FILE" "$ALGORITHM_TIMES_FILE"
    
    echo -e "${GREEN}✅ Очистка завершена!${NC}"
}

# Показать структуру проекта
show_structure() {
    echo -e "${BLUE}📁 Структура проекта:${NC}"
    echo ""
    tree "$PROJECT_ROOT" -I 'target|node_modules|*.class|*.exe' 2>/dev/null || find "$PROJECT_ROOT" -type f -name "*.py" -o -name "*.go" -o -name "*.rs" -o -name "*.c" -o -name "*.cpp" -o -name "*.js" -o -name "*.java" -o -name "*.cs" -o -name "*.md" -o -name "*.sh" | sort
    echo ""
}

# Основная функция
main() {
    # Показываем структуру проекта
    show_structure
    
    # Проверяем зависимости
    if ! check_dependencies; then
        exit 1
    fi
    
    # Компилируем программы
    compile_programs
    
    # Запускаем тесты
    run_all_tests
    
echo -e "${GREEN}🎉 Все тесты завершены!${NC}"
echo ""
echo -e "${BLUE}📊 Результаты показывают время выполнения каждого алгоритма в разных языках.${NC}"
echo -e "${BLUE}💡 Обратите внимание на различия в производительности между языками.${NC}"
echo ""

create_results_file
echo ""
echo -e "${YELLOW}📁 Результаты сохранены в директории: $RESULTS_DIR${NC}"

# Выводим общее время выполнения всех тестов
TOTAL_END_TIME=$(date +%s.%N)
TOTAL_EXECUTION_TIME=$(echo "$TOTAL_END_TIME - $TOTAL_START_TIME" | bc)
echo ""
echo -e "${GREEN}⏱️  ОБЩЕЕ ВРЕМЯ ВЫПОЛНЕНИЯ ВСЕХ ТЕСТОВ: ${TOTAL_EXECUTION_TIME} сек${NC}"
echo -e "${BLUE}==========================================================${NC}"
    
    # Очищаем временные файлы
    cleanup
}

# Запуск основной функции
main "$@"