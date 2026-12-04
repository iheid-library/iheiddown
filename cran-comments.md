## Test environments

* local R installation, aarch64-apple-darwin23, R 4.6.1
* macOS 26 (arm64, `macos-latest` on GitHub Actions), R 4.6.2
* Windows Server 2025 (`windows-latest` on GitHub Actions), R 4.6.2
* Ubuntu 26.04 (`ubuntu-latest` on GitHub Actions), R 4.6.2

## R CMD check results

0 errors | 0 warnings | 0 notes

- This is a major release (1.0.0). It reduces the hard dependencies
  from 19 packages to 5, and it needs Pandoc 3.1.8 or later.
- The package adds 'Quarto' templates. 'Quarto' is an optional system
  requirement: `use_quarto()` only copies files, and the tests that render
  the templates skip on CRAN and when 'Quarto' is not installed.
