# Issues Found During Testing

## Overview

During testing of the TMDB Discover application, we encountered a couple of issues that prevented normal user workflows. These are documented here along with how we handled them in our test automation.

## Issues Discovered

### Issue 1: Direct URL Access Problems
**What happens**: When you try to go directly to a category page by typing the URL (like `/discover/movie`), the application doesn't load properly.

**How to reproduce**:
1. Go to the TMDB Discover homepage
2. Copy a URL that has a specific category
3. Open a new browser tab and paste that URL
4. The page doesn't load the expected category correctly

**Impact**: Users can't bookmark or share specific category pages, which is pretty annoying if you want to send someone a link to a particular section.

**How we handled it**: Created a test case called "Direct Slug Access Should Handle Error Gracefully" in our negative test suite to document this behavior.

### Issue 2: Last Page Navigation Error
**What happens**: When you're browsing through multiple pages of results and try to go to the very last page, something breaks.

**How to reproduce**:
1. Search for something that has lots of results (multiple pages)
2. Navigate through the pages until you reach the end
3. Click on "Last Page" 
4. The page fails to load properly

**Impact**: Users can't see all available content because they get stuck before reaching the end of the results.

**How we handled it**: Added a test case "Pagination Last Page Should Handle Error Gracefully" to verify the application handles this scenario appropriately.

## Test Strategy Adjustments

### Negative Test Cases
Instead of treating these as bugs that needed fixing, we documented them as known issues and created test cases to verify the application handles them gracefully. This is a common approach when you're testing an application where you can't fix the underlying code.

### Test Automation Adaptations
- Added retry logic for interactions that might be timing-sensitive
- Implemented proper error handling in test cases
- Created explicit wait conditions for dynamic content loading

## What This Means for Testing

These issues actually helped make our test suite more robust because:
1. We learned to handle edge cases properly
2. We built in retry mechanisms for unreliable interactions  
3. We documented known limitations for future reference

The negative test cases ensure that if these issues ever get fixed in the future, our tests will catch the change and we can update our documentation accordingly.