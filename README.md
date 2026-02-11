# AppleiPDF - Swift PDF Generator

A professional PDF generator using Apple's CoreGraphics framework for creating white paper styled documents with charts, tables, and formatted text.

## Project Structure

```
AppleiPDF/
├── PDFGenerator.swift          # Main PDF generator class
├── README.md                   # This file
├── .swiftlint.yml              # SwiftLint configuration
├── docs/                       # Documentation
│   ├── IMPROVEMENTS_REPORT.md  # Detailed improvement report
│   ├── PDF_DESIGN_APPROACH.md  # Design system approach
│   └── SWIFT_PDF_LIBRARIES.md  # Comparison of Swift PDF libraries
├── examples/                   # Example files and generated PDFs
│   ├── generate_new_pdf.swift  # Tech market report example
│   ├── create_financial_report.swift  # Financial report example
│   ├── ai_technology_report_2026.swift  # AI technology report example
│   ├── financial_report.html   # HTML template example
│   ├── convert_html_to_pdf.sh  # HTML to PDF conversion script
│   ├── economic_forecast_2025.pdf
│   ├── tech_market_report_2025.pdf
│   ├── financial_report_2024.pdf
│   ├── financial_report_chrome.pdf
│   └── ai_technology_report_2026.pdf
├── plans/                      # Planning documents
│   └── pdf-generator-improvements.md
└── screenshots/                # Reference screenshots
    ├── Screenshot 2026-02-10 at 23.17.08.jpg
    ├── Screenshot 2026-02-11 at 00.16.03.jpg
    └── Screenshot 2026-02-11 at 00.16.26.jpg
```

## Features

- **Professional Document Styling**: White paper format with headers, sections, and footers
- **Text Formatting**: Wrapped text with proper spacing and alignment
- **Tables**: Data tables with alternating row colors and borders
- **Charts**: Three types of charts with enhanced rendering:
  - **Bar Charts**: With Y-axis scale labels, grid lines, and centered value labels
  - **Line Charts**: With Y-axis scale labels, dashed grid lines, and enhanced data points
  - **Pie Charts**: With improved legend positioning, percentage labels, and slice borders
- **Key Findings**: Bulleted lists with checkmarks
- **Executive Summary**: Highlighted summary boxes
- **Disclaimer Boxes**: Warning-styled disclaimer sections
- **Multi-page Support**: Automatic page breaks
- **SwiftLint Configuration**: Code quality and style enforcement

## Installation

No external dependencies required. Uses native macOS frameworks:
- Foundation
- CoreGraphics
- CoreText

## Usage

### Basic Usage

```swift
let generator = PDFGenerator()

let content = PDFContent(
    executiveSummary: "Your executive summary here...",
    sections: [
        PDFSection(
            title: "1. Section Title",
            paragraphs: [
                "Your paragraph text here...",
                "Another paragraph..."
            ]
        )
    ],
    disclaimer: "Your disclaimer text..."
)

generator.generateWhitePaper(
    title: "Document Title",
    author: "Author Name",
    content: content,
    outputFilename: "output.pdf"
)
```

### Adding Tables

```swift
PDFSection(
    title: "2. Data Table",
    paragraphs: ["Introduction text..."],
    table: PDFTable(
        headers: ["Column 1", "Column 2", "Column 3"],
        rows: [
            ["Data 1", "Data 2", "Data 3"],
            ["Data 4", "Data 5", "Data 6"]
        ]
    )
)
```

### Adding Charts

#### Bar Chart

```swift
PDFSection(
    title: "3. Bar Chart",
    paragraphs: ["Chart description..."],
    chart: PDFChart(
        title: "Chart Title",
        type: .bar(data: [
            ChartDataPoint(label: "Item 1", value: 10.5),
            ChartDataPoint(label: "Item 2", value: 25.3),
            ChartDataPoint(label: "Item 3", value: 15.8)
        ])
    )
)
```

**Bar Chart Features:**
- Y-axis scale labels with automatic formatting
- Horizontal dashed grid lines
- Centered value labels on top of bars
- Centered X-axis labels
- Bar borders for better visibility

#### Line Chart

```swift
PDFSection(
    title: "4. Line Chart",
    paragraphs: ["Trend analysis..."],
    chart: PDFChart(
        title: "Trend Over Time",
        type: .line(data: [
            ChartDataPoint(label: "Q1", value: 10.0),
            ChartDataPoint(label: "Q2", value: 15.5),
            ChartDataPoint(label: "Q3", value: 12.3),
            ChartDataPoint(label: "Q4", value: 18.7)
        ])
    )
)
```

**Line Chart Features:**
- Y-axis scale labels with automatic formatting
- Horizontal dashed grid lines
- Enhanced data points with white borders
- Value labels above data points
- Centered X-axis labels
- Thicker line for better visibility

#### Pie Chart

```swift
PDFSection(
    title: "5. Pie Chart",
    paragraphs: ["Distribution analysis..."],
    chart: PDFChart(
        title: "Market Share",
        type: .pie(data: [
            ChartDataPoint(label: "Segment A", value: 40),
            ChartDataPoint(label: "Segment B", value: 35),
            ChartDataPoint(label: "Segment C", value: 25)
        ])
    )
)
```

**Pie Chart Features:**
- Improved legend positioning on the right side
- Percentage labels in legend
- Percentage labels on larger slices (> 17%)
- White slice borders for separation
- Legend title

### Adding Key Findings

```swift
PDFSection(
    title: "6. Key Findings",
    paragraphs: ["Summary text..."],
    keyFindings: [
        "First key finding",
        "Second key finding",
        "Third key finding"
    ]
)
```

## Running the Generator

