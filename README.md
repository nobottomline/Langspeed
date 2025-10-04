# 🚀 Programming Languages Speed Test

A comprehensive performance comparison of 11 popular programming languages using optimized algorithms.

## 📊 Languages Tested

- **🐍 Python** - Interpreted, high-level
- **🐹 Go** - Compiled, concurrent
- **🦀 Rust** - Compiled, memory-safe
- **⚡ C** - Compiled, low-level
- **⚡ C++** - Compiled, object-oriented
- **🟨 JavaScript (Node.js)** - Interpreted, V8 engine
- **☕ Java** - Compiled to bytecode, JVM
- **🔷 C#** - Compiled to IL, .NET runtime
- **🦉 Swift** - Compiled, Apple's modern language
- **🟣 Kotlin** - Compiled to JVM bytecode, modern Java alternative
- **🔷 TypeScript** - Compiled to JavaScript, typed superset

## 🧪 Test Algorithms

Each language implements the same 4 optimized algorithms:

1. **Quick Sort** - Sorting arrays of 1000, 5000, 10000 elements
2. **Sieve of Eratosthenes** - Finding primes up to 10K, 50K, 100K
3. **Fibonacci Sequence** - Computing F(30), F(35), F(40)
4. **Matrix Multiplication** - Multiplying 100x100, 200x200, 300x300 matrices

## 🏆 Performance Results

### ⚡ Algorithm Execution Time (Fastest to Slowest)

1. **🥇 C** - ~0.011 сек
2. **🥈 C++** - ~0.018 сек  
3. **🥉 Rust** - ~0.024 сек
4. **4️⃣ Go** - ~0.054 сек
5. **5️⃣ Java** - ~0.067 сек
6. **6️⃣ C#** - ~0.103 сек
7. **7️⃣ JavaScript** - ~0.154 сек
8. **8️⃣ Python** - ~3.080 сек

### 🚀 Overall Program Execution Time

1. **🥇 Java** - ~0.093 сек
2. **🥈 C** - ~0.094 сек
3. **🥉 C++** - ~0.101 сек
4. **4️⃣ Rust** - ~0.163 сек
5. **5️⃣ JavaScript** - ~0.176 сек
6. **6️⃣ Go** - ~0.189 сек
7. **7️⃣ C#** - ~0.747 сек
8. **8️⃣ Python** - ~3.097 сек

## 🛠️ Requirements

### System Requirements
- **macOS** (tested on macOS 24.6.0)
- **Apple M4 Max** processor (or compatible)

### Language Dependencies
- **Python 3.x** - `python3`
- **Go 1.x** - `go`
- **Rust 1.x** - `rustc`, `cargo`
- **GCC** - `gcc`
- **G++** - `g++`
- **Node.js** - `node`
- **Java JDK** - `javac`, `java`
- **.NET SDK** - `dotnet`
- **Swift** - `swiftc`, `swift`
- **Kotlin** - `kotlinc`, `kotlin`
- **TypeScript** - `tsc`

## 🚀 Quick Start

1. **Clone the repository**
   ```bash
   git clone https://github.com/nobottomline/programming-languages-speed-test.git
   cd programming-languages-speed-test
   ```

2. **Make the script executable**
   ```bash
   chmod +x scripts/run_tests.sh
   ```

3. **Run all tests**
   ```bash
   bash scripts/run_tests.sh
   ```

4. **View results**
   ```bash
   ls results/
   cat results/ranking_*.txt
   ```

## 📁 Project Structure

```
programming-languages-speed-test/
├── languages/                 # Language-specific implementations
│   ├── python/
│   │   ├── main.py
│   │   └── config.env
│   ├── go/
│   │   ├── main.go
│   │   └── go.mod
│   ├── rust/
│   │   ├── src/main.rs
│   │   └── Cargo.toml
│   ├── c/
│   │   └── main.c
│   ├── cpp/
│   │   └── main.cpp
│   ├── javascript/
│   │   └── main.js
│   ├── java/
│   │   └── Main.java
│   ├── csharp/
│   │   └── Program.cs
│   ├── swift/
│   │   ├── main.swift
│   │   └── config.env
│   ├── kotlin/
│   │   ├── main.kt
│   │   └── config.env
│   └── typescript/
│       ├── main.ts
│       └── config.env
├── scripts/
│   └── run_tests.sh          # Main test runner
├── results/                   # Generated test results
│   └── results_template.md
├── docs/                      # Documentation
├── README.md
└── .gitignore
```

## 🔧 Features

- ✅ **Automated compilation** for all languages
- ✅ **Dual timing measurement** (overall + algorithm-only)
- ✅ **Automatic result generation** with rankings
- ✅ **Cross-platform compatibility** (macOS, Linux)
- ✅ **Professional project structure**
- ✅ **Comprehensive error handling**
- ✅ **Clean temporary files**

## 📊 Optimization Techniques Used

### Algorithm Optimizations
- **Built-in sorting** (TimSort, Dual-Pivot QuickSort, Introsort)
- **Mathematical formulas** (Binet's formula for Fibonacci)
- **Block matrix multiplication** (cache-friendly)
- **Memory pre-allocation** where possible
- **SIMD-like optimizations** (TypedArray, Span<T>, array)

### Language-Specific Optimizations
- **Python**: NumPy, array.array, bytearray
- **Go**: sort.Ints, pre-allocated slices
- **Rust**: sort_unstable, Vec::with_capacity
- **C/C++**: qsort, std::sort, block algorithms
- **JavaScript**: TypedArray, optimized loops
- **Java**: Arrays.sort, ArrayList pre-allocation
- **C#**: Array.Sort, Span<T>, Array.Fill

## 🎯 Key Insights

1. **C and C++** are fastest for pure algorithm execution
2. **Java** provides the best balance of startup speed and performance
3. **Rust** offers excellent performance with memory safety
4. **Go** is fast but slower than Rust in optimized scenarios
5. **JavaScript** is surprisingly fast for an interpreted language
6. **C#** shows good performance with modern .NET optimizations
7. **Python** is slowest but most readable and maintainable

## 🔬 Methodology

- **Identical algorithms** across all languages
- **Same data sizes** for fair comparison
- **Maximum optimizations** applied to each language
- **Multiple measurements** to account for system variance
- **Clean environment** with minimal background processes

## 📈 Performance Analysis

The results show that:
- **Compiled languages** (C, C++, Rust, Go) generally outperform interpreted ones
- **JIT-compiled languages** (Java, C#) provide good balance
- **Interpreted languages** (Python, JavaScript) prioritize developer productivity
- **Memory management** significantly impacts performance
- **Algorithm choice** matters more than language choice for most use cases

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Inspired by various programming language benchmarks
- Thanks to the open-source community for language implementations
- Special thanks to contributors and testers

## 📞 Contact

- **GitHub Issues**: [Create an issue](https://github.com/nobottomline/programming-languages-speed-test/issues)
- **Discussions**: [GitHub Discussions](https://github.com/nobottomline/programming-languages-speed-test/discussions)

---

⭐ **Star this repository if you found it helpful!**