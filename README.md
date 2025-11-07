# TMDB Discover Test Automation

This project contains automated tests for the TMDB Discover web application using Robot Framework. The tests cover the main filtering functionality and some edge cases.

## What's in this project

- **Functional tests** - Tests for all the main filter options (categories, genres, ratings, etc.)
- **Negative tests** - Tests for known issues and edge cases
- **Keywords and variables** - Reusable test components
- **Test reports** - HTML reports showing test results

## Getting started

### What you need
- Python 3.8 or higher
- Chrome browser (tests run in Chrome by default)
- Internet connection (tests run against the live TMDB Discover site)

### Installation
1. Clone this repository
2. Install the required packages:
   ```
   pip install -r requirements.txt
   ```

### Running the tests

Run all tests:
```
robot tests/
```

Run just the functional tests:
```
robot tests/filters.robot
```

Run just the negative tests:
```
robot tests/negative.robot
```

The test reports will be saved in the `reports/` directory as `report.html`, `log.html`, and `output.xml`.

**Note**: The `reports/` folder is tracked in git but its contents are ignored via `.gitignore` to keep the repository clean.
- `log.html` - Detailed test execution log with steps
## Test structure

```
tests/
├── filters.robot      # Main functional tests (6 test cases)
└── negative.robot     # Edge case tests (2 test cases)

resources/
├── keywords.robot     # Reusable test steps
└── variables.robot    # Test data and configuration

reports/
└── .gitkeep          # Folder for test reports (contents ignored by git)

docs/
├── test-strategy.md  # Testing approach and methodology
├── test-cases.md     # Detailed test case descriptions  
├── ci-cd-approach.md # CI/CD integration guide
└── defects-found.md  # Issues discovered during testing
```

## Project files

- **`.gitignore`** - Excludes test reports, IDE files, and virtual environments from git
- **`requirements.txt`** - Python dependencies for the project
- **`README.md`** - This documentation file

## What the tests cover

### Functional tests (filters.robot)
1. **Category filtering** - Switching between movies, TV shows, and people
2. **Movie type filtering** - Filtering by movie type when in movie category
3. **Genre filtering** - Selecting and removing genre filters
4. **Rating filtering** - Setting minimum rating thresholds
5. **Year filtering** - Filtering content by release year
6. **Search functionality** - Text search with result validation

### Negative tests (negative.robot)
1. **Direct URL access** - Testing known issue with category URLs
2. **Pagination edge case** - Testing known issue with last page navigation

## Framework details

- **Robot Framework 7.0.1** - Main test automation framework
- **SeleniumLibrary** - For web browser automation
- **Chrome browser** - Default browser for test execution
- **CSS selectors** - Primary element location strategy

## Configuration

The tests use variables defined in `resources/variables.robot`:
- **TIMEOUT** - Default wait time for elements (10 seconds)
- **all_genres** - List of available genre options
- **BASE_URL** - Application URL

## Troubleshooting

**Tests fail with timeout errors**
- Check your internet connection
- Verify the TMDB Discover site is accessible
- Try increasing the TIMEOUT value in variables.robot

**Browser doesn't open**
- Make sure Chrome is installed
- Check that chromedriver is compatible with your Chrome version
- Try running `pip install --upgrade robotframework-seleniumlibrary`

**Element not found errors**
- The application UI might have changed
- Check if selectors in keywords.robot need updating
- Run tests with `--loglevel DEBUG` for more detailed information

**Missing reports folder**
- The `reports/` folder should be created automatically when tests run
- If missing, create it manually: `mkdir reports`

## Git and Version Control

This project uses `.gitignore` to exclude:
- Test execution reports and logs (`reports/` contents)
- Virtual environment files (`.venv/`, `venv/`)
- IDE configuration files (`.idea/`, `.vscode/`)
- Python cache files and screenshots

The `reports/` folder structure is maintained in git via `.gitkeep` file.

## Reports

After running tests, you'll get three files:
- **report.html** - High-level test results summary
- **log.html** - Detailed execution log with screenshots
- **output.xml** - Machine-readable results for CI/CD integration