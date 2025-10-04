# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2025-10-04

### Added
- Initial release of Programming Languages Speed Test
- Support for 8 programming languages: Python, Go, Rust, C, C++, JavaScript, Java, C#
- 4 optimized algorithms: QuickSort, Sieve of Eratosthenes, Fibonacci, Matrix Multiplication
- Automated test runner script with compilation and execution
- Dual timing measurement (overall program time + algorithm-only time)
- Automatic result generation with rankings and detailed reports
- Professional project structure with language-specific directories
- Comprehensive documentation and README
- MIT License and contributing guidelines

### Features
- **Automated compilation** for all supported languages
- **Cross-platform compatibility** (macOS, Linux)
- **Professional error handling** and dependency checking
- **Clean temporary file management**
- **Detailed performance analysis** with insights
- **Optimized algorithms** using best practices for each language

### Performance Results
- **Algorithm Execution Time**: C (0.011s) > C++ (0.018s) > Rust (0.024s) > Go (0.054s) > Java (0.067s) > C# (0.103s) > JavaScript (0.154s) > Python (3.080s)
- **Overall Program Time**: Java (0.093s) > C (0.094s) > C++ (0.101s) > Rust (0.163s) > JavaScript (0.176s) > Go (0.189s) > C# (0.747s) > Python (3.097s)

### Technical Details
- **System tested on**: macOS 24.6.0, Apple M4 Max processor
- **Total test execution time**: ~9 seconds
- **Optimization techniques**: Built-in sorting, mathematical formulas, block algorithms, memory pre-allocation, SIMD-like optimizations
- **Language-specific optimizations**: NumPy (Python), sort.Ints (Go), sort_unstable (Rust), qsort/std::sort (C/C++), TypedArray (JavaScript), Arrays.sort (Java), Array.Sort (C#)

## [Unreleased]

### Planned Features
- Support for additional programming languages (Swift, Kotlin, TypeScript)
- Statistical analysis with multiple runs and confidence intervals
- Web-based results visualization
- Docker containerization for consistent testing environments
- CI/CD pipeline for automated testing
- Performance regression detection
- Benchmark database for historical comparison
