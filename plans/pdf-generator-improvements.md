# PDF Generator Improvements Plan

## Overview
This document outlines the improvements needed for the Swift PDF Generator to fix chart rendering issues and add proper linting/formatting.

## Current Issues Identified

### Chart Rendering Problems
1. **Bar Chart Issues:**
   - Y-axis scale labels missing
   - Grid lines not present
   - Value labels may overlap with bars
   - X-axis labels not centered properly

2. **Line Chart Issues:**
   - Y-axis scale labels missing
   - Grid lines too sparse
   - Data point labels may overlap
   - X-axis labels not properly spaced

3. **Pie Chart Issues:**
   - Legend positioning may overlap chart
   - Slice labels may be hard to read for small slices
   - No percentage labels on legend

4. **General Chart Issues:**
   - Chart title positioning inconsistent
   - No chart borders/background styling
   - Text positioning calculations need refinement

## Proposed Improvements

### 1. SwiftLint Configuration
Create `.swiftlint.yml` with:
- Line length limits (120 warning, 200 error)
- Function body length limits
- Naming conventions
- Custom rules for chart functions
- Proper documentation requirements

### 2. Bar Chart Enhancements
```swift
// Add Y-axis scale labels
func drawYAxisLabels(chartArea: CGRect, maxValue: Double, steps: Int = 5)

// Add horizontal grid lines
func drawHorizontalGridLines(chartArea: CGRect, steps: Int = 5)

// Improve bar value positioning
func drawBarValue(value: Double, x: CGFloat, y: CGFloat, barWidth: CGFloat)

// Center X-axis labels
func drawXAxisLabels(data: [ChartDataPoint], chartArea: CGRect)
```

### 3. Line Chart Enhancements
```swift
// Add Y-axis scale labels
func drawYAxisLabels(chartArea: CGRect, minValue: Double, maxValue: Double, steps: Int = 5)

// Improve grid lines (more granular)
func drawGridLines(chartArea: CGRect, steps: Int = 8)

// Add data point tooltips
func drawDataPointTooltip(point: CGPoint, value: Double, label: String)

// Smooth line rendering (optional)
func drawSmoothLine(points: [CGPoint])
```

### 4. Pie Chart Enhancements
```swift
// Improve legend positioning
func drawLegend(data: [ChartDataPoint], rect: CGRect) -> CGRect

// Add percentage to legend
func drawLegendItem(label: String, value: Double, percentage: Double, x: CGFloat, y: CGFloat, color: CGColor)

// Handle small slices (explode or group)
func shouldExplodeSlice(angle: CGFloat) -> Bool

// Add slice borders
func drawSliceBorders()
```

### 5. General Chart Improvements
```swift
// Consistent chart title styling
func drawChartTitle(title: String, rect: CGRect)

// Chart background with subtle gradient
func drawChartBackground(rect: CGRect)

// Chart border
func drawChartBorder(rect: CGRect)

// Improved text positioning helper
func centerText(text: String, in rect: CGRect, font: String, size: CGFloat, color: CGColor)
```

### 6. Code Organization
- Separate chart rendering into dedicated class/struct
- Create chart configuration struct
- Add chart style options
- Improve error handling

## Implementation Steps

### Phase 1: SwiftLint Setup
1. Create `.swiftlint.yml` configuration
2. Add SwiftLint to project dependencies
3. Run SwiftLint and fix initial issues

### Phase 2: Chart Rendering Fixes
1. Refactor chart drawing functions
2. Add Y-axis scale labels
3. Add grid lines to all charts
4. Improve text positioning
5. Add chart borders and backgrounds

### Phase 3: Testing
1. Generate sample PDFs with various data
2. Verify chart rendering quality
3. Test edge cases (empty data, single data point, etc.)
4. Validate text positioning

### Phase 4: Documentation
1. Update README with new features
2. Add chart customization examples
3. Document chart configuration options
4. Add troubleshooting guide

## Code Style Guidelines

### Naming Conventions
- Classes: PascalCase (e.g., `PDFGenerator`)
- Functions: camelCase (e.g., `drawBarChart`)
- Constants: camelCase with descriptive names (e.g., `primaryColor`)
- Variables: camelCase (e.g., `chartArea`)

### Function Documentation
```swift
/// Draw a bar chart with axes, labels, and grid lines
/// - Parameters:
///   - chart: The chart data containing title and bar data
///   - rect: The rectangle defining the chart area
/// - Note: Automatically scales bars based on maximum value
private func drawBarChart(chart: PDFChart, in rect: CGRect)
```

### Code Organization
- Group related functions together
- Use MARK comments for sections
- Keep functions focused and single-purpose
- Extract complex logic into helper functions

## Testing Checklist

- [ ] Bar chart with 3-10 data points
- [ ] Line chart with trend data
- [ ] Pie chart with 3-6 segments
- [ ] Charts with large values (1000+)
- [ ] Charts with small values (<1)
- [ ] Charts with negative values
- [ ] Charts with long labels
- [ ] Multi-page documents with charts
- [ ] Empty data handling
- [ ] Single data point handling

## Success Criteria
1. All charts render without overlapping text
2. Y-axis scales are clearly labeled
3. Grid lines improve readability
4. Chart titles are consistently positioned
5. Code passes SwiftLint checks
6. Documentation is complete and accurate
