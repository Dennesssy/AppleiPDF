#!/usr/bin/env swift

import Foundation
import CoreGraphics
import CoreText

/// PDF Generator using CoreGraphics
/// Creates professional white paper styled documents with charts
class PDFGenerator {
    
    // MARK: - Page Configuration
    
    let pageWidth: CGFloat = 595.2  // A4 width in points
    let pageHeight: CGFloat = 841.8 // A4 height in points
    let margin: CGFloat = 56.7      // 2cm margin in points
    
    // MARK: - Colors
    
    let primaryColor = CGColor(red: 0.18, green: 0.24, blue: 0.31, alpha: 1.0)      // #2c3e50
    let secondaryColor = CGColor(red: 0.2, green: 0.29, blue: 0.37, alpha: 1.0)     // #34495e
    let accentColor = CGColor(red: 0.2, green: 0.6, blue: 0.86, alpha: 1.0)        // #3498db
    let successColor = CGColor(red: 0.15, green: 0.68, blue: 0.38, alpha: 1.0)     // #27ae60
    let textColor = CGColor(red: 0.2, green: 0.2, blue: 0.2, alpha: 1.0)           // #333333
    let lightGray = CGColor(red: 0.97, green: 0.97, blue: 0.98, alpha: 1.0)        // #f8f9fa
    let warningBg = CGColor(red: 1.0, green: 0.95, blue: 0.8, alpha: 1.0)          // #fff3cd
    let warningBorder = CGColor(red: 1.0, green: 0.76, blue: 0.03, alpha: 1.0)     // #ffc107
    let whiteColor = CGColor(red: 1.0, green: 1.0, blue: 1.0, alpha: 1.0)
    let borderColor = CGColor(red: 0.85, green: 0.85, blue: 0.85, alpha: 1.0)
    let gridColor = CGColor(red: 0.9, green: 0.9, blue: 0.9, alpha: 1.0)
    
    // MARK: - Chart Colors
    
    let chartColors: [CGColor] = [
        CGColor(red: 0.2, green: 0.6, blue: 0.86, alpha: 1.0),    // Blue
        CGColor(red: 0.15, green: 0.68, blue: 0.38, alpha: 1.0),   // Green
        CGColor(red: 0.9, green: 0.49, blue: 0.13, alpha: 1.0),    // Orange
        CGColor(red: 0.9, green: 0.26, blue: 0.26, alpha: 1.0),    // Red
        CGColor(red: 0.61, green: 0.35, blue: 0.71, alpha: 1.0),   // Purple
        CGColor(red: 0.95, green: 0.61, blue: 0.07, alpha: 1.0)    // Yellow
    ]
    
    // MARK: - Properties
    
    var currentY: CGFloat = 0
    var currentPage: Int = 1
    var pdfData: CFMutableData
    var consumer: CGDataConsumer
    var context: CGContext?
    
    // MARK: - Initialization
    
    init() {
        pdfData = CFDataCreateMutable(nil, 0)
        consumer = CGDataConsumer(data: pdfData as CFMutableData)!
    }
    
    // MARK: - Public Methods
    
    /// Generate a white paper styled PDF document
    func generateWhitePaper(title: String, author: String, content: PDFContent, outputFilename: String) {
        // Create PDF context
        var mediaBox = CGRect(x: 0, y: 0, width: pageWidth, height: pageHeight)
        context = CGContext(consumer: consumer, mediaBox: &mediaBox, nil)
        
        guard let ctx = context else {
            print("✗ Failed to create PDF context")
            return
        }
        
        // Begin first page
        ctx.beginPDFPage(nil)
        
        // Initialize position
        currentY = pageHeight - margin
        currentPage = 1
        
        // Draw header
        drawHeader(title: title, author: author)
        
        // Draw content
        drawContent(content)
        
        // Draw footer
        drawFooter()
        
        // End page
        ctx.endPDFPage()
        
        // Close PDF
        ctx.closePDF()
        
        // Save PDF
        savePDF(to: outputFilename)
    }
    
    // MARK: - Header & Footer
    
