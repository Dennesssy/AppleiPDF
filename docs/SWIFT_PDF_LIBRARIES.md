# Swift PDF Libraries on GitHub

A comprehensive list of Swift PDF generation libraries available on GitHub.

## Popular Swift PDF Libraries

### 1. TPPDF (techprimate/TPPDF)
**GitHub:** https://github.com/techprimate/TPPDF
**Stars:** 1.5K+
**License:** MIT

**Features:**
- Pure Swift PDF generator
- Easy-to-use API
- Supports tables, images, text formatting
- Custom page sizes and margins
- Header and footer support
- Multi-page documents

**Example:**
```swift
let document = PDFDocument(format: .a4)
document.add(text: "Hello World")
document.generatePDF(url: outputURL)
```

**Pros:**
- Pure Swift, no dependencies
- Well-documented
- Active development
- Easy to use

**Cons:**
- Limited chart support
- Basic styling options

---

### 2. PSPDFKit (PSPDFKit/PSPDFKit)
**GitHub:** https://github.com/PSPDFKit/PSPDFKit
**Stars:** 5K+
**License:** Commercial (not free)

**Features:**
- Enterprise-grade PDF SDK
- Annotation support
- Form filling
- Digital signatures
- Text extraction
- PDF manipulation
- Cross-platform (iOS, Android, Web)

**Example:**
```swift
let document = PSPDFDocument(url: fileURL)
let pdfView = PSPDFView(document: document)
```

**Pros:**
- Most feature-rich
- Excellent documentation
- Professional support
- Cross-platform

**Cons:**
- Commercial license (expensive)
- Overkill for simple PDF generation

---

### 3. SwiftyHaru (gabriel/SwiftyHaru)
**GitHub:** https://github.com/gabriel/SwiftyHaru
**Stars:** 200+
**License:** MIT

**Features:**
- Swift wrapper around libharu
- Lightweight PDF generation
- Text, images, shapes
- Multiple pages
- Custom fonts

**Example:**
```swift
let pdf = SwiftyHaru()
pdf.addPage()
pdf.addText("Hello", x: 50, y: 700)
pdf.save(to: "output.pdf")
```

**Pros:**
- Lightweight
- Fast performance
- Simple API

**Cons:**
- Requires libharu installation
- Limited features compared to others
- Less active development

---

### 4. PDFKit (Apple Framework)
**GitHub:** N/A (Built into iOS/macOS)
**License:** Apple Proprietary

**Features:**
- Native Apple framework
- PDF viewing and manipulation
- Annotation support
- Text extraction
- Page manipulation
- Form filling

**Example:**
```swift
import PDFKit

let document = PDFDocument(url: fileURL)
let page = document.page(at: 0)
```

**Pros:**
- Built into iOS/macOS
- No external dependencies
- Well-integrated with Apple ecosystem
- Excellent performance

**Cons:**
- iOS/macOS only
- Limited PDF creation capabilities
- Primarily for viewing, not creating

---

### 5. CoreGraphics (Apple Framework)
**GitHub:** N/A (Built into iOS/macOS)
**License:** Apple Proprietary

**Features:**
- Low-level graphics framework
- PDF context creation
- Custom drawing
- Text rendering
- Image handling

**Example:**
```swift
import CoreGraphics

let context = CGContext(consumer: consumer, mediaBox: &mediaBox, nil)
context.beginPDFPage(nil)
// Draw content
context.endPDFPage()
```

**Pros:**
- Maximum control
- No dependencies
- Native performance
- Unlimited customization

**Cons:**
- Steep learning curve
- Verbose code
- Requires manual calculations
- iOS/macOS only

---

### 6. Aspose.PDF for Swift (aspose-pdf/Aspose.PDF-for-Swift)
**GitHub:** https://github.com/aspose-pdf/Aspose.PDF-for-Swift
**Stars:** 100+
**License:** Commercial

**Features:**
- Comprehensive PDF manipulation
- Text extraction
- Form filling
- Conversion (HTML to PDF, etc.)
- Encryption
- Digital signatures

**Example:**
```swift
let pdfDocument = Document()
let page = pdfDocument.Pages.Add()
page.Paragraphs.Add("Hello World")
pdfDocument.Save("output.pdf")
```

**Pros:**
- Feature-rich
- Good documentation
- Cross-platform

**Cons:**
- Commercial license
- Expensive for small projects

---

### 7. PDFGenerator (swhitty/PDFGenerator)
**GitHub:** https://github.com/swhitty/PDFGenerator
**Stars:** 50+
**License:** MIT

**Features:**
- Simple PDF generation
- Text and images
- Basic formatting
- Multi-page support

**Example:**
```swift
let generator = PDFGenerator()
generator.addText("Hello World")
generator.save("output.pdf")
```

**Pros:**
- Simple API
- Lightweight
- MIT license

