#!/bin/bash

# HTML to PDF Conversion Script
# This script demonstrates how to convert HTML documents to PDF using various tools

echo "HTML to PDF Conversion Options"
echo "==============================="
echo ""

# Check if wkhtmltopdf is installed
if command -v wkhtmltopdf &> /dev/null; then
    echo "✓ wkhtmltopdf is installed"
    echo ""
    echo "Converting HTML to PDF using wkhtmltopdf..."
    wkhtmltopdf financial_report.html financial_report_html.pdf
    echo "✓ PDF generated: financial_report_html.pdf"
else
    echo "✗ wkhtmltopdf is not installed"
    echo ""
    echo "To install wkhtmltopdf:"
    echo "  macOS: brew install wkhtmltopdf"
    echo "  Ubuntu: sudo apt-get install wkhtmltopdf"
    echo "  Windows: Download from https://wkhtmltopdf.org/downloads.html"
fi

echo ""
echo "Alternative Options:"
echo "===================="
echo ""
echo "1. Using Chrome/Chromium headless:"
echo "   /Applications/Google\\ Chrome.app/Contents/MacOS/Google\\ Chrome --headless --disable-gpu --print-to-pdf=financial_report_chrome.pdf financial_report.html"
echo ""
echo "2. Using Python with pdfkit:"
echo "   pip install pdfkit"
echo "   python -c \"import pdfkit; pdfkit.from_file('financial_report.html', 'financial_report_python.pdf')\""
echo ""
echo "3. Using Python with WeasyPrint:"
echo "   pip install weasyprint"
echo "   python -c \"from weasyprint import HTML; HTML('financial_report.html').write_pdf('financial_report_weasyprint.pdf')\""
echo ""
echo "4. Using pandoc:"
echo "   brew install pandoc"
echo "   pandoc financial_report.html -o financial_report_pandoc.pdf"
echo ""
echo "5. Using Node.js with puppeteer:"
echo "   npm install puppeteer"
echo "   node convert.js"
echo ""
echo "View the HTML file in your browser:"
echo "   open financial_report.html"