    /// Draw document header
    private func drawHeader(title: String, author: String) {
        guard let ctx = context else { return }
        
        // Title
        drawText(title, font: "Helvetica-Bold", size: 28, color: primaryColor, x: margin, y: currentY)
        currentY -= 40
        
        // Subtitle
        drawText("Financial Analysis & Performance Report", font: "Helvetica-Oblique", size: 14, color: CGColor(gray: 0.5, alpha: 1.0), x: margin, y: currentY)
        currentY -= 25
        
        // Meta information
        let dateFormatter = DateFormatter()
        dateFormatter.dateStyle = .long
        let dateString = dateFormatter.string(from: Date())
        let metaText = "Author: \(author) | Date: \(dateString)"
        drawText(metaText, font: "Helvetica", size: 10, color: CGColor(gray: 0.6, alpha: 1.0), x: margin, y: currentY)
        currentY -= 30
        
        // Draw separator line
        ctx.setStrokeColor(primaryColor)
        ctx.setLineWidth(3)
        ctx.move(to: CGPoint(x: margin, y: currentY))
        ctx.addLine(to: CGPoint(x: pageWidth - margin, y: currentY))
        ctx.strokePath()
        
        currentY -= 40
    }
    
    /// Draw footer
    private func drawFooter() {
        guard let ctx = context else { return }
        
        // Draw separator line
        ctx.setStrokeColor(borderColor)
        ctx.setLineWidth(1)
        ctx.move(to: CGPoint(x: margin, y: margin + 30))
        ctx.addLine(to: CGPoint(x: pageWidth - margin, y: margin + 30))
        ctx.strokePath()
        
        // Draw footer text
        let year = Calendar.current.component(.year, from: Date())
        drawText("This document is for informational purposes only and does not constitute financial or investment advice.", font: "Helvetica", size: 9, color: CGColor(gray: 0.5, alpha: 1.0), x: margin, y: margin + 15)
        drawText("© \(year) All Rights Reserved", font: "Helvetica", size: 9, color: CGColor(gray: 0.5, alpha: 1.0), x: margin, y: margin + 5)
    }
    
    // MARK: - Content Drawing
    
    /// Draw content sections
    private func drawContent(_ content: PDFContent) {
        // Executive Summary
        if let summary = content.executiveSummary {
            drawExecutiveSummary(summary)
        }
        
        // Sections
        for section in content.sections {
            drawSection(section)
        }
        
        // Disclaimer
        if let disclaimer = content.disclaimer {
            drawDisclaimer(disclaimer)
        }
    }
    
    /// Draw executive summary box
    private func drawExecutiveSummary(_ text: String) {
        guard let ctx = context else { return }
        
        ensureSpaceFor(height: 120)
        
        // Calculate text height
        let textHeight = calculateTextHeight(text, font: "Helvetica-Oblique", size: 11, maxWidth: pageWidth - (2 * margin) - 20)
        let boxHeight = max(80, textHeight + 30)
        
        // Draw background
        let boxRect = CGRect(x: margin, y: currentY - boxHeight, width: pageWidth - (2 * margin), height: boxHeight)
        ctx.setFillColor(lightGray)
        ctx.fill(boxRect)
        
        // Draw left border
        ctx.setFillColor(accentColor)
        ctx.fill(CGRect(x: margin, y: currentY - boxHeight, width: 4, height: boxHeight))
        
        // Draw title
        drawText("Executive Summary", font: "Helvetica-Bold", size: 14, color: primaryColor, x: margin + 20, y: currentY - 20)
        
        // Draw text (wrapped)
        _ = drawWrappedText(text, font: "Helvetica-Oblique", size: 11, color: textColor, x: margin + 20, y: currentY - 40, maxWidth: pageWidth - (2 * margin) - 20)
        
        currentY -= boxHeight + 10
    }
    
    /// Draw a section
    private func drawSection(_ section: PDFSection) {
        guard let ctx = context else { return }
        
        // Section title
        ensureSpaceFor(height: 60)
        
        // Draw left accent bar
        ctx.setFillColor(accentColor)
        ctx.fill(CGRect(x: margin, y: currentY - 30, width: 4, height: 30))
        
        // Draw title
        drawText(section.title, font: "Helvetica-Bold", size: 18, color: primaryColor, x: margin + 15, y: currentY - 25)
        
        currentY -= 45
        
        // Draw paragraphs
        for paragraph in section.paragraphs {
            drawParagraph(paragraph)
        }
        
        // Draw key findings if present
        if let findings = section.keyFindings {
            drawKeyFindings(findings)
        }
        
        // Draw table if present
        if let table = section.table {
            drawTable(table)
        }
        
        // Draw chart if present
        if let chart = section.chart {
            drawChart(chart)
        }
        
        currentY -= 20
    }
    