**Cons:**
- Limited features
- Not actively maintained
- Basic styling only

---

### 8. Swift-PDF (kitasuke/Swift-PDF)
**GitHub:** https://github.com/kitasuke/Swift-PDF
**Stars:** 30+
**License:** MIT

**Features:**
- PDF generation from HTML
- CSS support
- Images and tables
- Custom fonts

**Example:**
```swift
let pdf = SwiftPDF(html: htmlString)
pdf.save("output.pdf")
```

**Pros:**
- HTML to PDF conversion
- CSS styling support
- Easy for web developers

**Cons:**
- Requires HTML/CSS knowledge
- Limited control over PDF structure

---

### 9. PDFWriter (kylebshrout/PDFWriter)
**GitHub:** https://github.com/kylebshrout/PDFWriter
**Stars:** 20+
**License:** MIT

**Features:**
- Simple PDF writing
- Text and shapes
- Basic formatting
- Multi-page documents

**Example:**
```swift
let writer = PDFWriter()
writer.addPage()
writer.addText("Hello", at: CGPoint(x: 50, y: 700))
writer.write(to: "output.pdf")
```

**Pros:**
- Simple API
- Lightweight
- MIT license

**Cons:**
- Very basic features
- Not actively maintained
- Limited documentation

---

### 10. InvoiceKit (evermeer/InvoiceKit)
**GitHub:** https://github.com/evermeer/InvoiceKit
**Stars:** 500+
**License:** MIT

**Features:**
- Invoice generation
- PDF export
- Table support
- Custom styling
- Multi-page support

**Example:**
```swift
let invoice = Invoice()
invoice.addItem(name: "Service", price: 100)
invoice.generatePDF(url: outputURL)
```

**Pros:**
- Specialized for invoices
- Good table support
- Clean API

**Cons:**
- Invoice-specific
- Limited to invoice use cases

---

## Comparison Table

| Library | Stars | License | Charts | Tables | Images | Complexity |
|---------|-------|----------|--------|--------|--------|------------|
| TPPDF | 1.5K+ | MIT | Limited | Yes | Yes | Low |
| PSPDFKit | 5K+ | Commercial | No | Yes | Yes | High |
| SwiftyHaru | 200+ | MIT | No | Yes | Yes | Low |
| PDFKit | N/A | Apple | No | No | Yes | Medium |
| CoreGraphics | N/A | Apple | Manual | Manual | Yes | Very High |
| Aspose.PDF | 100+ | Commercial | No | Yes | Yes | Medium |
| PDFGenerator | 50+ | MIT | No | No | Yes | Very Low |
| Swift-PDF | 30+ | MIT | No | Yes | Yes | Low |
| PDFWriter | 20+ | MIT | No | No | Yes | Very Low |
| InvoiceKit | 500+ | MIT | No | Yes | Yes | Low |

## Recommendations

### For Simple PDF Generation
- **TPPDF** - Best balance of features and ease of use
- **SwiftyHaru** - Lightweight and fast

### For Professional/Enterprise Use
- **PSPDFKit** - Most feature-rich (but expensive)
- **Aspose.PDF** - Good alternative to PSPDFKit

### For Maximum Control
- **CoreGraphics** - Native framework, unlimited customization
- **PDFKit** - For iOS/macOS apps

### For Specific Use Cases
- **InvoiceKit** - For invoices and receipts
- **Swift-PDF** - For HTML to PDF conversion

### For Learning/Prototyping
- **PDFGenerator** - Simple and educational
- **PDFWriter** - Basic PDF writing

## Our Implementation vs Existing Libraries

### What We Built
- Pure Swift using CoreGraphics
- Custom chart rendering (bar, line, pie)
- Professional document styling
- No external dependencies
- Full control over layout

### Advantages Over Existing Libraries
1. **Custom Charts** - Most libraries don't include chart rendering
2. **No Dependencies** - Pure Swift, no external libraries needed
3. **Full Control** - Complete customization of every element
4. **Learning Value** - Understanding of PDF internals

### Disadvantages
1. **Development Time** - More effort than using existing libraries
2. **Maintenance** - Need to maintain and update code
3. **Limited Features** - Fewer features than commercial SDKs

## Conclusion

For production use, **TPPDF** is the best free option for most use cases. For enterprise applications, **PSPDFKit** provides the most features. Our custom implementation is excellent for learning and for projects requiring complete control without dependencies.

## Links

- [TPPDF](https://github.com/techprimate/TPPDF)
- [PSPDFKit](https://github.com/PSPDFKit/PSPDFKit)
- [SwiftyHaru](https://github.com/gabriel/SwiftyHaru)
- [InvoiceKit](https://github.com/evermeer/InvoiceKit)
- [Aspose.PDF for Swift](https://github.com/aspose-pdf/Aspose.PDF-for-Swift)
