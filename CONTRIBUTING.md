# Contributing to Programming Languages Speed Test

Thank you for your interest in contributing to this project! This document provides guidelines for contributing to the Programming Languages Speed Test.

## 🎯 How to Contribute

### Reporting Issues
- Use the GitHub issue tracker
- Provide detailed information about your system
- Include steps to reproduce any problems
- Attach relevant log files or error messages

### Suggesting Enhancements
- Open a GitHub issue with the "enhancement" label
- Describe the proposed feature clearly
- Explain why it would be beneficial
- Consider implementation complexity

### Adding New Languages
- Follow the existing code structure
- Implement all 4 algorithms (QuickSort, Sieve, Fibonacci, Matrix Multiplication)
- Add compilation instructions to the main script
- Update documentation and README
- Test thoroughly on your system

### Improving Existing Code
- Optimize algorithms while maintaining correctness
- Fix bugs or improve error handling
- Enhance documentation
- Improve code readability

## 🛠️ Development Setup

1. **Fork and clone the repository**
   ```bash
   git clone https://github.com/nobottomline/programming-languages-speed-test.git
   cd programming-languages-speed-test
   ```

2. **Install required dependencies**
   - Python 3.x
   - Go 1.x
   - Rust 1.x
   - GCC/G++
   - Node.js
   - Java JDK
   - .NET SDK

3. **Test your changes**
   ```bash
   bash scripts/run_tests.sh
   ```

## 📝 Code Style Guidelines

### General Principles
- **Consistency**: Follow existing code patterns
- **Readability**: Write clear, self-documenting code
- **Performance**: Optimize for speed where possible
- **Correctness**: Ensure algorithms produce correct results

### Language-Specific Guidelines

#### Python
- Use type hints where appropriate
- Follow PEP 8 style guidelines
- Use meaningful variable names
- Add docstrings for functions

#### Go
- Follow Go naming conventions
- Use meaningful variable names
- Add comments for complex logic
- Handle errors appropriately

#### Rust
- Follow Rust naming conventions
- Use `unwrap()` sparingly
- Add documentation comments
- Consider memory safety

#### C/C++
- Use consistent indentation (4 spaces)
- Add comments for complex algorithms
- Handle memory allocation/deallocation carefully
- Use meaningful variable names

#### JavaScript
- Use modern ES6+ features
- Follow consistent indentation
- Add JSDoc comments
- Handle errors gracefully

#### Java
- Follow Java naming conventions
- Use meaningful variable names
- Add JavaDoc comments
- Handle exceptions properly

#### C#
- Follow C# naming conventions
- Use meaningful variable names
- Add XML documentation comments
- Handle exceptions appropriately

## 🧪 Testing Guidelines

### Before Submitting
- Test your changes on your system
- Ensure all languages compile and run
- Verify results are reasonable
- Check that the script completes successfully

### Test Coverage
- All 4 algorithms must work correctly
- Results should be within expected ranges
- No crashes or infinite loops
- Proper error handling

## 📋 Pull Request Process

1. **Create a feature branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

2. **Make your changes**
   - Write clean, well-documented code
   - Test thoroughly
   - Update documentation if needed

3. **Commit your changes**
   ```bash
   git add .
   git commit -m "Add: brief description of changes"
   ```

4. **Push to your fork**
   ```bash
   git push origin feature/your-feature-name
   ```

5. **Create a Pull Request**
   - Provide a clear description
   - Reference any related issues
   - Include screenshots if applicable

## 🏷️ Commit Message Format

Use clear, descriptive commit messages:

```
Add: new language support for Swift
Fix: memory leak in C matrix multiplication
Update: Python algorithm optimizations
Docs: improve README installation instructions
```

## 🔍 Review Process

- All PRs will be reviewed by maintainers
- Feedback will be provided constructively
- Changes may be requested before merging
- Tests must pass before approval

## 📚 Resources

- [GitHub Flow](https://guides.github.com/introduction/flow/)
- [How to Write a Git Commit Message](https://chris.beams.io/posts/git-commit/)
- [Contributing to Open Source](https://opensource.guide/how-to-contribute/)

## 🤝 Code of Conduct

- Be respectful and inclusive
- Provide constructive feedback
- Help others learn and grow
- Follow the golden rule

## 📞 Getting Help

- Open a GitHub issue for questions
- Join discussions in GitHub Discussions
- Check existing issues and PRs for similar problems

Thank you for contributing to make this project better! 🚀