    /// Draw a paragraph
    private func drawParagraph(_ text: String) {
        ensureSpaceFor(height: 50)
        let actualHeight = drawWrappedText(text, font: "Helvetica", size: 11, color: textColor, x: margin, y: currentY, maxWidth: pageWidth - (2 * margin))
        currentY -= actualHeight + 10
    }
    
    /// Draw key findings list
    private func drawKeyFindings(_ findings: [String]) {
        ensureSpaceFor(height: CGFloat(findings.count * 30 + 40))
        
        drawText("Key Findings:", font: "Helvetica-Bold", size: 14, color: secondaryColor, x: margin, y: currentY - 20)
        currentY -= 30
        
        for finding in findings {
            // Draw checkmark
            drawText("✓", font: "Helvetica", size: 11, color: successColor, x: margin, y: currentY - 15)
            
            // Draw text
            let actualHeight = drawWrappedText(" \(finding)", font: "Helvetica", size: 11, color: textColor, x: margin + 20, y: currentY - 15, maxWidth: pageWidth - (2 * margin) - 20)
            
            currentY -= max(25, actualHeight + 5)
        }
    }
    
    /// Draw a table
    private func drawTable(_ table: PDFTable) {
        let rowHeight: CGFloat = 30
        let totalHeight = CGFloat(table.rows.count + 1) * rowHeight + 50
        
        ensureSpaceFor(height: totalHeight)
        
        guard let ctx = context else { return }
        
        let tableWidth = pageWidth - (2 * margin)
        let columnWidth = tableWidth / CGFloat(table.headers.count)
        
        // Draw header background
        ctx.setFillColor(primaryColor)
        ctx.fill(CGRect(x: margin, y: currentY - rowHeight, width: tableWidth, height: rowHeight))
        
        // Draw headers
        for (index, header) in table.headers.enumerated() {
            drawText(header, font: "Helvetica-Bold", size: 10, color: whiteColor, x: margin + CGFloat(index) * columnWidth + 10, y: currentY - rowHeight + 10)
        }
        
        currentY -= rowHeight
        
        // Draw rows
        for (rowIndex, row) in table.rows.enumerated() {
            // Alternate row background
            if rowIndex % 2 == 0 {
                ctx.setFillColor(lightGray)
                ctx.fill(CGRect(x: margin, y: currentY - rowHeight, width: tableWidth, height: rowHeight))
            }
            
            // Draw cell borders
            ctx.setStrokeColor(borderColor)
            ctx.setLineWidth(1)
            ctx.stroke(CGRect(x: margin, y: currentY - rowHeight, width: tableWidth, height: rowHeight))
            
            // Draw cell text
            for (colIndex, cell) in row.enumerated() {
                drawText(cell, font: "Helvetica", size: 10, color: textColor, x: margin + CGFloat(colIndex) * columnWidth + 10, y: currentY - rowHeight + 10)
            }
            
            currentY -= rowHeight
        }
        
        currentY -= 20
    }
    
    // MARK: - Chart Drawing
    
    /// Draw a chart
    private func drawChart(_ chart: PDFChart) {
        let chartHeight: CGFloat = 280
        ensureSpaceFor(height: chartHeight + 50)
        
        guard let ctx = context else { return }
        
        let chartWidth = pageWidth - (2 * margin)
        let chartRect = CGRect(x: margin, y: currentY - chartHeight, width: chartWidth, height: chartHeight)
        
        // Draw chart title with background
        let titleHeight: CGFloat = 30
        let titleRect = CGRect(x: margin, y: currentY - titleHeight, width: chartWidth, height: titleHeight)
        ctx.setFillColor(lightGray)
        ctx.fill(titleRect)
        ctx.setStrokeColor(borderColor)
        ctx.setLineWidth(1)
        ctx.stroke(titleRect)
        
        // Center the title
        let titleWidth = calculateTextWidth(chart.title, font: "Helvetica-Bold", size: 12)
        let titleX = margin + (chartWidth - titleWidth) / 2
        drawText(chart.title, font: "Helvetica-Bold", size: 12, color: primaryColor, x: titleX, y: currentY - 20)
        
        currentY -= titleHeight + 10
        
        // Draw chart background
        ctx.setFillColor(whiteColor)
        ctx.fill(chartRect)
        ctx.setStrokeColor(borderColor)
        ctx.setLineWidth(1)
        ctx.stroke(chartRect)
        
        switch chart.type {
        case .bar:
            drawBarChart(chart: chart, in: chartRect)
        case .line:
            drawLineChart(chart: chart, in: chartRect)
        case .pie:
            drawPieChart(chart: chart, in: chartRect)
        }
        
        currentY -= chartHeight + 15
    }
    