```bash
# Navigate to the AppleiPDF directory
cd AppleiPDF

# Generate economic forecast PDF
swift PDFGenerator.swift

# Generate tech market report PDF
swift examples/generate_new_pdf.swift

# Generate financial report PDF
swift examples/create_financial_report.swift

# Generate AI technology report PDF
swift examples/ai_technology_report_2026.swift
```

## Customization

### Colors

Modify the color constants in the `PDFGenerator` class:

```swift
let primaryColor = CGColor(red: 0.18, green: 0.24, blue: 0.31, alpha: 1.0)
let accentColor = CGColor(red: 0.2, green: 0.6, blue: 0.86, alpha: 1.0)
let gridColor = CGColor(red: 0.9, green: 0.9, blue: 0.9, alpha: 1.0)
// ... more colors
```

### Page Size

Adjust page dimensions:

```swift
let pageWidth: CGFloat = 595.2  // A4 width in points
let pageHeight: CGFloat = 841.8 // A4 height in points
let margin: CGFloat = 56.7      // 2cm margin in points
```

### Fonts

Change fonts by modifying the font name strings:

```swift
drawText(text, font: "Helvetica-Bold", size: 28, color: primaryColor, x: x, y: y)
```

Available fonts include:
- `Helvetica`
- `Helvetica-Bold`
- `Helvetica-Oblique`
- `Helvetica-BoldOblique`
- `Times-Roman`
- `Times-Bold`
- `Courier`
- `Courier-Bold`

### Chart Styling

#### Chart Title Bar

Chart titles are displayed in a styled header bar with:
- Light gray background
- Centered title text
- Border around the title area

#### Chart Padding

Adjust chart padding for better spacing:

```swift
let leftPadding: CGFloat = 50   // Space for Y-axis labels
let rightPadding: CGFloat = 20  // Right margin
let topPadding: CGFloat = 20    // Top margin
let bottomPadding: CGFloat = 40 // Space for X-axis labels
```

#### Grid Lines

Grid lines are automatically drawn with:
- Dashed line style
- Light gray color
- 5 steps by default (configurable)

## Data Models

### PDFContent
```swift
struct PDFContent {
    var executiveSummary: String?
    var sections: [PDFSection]
    var disclaimer: String?
}
```

### PDFSection
```swift
struct PDFSection {
    var title: String
    var paragraphs: [String]
    var keyFindings: [String]?
    var table: PDFTable?
    var chart: PDFChart?
}
```

### PDFTable
```swift
struct PDFTable {
    var headers: [String]
    var rows: [[String]]
}
```

### PDFChart
```swift
struct PDFChart {
    var title: String
    var type: ChartType
}

enum ChartType {
    case bar(data: [ChartDataPoint])
    case line(data: [ChartDataPoint])
    case pie(data: [ChartDataPoint])
}

struct ChartDataPoint {
    var label: String
    var value: Double
}
```

## SwiftLint Configuration

The project includes a `.swiftlint.yml` configuration file for code quality enforcement:

### Key Rules

- **Line Length**: 120 characters (warning), 200 characters (error)
- **Function Body Length**: 50 lines (warning), 100 lines (error)
- **Type Body Length**: 300 lines (warning), 500 lines (error)
- **Naming Conventions**: Enforced for types, functions, and variables
- **Custom Rules**: Chart function documentation and color naming

### Running SwiftLint

```bash
# Install SwiftLint (if not already installed)
brew install swiftlint

# Run SwiftLint
swiftlint

# Fix auto-correctable issues
swiftlint --fix
```

## Example Output

The included examples generate professional documents with:

### Economic Forecast PDF (`economic_forecast_2025.pdf`)
- Executive summary
- Multiple sections with formatted text
- Data table with GDP projections
- Bar chart comparing regional growth
- Line chart showing inflation trends
- Pie chart displaying sector composition
- Key findings with checkmarks
- Disclaimer section

### Tech Market Report PDF (`tech_market_report_2025.pdf`)
- Executive summary
- Market overview with statistics
- Segment performance table
- Pie chart showing market share
- Growth trends with key findings
- Bar chart comparing growth rates
- Investment landscape analysis
- Line chart showing market projections
- Strategic recommendations

## Chart Improvements

### What's New

1. **Y-Axis Scale Labels**: All bar and line charts now display Y-axis values with automatic formatting (K for thousands, decimals for small values)

2. **Grid Lines**: Horizontal dashed grid lines improve readability across all chart types

3. **Enhanced Bar Charts**:
   - Centered value labels on top of bars
   - Centered X-axis labels
   - Bar borders for better visibility
   - Improved spacing

4. **Enhanced Line Charts**:
   - Thicker line (2.5pt) for better visibility
   - Data points with white borders
   - Value labels above points
   - Centered X-axis labels

5. **Enhanced Pie Charts**:
   - Improved legend positioning on the right side
   - Percentage labels in legend
   - Percentage labels on larger slices
   - White slice borders for separation
   - Legend title

6. **Chart Title Styling**:
   - Title bar with background color
   - Centered title text
   - Border around title area

## Requirements

- macOS with Swift installed
- No external dependencies required (uses native CoreGraphics framework)

## Troubleshooting

### Text Overlapping in Charts

If text overlaps in charts:
- Reduce the number of data points
- Shorten label text
- Increase chart height by modifying `chartHeight` constant

### Charts Not Rendering

Ensure:
- Data arrays are not empty
- Values are valid numbers
- Labels are not too long

### SwiftLint Errors

Run `swiftlint --fix` to auto-correct common issues. For custom rules, update the `.swiftlint.yml` configuration.

## License

This is a template for educational and commercial use.

## Contributing

When contributing:
1. Follow SwiftLint rules
2. Add documentation for new functions
3. Test with various data scenarios
4. Update this README with new features
