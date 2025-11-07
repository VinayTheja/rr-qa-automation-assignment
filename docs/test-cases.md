# Test Cases

## Overview

This document describes the test cases we implemented for the TMDB Discover application. There are 8 total test cases - 6 functional tests and 2 negative tests.

## Functional Tests (filters.robot)

### TC001: Category Navigation Test
**What it tests**: Switching between different movie categories

**Steps**:
1. Go to Popular movies and verify the page loads correctly
2. Go to Trending movies and verify the page loads correctly  
3. Go to Newest movies and verify the page loads correctly
4. Go to Top Rated movies and verify the page loads correctly

**Expected result**: Each category page should load with the correct content and URL

### TC002: Movie Type Filter Test
**What it tests**: Filtering between movies and TV shows

**Steps**:
1. Start on a movie category page
2. Click the movie type filter
3. Verify the filter options are available and functional

**Expected result**: Filter should allow switching between different content types

### TC003: Genre Filter Test
**What it tests**: Selecting and removing genre filters

**Steps**:
1. Click on the genre filter dropdown
2. Select multiple genres (Action, Comedy, Drama)
3. Verify the genres are applied to results
4. Remove all genres using the clear button
5. Verify all genre filters are cleared

**Expected result**: Genre selection and removal should work correctly

### TC004: Rating Filter Test
**What it tests**: Setting minimum rating thresholds

**Steps**:
1. Click on the rating filter
2. Select a minimum rating (e.g., 7+ stars)
3. Verify the rating filter is applied

**Expected result**: Rating filter should be applied and affect the displayed results

### TC005: Year Filter Test
**What it tests**: Filtering content by release year

**Steps**:
1. Click on the year filter
2. Select a specific year range
3. Verify the year filter is applied

**Expected result**: Year filter should limit results to the selected time period

### TC006: Search Filter Test
**What it tests**: Text search functionality with result validation

**Steps**:
1. Type "Avengers" in the search box
2. Press enter or click search
3. Verify search results appear
4. Check that results contain movies with "Avengers" in the title
5. Clear the search and verify results reset

**Expected result**: Search should return relevant movies and clearing should reset results

## Negative Tests (negative.robot)

### TC007: Direct URL Access Test
**What it tests**: Known issue with accessing category pages directly via URL

**Steps**:
1. Navigate to the application homepage
2. Try to access a category page directly using the URL
3. Verify the application handles this gracefully

**Expected result**: Application should handle direct URL access appropriately (this is a known limitation)

### TC008: Pagination Last Page Test
**What it tests**: Known issue with navigating to the last page of results

**Steps**:
1. Perform a search that returns multiple pages of results
2. Navigate through pagination to reach the last page
3. Attempt to click on the last page

**Expected result**: Application should handle last page navigation gracefully (this is a known issue)