    /// Draw bar chart with improved rendering
    private func drawBarChart(chart: PDFChart, in rect: CGRect) {
        guard let ctx = context,
              case .bar(let data) = chart.type else { return }
        
        let leftPadding: CGFloat = 50
        let rightPadding: CGFloat = 20
        let topPadding: CGFloat = 20
        let bottomPadding: CGFloat = 40
        
        let chartArea = CGRect(
            x: rect.minX + leftPadding,
            y: rect.minY + topPadding,
            width: rect.width - leftPadding - rightPadding,
            height: rect.height - topPadding - bottomPadding
        )
        
        let maxValue = data.map { $0.value }.max() ?? 1.0
        let barWidth = (chartArea.width / CGFloat(data.count)) * 0.6
        let barSpacing = (chartArea.width / CGFloat(data.count)) * 0.4
        
        // Draw Y-axis scale labels and grid lines
        drawYAxisScale(chartArea: chartArea, maxValue: maxValue, steps: 5)
        
        // Draw axes
        ctx.setStrokeColor(borderColor)
        ctx.setLineWidth(1)
        
        // Y-axis
        ctx.move(to: CGPoint(x: chartArea.minX, y: chartArea.minY))
        ctx.addLine(to: CGPoint(x: chartArea.minX, y: chartArea.maxY))
        ctx.strokePath()
        
        // X-axis
        ctx.move(to: CGPoint(x: chartArea.minX, y: chartArea.maxY))
        ctx.addLine(to: CGPoint(x: chartArea.maxX, y: chartArea.maxY))
        ctx.strokePath()
        
        // Draw bars
        for (index, item) in data.enumerated() {
            let barHeight = (item.value / maxValue) * (chartArea.height - 10)
            let x = chartArea.minX + CGFloat(index) * (barWidth + barSpacing) + barSpacing / 2
            let y = chartArea.maxY - barHeight
            
            // Draw bar
            ctx.setFillColor(chartColors[index % chartColors.count])
            ctx.fill(CGRect(x: x, y: y, width: barWidth, height: barHeight))
            
            // Draw bar border
            ctx.setStrokeColor(borderColor)
            ctx.setLineWidth(0.5)
            ctx.stroke(CGRect(x: x, y: y, width: barWidth, height: barHeight))
            
            // Draw value on top of bar
            let valueText = String(format: "%.1f", item.value)
            let valueWidth = calculateTextWidth(valueText, font: "Helvetica", size: 8)
            drawText(valueText, font: "Helvetica", size: 8, color: textColor, x: x + (barWidth - valueWidth) / 2, y: y + barHeight + 5)
            
            // Draw label below X-axis
            let labelWidth = calculateTextWidth(item.label, font: "Helvetica", size: 8)
            drawText(item.label, font: "Helvetica", size: 8, color: textColor, x: x + (barWidth - labelWidth) / 2, y: chartArea.maxY + 5)
        }
    }
    
    /// Draw line chart with improved rendering
    private func drawLineChart(chart: PDFChart, in rect: CGRect) {
        guard let ctx = context,
              case .line(let data) = chart.type else { return }
        
        let leftPadding: CGFloat = 50
        let rightPadding: CGFloat = 20
        let topPadding: CGFloat = 20
        let bottomPadding: CGFloat = 40
        
        let chartArea = CGRect(
            x: rect.minX + leftPadding,
            y: rect.minY + topPadding,
            width: rect.width - leftPadding - rightPadding,
            height: rect.height - topPadding - bottomPadding
        )
        
        let maxValue = data.map { $0.value }.max() ?? 1.0
        let minValue = data.map { $0.value }.min() ?? 0.0
        let valueRange = maxValue - minValue
        
        // Draw Y-axis scale labels and grid lines
        drawYAxisScale(chartArea: chartArea, minValue: minValue, maxValue: maxValue, steps: 5)
        
        // Draw axes
        ctx.setStrokeColor(borderColor)
        ctx.setLineWidth(1)
        
        // Y-axis
        ctx.move(to: CGPoint(x: chartArea.minX, y: chartArea.minY))
        ctx.addLine(to: CGPoint(x: chartArea.minX, y: chartArea.maxY))
        ctx.strokePath()
        
        // X-axis
        ctx.move(to: CGPoint(x: chartArea.minX, y: chartArea.maxY))
        ctx.addLine(to: CGPoint(x: chartArea.maxX, y: chartArea.maxY))
        ctx.strokePath()
        
        // Draw line
        ctx.setStrokeColor(accentColor)
        ctx.setLineWidth(2.5)
        
        var points: [CGPoint] = []
        for (index, item) in data.enumerated() {
            let x = chartArea.minX + CGFloat(index) * (chartArea.width / CGFloat(max(1, data.count - 1)))
            let normalizedValue = (item.value - minValue) / max(valueRange, 0.001)
            let y = chartArea.minY + normalizedValue * chartArea.height
            points.append(CGPoint(x: x, y: y))
        }
        
        if points.count > 1 {
            ctx.move(to: points[0])
            for i in 1..<points.count {
                ctx.addLine(to: points[i])
            }
            ctx.strokePath()
        }
        
        // Draw points and labels
        for (index, point) in points.enumerated() {
            // Draw point with white border
            ctx.setFillColor(whiteColor)
            ctx.fillEllipse(in: CGRect(x: point.x - 5, y: point.y - 5, width: 10, height: 10))
            ctx.setFillColor(accentColor)
            ctx.fillEllipse(in: CGRect(x: point.x - 4, y: point.y - 4, width: 8, height: 8))
            
            // Draw value above point
            let valueText = String(format: "%.1f", data[index].value)
            let valueWidth = calculateTextWidth(valueText, font: "Helvetica", size: 8)
            drawText(valueText, font: "Helvetica", size: 8, color: textColor, x: point.x - valueWidth / 2, y: point.y + 12)
            
            // Draw label below X-axis
            let labelWidth = calculateTextWidth(data[index].label, font: "Helvetica", size: 8)
            drawText(data[index].label, font: "Helvetica", size: 8, color: textColor, x: point.x - labelWidth / 2, y: chartArea.maxY + 5)
        }
    }
    
    /// Draw pie chart with improved rendering
    private func drawPieChart(chart: PDFChart, in rect: CGRect) {
        guard let ctx = context,
              case .pie(let data) = chart.type else { return }
        
        let centerX = rect.minX + rect.width * 0.4
        let centerY = rect.midY
        let radius = min(rect.width * 0.35, rect.height * 0.4)
        
        let totalValue = data.reduce(0) { $0 + $1.value }
        var startAngle: CGFloat = 0
        
        // Draw slices
        for (index, item) in data.enumerated() {
            let sliceAngle = (item.value / totalValue) * 2 * .pi
            let endAngle = startAngle + sliceAngle
            
            // Draw slice
            ctx.setFillColor(chartColors[index % chartColors.count])
            ctx.move(to: CGPoint(x: centerX, y: centerY))
            ctx.addArc(center: CGPoint(x: centerX, y: centerY), radius: radius, startAngle: startAngle, endAngle: endAngle, clockwise: false)
            ctx.closePath()
            ctx.fillPath()
            
            // Draw slice border
            ctx.setStrokeColor(whiteColor)
            ctx.setLineWidth(1)
            ctx.strokePath()
            
            // Draw label for larger slices only
            if sliceAngle > 0.3 {
                let midAngle = startAngle + sliceAngle / 2
                let labelRadius = radius * 0.65
                let labelX = centerX + labelRadius * cos(midAngle)
                let labelY = centerY + labelRadius * sin(midAngle)
                
                let percentage = (item.value / totalValue) * 100
                let labelText = String(format: "%.0f%%", percentage)
                let labelWidth = calculateTextWidth(labelText, font: "Helvetica-Bold", size: 9)
                
                drawText(labelText, font: "Helvetica-Bold", size: 9, color: whiteColor, x: labelX - labelWidth / 2, y: labelY - 3)
            }
            
            startAngle = endAngle
        }
        
        // Draw legend on the right side
        let legendX = rect.minX + rect.width * 0.75
        var legendY = rect.minY + 30
        
        // Draw legend title
        drawText("Legend", font: "Helvetica-Bold", size: 10, color: primaryColor, x: legendX, y: legendY)
        legendY += 20
        
        for (index, item) in data.enumerated() {
            // Draw color box
            ctx.setFillColor(chartColors[index % chartColors.count])
            ctx.fill(CGRect(x: legendX, y: legendY, width: 14, height: 14))
            ctx.setStrokeColor(borderColor)
            ctx.setLineWidth(0.5)
            ctx.stroke(CGRect(x: legendX, y: legendY, width: 14, height: 14))
            
            // Draw label with percentage
            let percentage = (item.value / totalValue) * 100
            let labelText = "\(item.label) (\(String(format: "%.0f", percentage))%)"
            drawText(labelText, font: "Helvetica", size: 8, color: textColor, x: legendX + 20, y: legendY + 3)
            
            legendY += 22
        }
    }
    
    // MARK: - Chart Helper Methods
    
    /// Draw Y-axis scale labels and grid lines
    private func drawYAxisScale(chartArea: CGRect, minValue: Double = 0.0, maxValue: Double, steps: Int = 5) {
        guard let ctx = context else { return }
        
        let valueRange = maxValue - minValue
        let stepValue = valueRange / Double(steps)
        
        for i in 0...steps {
            let value = minValue + Double(i) * stepValue
            let normalizedValue = (value - minValue) / max(valueRange, 0.001)
            let y = chartArea.minY + normalizedValue * chartArea.height
            
            // Draw grid line
            ctx.setStrokeColor(gridColor)
            ctx.setLineWidth(0.5)
            ctx.setLineDash(phase: 0, lengths: [2, 2])
            ctx.move(to: CGPoint(x: chartArea.minX, y: y))
            ctx.addLine(to: CGPoint(x: chartArea.maxX, y: y))
            ctx.strokePath()
            ctx.setLineDash(phase: 0, lengths: [])
            
            // Draw Y-axis label
            let labelText = formatAxisValue(value)
            let labelWidth = calculateTextWidth(labelText, font: "Helvetica", size: 7)
            drawText(labelText, font: "Helvetica", size: 7, color: CGColor(gray: 0.5, alpha: 1.0), x: chartArea.minX - labelWidth - 5, y: y - 3)
        }
    }
    
    /// Format axis value for display
    private func formatAxisValue(_ value: Double) -> String {
        if abs(value) >= 1000 {
            return String(format: "%.0fK", value / 1000)
        } else if abs(value) >= 100 {
            return String(format: "%.0f", value)
        } else if abs(value) >= 10 {
            return String(format: "%.1f", value)
        } else {
            return String(format: "%.2f", value)
        }
    }
    
    // MARK: - Disclaimer
    
    /// Draw disclaimer box
    private func drawDisclaimer(_ text: String) {
        guard let ctx = context else { return }
        
        ensureSpaceFor(height: 100)
        
        // Calculate text height
        let textHeight = calculateTextHeight(text, font: "Helvetica", size: 9, maxWidth: pageWidth - (2 * margin) - 20)
        let boxHeight = max(60, textHeight + 30)
        
        // Draw background
        let boxRect = CGRect(x: margin, y: currentY - boxHeight, width: pageWidth - (2 * margin), height: boxHeight)
        ctx.setFillColor(warningBg)
        ctx.fill(boxRect)
        
        // Draw border
        ctx.setStrokeColor(warningBorder)
        ctx.setLineWidth(1)
        ctx.stroke(boxRect)
        
        // Draw text
        _ = drawWrappedText(text, font: "Helvetica", size: 9, color: textColor, x: margin + 10, y: currentY - 20, maxWidth: pageWidth - (2 * margin) - 20)
        
        currentY -= boxHeight + 10
    }
    
    // MARK: - Text Drawing
    
    /// Draw text at specific position
    private func drawText(_ text: String, font: String, size: CGFloat, color: CGColor, x: CGFloat, y: CGFloat) {
        guard let ctx = context else { return }
        
        ctx.setFillColor(color)
        
        let fontRef = CTFontCreateWithName(font as CFString, size, nil)
        let attributes: [CFString: Any] = [
            kCTFontAttributeName: fontRef,
            kCTForegroundColorAttributeName: color
        ]
        
        let attributedString = NSAttributedString(string: text, attributes: attributes as [NSAttributedString.Key: Any])
        let line = CTLineCreateWithAttributedString(attributedString)
        
        ctx.textPosition = CGPoint(x: x, y: y)
        CTLineDraw(line, ctx)
    }
    
    /// Calculate text width
    private func calculateTextWidth(_ text: String, font: String, size: CGFloat) -> CGFloat {
        let fontRef = CTFontCreateWithName(font as CFString, size, nil)
        let attributes: [CFString: Any] = [
            kCTFontAttributeName: fontRef
        ]
        
        let attributedString = NSAttributedString(string: text, attributes: attributes as [NSAttributedString.Key: Any])
        let line = CTLineCreateWithAttributedString(attributedString)
        
        var ascent: CGFloat = 0
        var descent: CGFloat = 0
        let width = CTLineGetTypographicBounds(line, &ascent, &descent, nil)
        
        return width
    }
    
    /// Calculate the height needed for wrapped text
    private func calculateTextHeight(_ text: String, font: String, size: CGFloat, maxWidth: CGFloat) -> CGFloat {
        let fontRef = CTFontCreateWithName(font as CFString, size, nil)
        let attributes: [CFString: Any] = [
            kCTFontAttributeName: fontRef
        ]
        
        let attributedString = NSAttributedString(string: text, attributes: attributes as [NSAttributedString.Key: Any])
        let framesetter = CTFramesetterCreateWithAttributedString(attributedString)
        
        let suggestedSize = CTFramesetterSuggestFrameSizeWithConstraints(
            framesetter,
            CFRangeMake(0, 0),
            nil,
            CGSize(width: maxWidth, height: CGFloat.greatestFiniteMagnitude),
            nil
        )
        
        return suggestedSize.height
    }
    
    /// Draw wrapped text and return actual height used
    private func drawWrappedText(_ text: String, font: String, size: CGFloat, color: CGColor, x: CGFloat, y: CGFloat, maxWidth: CGFloat) -> CGFloat {
        guard let ctx = context else { return 0 }
        
        ctx.setFillColor(color)
        
        let fontRef = CTFontCreateWithName(font as CFString, size, nil)
        let attributes: [CFString: Any] = [
            kCTFontAttributeName: fontRef,
            kCTForegroundColorAttributeName: color
        ]
        
        let attributedString = NSAttributedString(string: text, attributes: attributes as [NSAttributedString.Key: Any])
        let framesetter = CTFramesetterCreateWithAttributedString(attributedString)
        
        // Calculate the height needed
        let suggestedSize = CTFramesetterSuggestFrameSizeWithConstraints(
            framesetter,
            CFRangeMake(0, 0),
            nil,
            CGSize(width: maxWidth, height: CGFloat.greatestFiniteMagnitude),
            nil
        )
        
        let textHeight = suggestedSize.height
        
        // Create path for text (note: CoreText draws from bottom-left)
        let path = CGPath(rect: CGRect(x: x, y: y - textHeight, width: maxWidth, height: textHeight), transform: nil)
        let frame = CTFramesetterCreateFrame(framesetter, CFRangeMake(0, 0), path, nil)
        
        CTFrameDraw(frame, ctx)
        
        return textHeight
    }
    
    // MARK: - Page Management
    
    /// Ensure there's enough space on current page, create new page if needed
    private func ensureSpaceFor(height: CGFloat) {
        guard let ctx = context else { return }
        
        if currentY - height < margin + 50 {
            // End current page
            ctx.endPDFPage()
            
            // Begin new page
            ctx.beginPDFPage(nil)
            currentY = pageHeight - margin
            currentPage += 1
        }
    }
    
    // MARK: - File Operations
    
    /// Save PDF to file
    private func savePDF(to filename: String) {
        let fileURL = URL(fileURLWithPath: filename)
        
        do {
            try (pdfData as Data).write(to: fileURL)
            print("✓ PDF generated successfully: \(fileURL.path)")
        } catch {
            print("✗ Failed to save PDF: \(error)")
        }
    }
}

// MARK: - Data Models

struct PDFContent {
    var executiveSummary: String?
    var sections: [PDFSection]
    var disclaimer: String?
}

struct PDFSection {
    var title: String
    var paragraphs: [String]
    var keyFindings: [String]?
    var table: PDFTable?
    var chart: PDFChart?
}

struct PDFTable {
    var headers: [String]
    var rows: [[String]]
}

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

// MARK: - New Example: Financial Performance Report

func createFinancialReport() {
    let generator = PDFGenerator()
    
    let content = PDFContent(
        executiveSummary: "This financial performance report analyzes the company's revenue growth, profitability metrics, and market position for fiscal year 2024. The company achieved record revenue of $125 million, representing a 28% year-over-year increase, driven by strong product adoption and expansion into new markets.",
        sections: [
            PDFSection(
                title: "1. Financial Overview",
                paragraphs: [
                    "The company delivered exceptional financial performance in 2024, exceeding all key performance indicators. Total revenue reached $125 million, a significant increase from $97.5 million in the previous year.",
                    "Gross margin improved to 68% from 62%, reflecting operational efficiencies and economies of scale. Operating margin expanded to 24%, demonstrating strong cost management and pricing power."
                ]
            ),
            PDFSection(
                title: "2. Revenue Breakdown",
                paragraphs: [
                    "Revenue growth was driven by strong performance across all product lines. Enterprise solutions led growth with 35% increase, while consumer products showed steady 18% growth. Services revenue grew 42% due to increased adoption of premium support packages."
                ],
                table: PDFTable(
                    headers: ["Segment", "2023 Revenue", "2024 Revenue", "Growth"],
                    rows: [
                        ["Enterprise", "$45.2M", "$61.0M", "35%"],
                        ["Consumer", "$32.8M", "$38.7M", "18%"],
                        ["Services", "$19.5M", "$25.3M", "42%"]
                    ]
                ),
                chart: PDFChart(
                    title: "Revenue by Segment (2024)",
                    type: .pie(data: [
                        ChartDataPoint(label: "Enterprise", value: 61.0),
                        ChartDataPoint(label: "Consumer", value: 38.7),
                        ChartDataPoint(label: "Services", value: 25.3)
                    ])
                )
            ),
            PDFSection(
                title: "3. Growth Metrics",
                paragraphs: [
                    "The company demonstrated strong growth across multiple metrics. Customer acquisition increased by 45%, while customer retention improved to 94%. Average revenue per user grew 22% through upselling and cross-selling initiatives."
                ],
                keyFindings: [
                    "Total revenue grew 28% year-over-year to $125 million",
                    "Gross margin improved 6 percentage points to 68%",
                    "Operating margin expanded to 24%",
                    "Customer base grew 45% with 94% retention rate",
                    "Services revenue showed strongest growth at 42%"
                ],
                chart: PDFChart(
                    title: "Key Growth Metrics (%)",
                    type: .bar(data: [
                        ChartDataPoint(label: "Revenue", value: 28),
                        ChartDataPoint(label: "Customers", value: 45),
                        ChartDataPoint(label: "ARPU", value: 22),
                        ChartDataPoint(label: "Retention", value: 94)
                    ])
                )
            ),
            PDFSection(
                title: "4. Profitability Analysis",
                paragraphs: [
                    "Profitability metrics showed significant improvement across the board. Net income reached $30 million, up from $18.5 million in 2023. EBITDA margin improved to 32%, reflecting strong operational leverage and efficient capital allocation."
                ]
            ),
            PDFSection(
                title: "5. Market Position",
                paragraphs: [
                    "The company strengthened its market position, increasing market share from 12% to 15% in the enterprise segment. Brand awareness improved by 30% according to independent surveys, and customer satisfaction scores reached an all-time high of 4.7 out of 5."
                ],
                chart: PDFChart(
                    title: "Market Share Trend (2022-2024)",
                    type: .line(data: [
                        ChartDataPoint(label: "2022", value: 9.0),
                        ChartDataPoint(label: "2023", value: 12.0),
                        ChartDataPoint(label: "2024", value: 15.0)
                    ])
                )
            ),
            PDFSection(
                title: "6. Strategic Outlook",
                paragraphs: [
                    "Looking ahead to 2025, the company is well-positioned for continued growth. Strategic priorities include expanding into international markets, launching new product lines, and investing in research and development to maintain competitive advantage."
                ]
            )
        ],
        disclaimer: "Disclaimer: This financial report contains forward-looking statements that involve risks and uncertainties. Actual results may differ materially from those projected. This document does not constitute investment advice."
    )
    
    generator.generateWhitePaper(
        title: "Financial Performance Report 2024",
        author: "Finance Department",
        content: content,
        outputFilename: "financial_report_2024.pdf"
    )
}

// Run the example
createFinancialReport()
