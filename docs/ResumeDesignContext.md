# SamResumeDesignSpec.md
## Resume Document Generation Specification

**Purpose:** Given plain-text resume content, generate a formatted .docx and .pdf that exactly matches the approved design. This spec is content-agnostic — it defines HOW to render, not WHAT to render.

---

## 1. ENVIRONMENT SETUP

### 1.1 Required Packages
```bash
npm install -g docx
apt-get install -y fonts-montserrat
npm install @fontsource/quantico
pip install fonttools brotli --break-system-packages
```

### 1.2 Font Installation (Quantico)
Montserrat installs via apt. Quantico requires WOFF2→TTF conversion:
```bash
python3 -c "
from fontTools.ttLib import TTFont
src = 'node_modules/@fontsource/quantico/files/'
dst = '/usr/share/fonts/truetype/'
for woff, ttf in {
    'quantico-latin-400-normal.woff2': 'Quantico-Regular.ttf',
    'quantico-latin-700-normal.woff2': 'Quantico-Bold.ttf',
    'quantico-latin-400-italic.woff2': 'Quantico-Italic.ttf',
    'quantico-latin-700-italic.woff2': 'Quantico-BoldItalic.ttf',
}.items():
    f = TTFont(src + woff); f.flavor = None; f.save(dst + ttf)
"
fc-cache -f
```

### 1.3 PDF Conversion
```bash
# Use the skill helper for LibreOffice conversion
python /mnt/skills/public/docx/scripts/office/soffice.py --headless --convert-to pdf output.docx
```

### 1.4 Required docx-js Imports
```javascript
const {
  Document, Packer, Paragraph, TextRun, AlignmentType,
  LevelFormat, BorderStyle, TabStopType
} = require("docx");
```

### 1.5 Bullet Numbering Configuration
The Document constructor must include this `numbering` config for bullet points to render. Without it, `numbering: { reference: "bullets", level: 0 }` on bullet paragraphs will fail silently.
```javascript
const doc = new Document({
  numbering: {
    config: [{
      reference: "bullets",
      levels: [{
        level: 0,
        format: LevelFormat.BULLET,
        text: "\u2022",
        alignment: AlignmentType.LEFT,
        style: { paragraph: { indent: { left: 360, hanging: 180 } } }
      }]
    }]
  },
  sections: [{ /* ... */ }]
});
```

### 1.6 Right-Aligned Tab Pattern
All two-column lines (Org+Location, Title+Dates, Education, Certs) use a RIGHT tab stop — NOT alignment. The pattern is:
```javascript
new Paragraph({
  tabStops: [{ type: TabStopType.RIGHT, position: 10080 }],
  children: [
    new TextRun({ text: "LEFT CONTENT", /* left styling */ }),
    new TextRun({ text: "\t" }),  // TAB CHARACTER pushes next run to right margin
    new TextRun({ text: "RIGHT CONTENT", /* right styling */ })
  ]
})
```
This applies to elements: 5.7, 5.8, 5.11, 5.12, 5.13.

---

## 2. PAGE LAYOUT

| Property       | Value       | DXA    |
|----------------|-------------|--------|
| Paper          | US Letter   | 12240 × 15840 |
| All Margins    | 0.5 in      | 720    |
| Content Width  | 7.0 in      | 10080  |
| Right Tab Stop | 7.0 in      | 10080  |
| Target Length  | 2 pages     | —      |

---

## 3. FONTS

Only two font families are used:

| Token | Font Name          | Weight    | docx-js Usage |
|-------|--------------------|-----------|---------------|
| `MB`  | Montserrat         | Bold      | `font: "Montserrat", bold: true` |
| `MM`  | Montserrat Medium  | Medium    | `font: "Montserrat Medium"` |
| `MR`  | Montserrat         | Regular   | `font: "Montserrat"` |
| `QB`  | Quantico           | Bold      | `font: "Quantico", bold: true` |
| `QR`  | Quantico           | Regular   | `font: "Quantico"` |

---

## 4. COLORS

| Token       | Hex       | Usage |
|-------------|-----------|-------|
| `DARK`      | `#1A1A1A` | Primary text color |
| `ACCENT`    | `#2B579A` | Section headers, title, underline borders, skill comma separators |
| `GRAY`      | `#555555` | Dates, job summaries |
| `DARK_GRAY` | `#333333` | Organization names, institution names, skill terms |

---

## 5. ELEMENT SPECIFICATIONS

Each element below maps to a generic content type. When rendering, substitute actual content from the plain-text source.

### 5.1 — Full Name
- **Content:** Person's name, UPPERCASE
- **Font:** MB (Montserrat Bold)
- **Size:** 14pt (28 half-points)
- **Color:** DARK
- **Alignment:** Center
- **Spacing:** before: 0, after: 0

### 5.2 — Professional Title
- **Content:** One-line title/headline
- **Font:** QB (Quantico Bold)
- **Size:** 11pt (22 half-points)
- **Color:** ACCENT
- **Alignment:** Center
- **Spacing:** before: 20, after: 20

### 5.3 — Contact Line
- **Content:** Location | Phone | Email | Portfolio URL or Credentials
- **Font:** MM (Montserrat Medium)
- **Size:** 9.5pt (19 half-points)
- **Color:** GRAY
- **Alignment:** Center
- **Spacing:** before: 0, after: 60
- **Border:** Bottom — `BorderStyle.SINGLE`, size: 1, color: ACCENT

### 5.4 — Professional Summary
- **Content:** 2–3 sentence paragraph describing experience
- **Font:** MM (Montserrat Medium)
- **Size:** 9.5pt (19 half-points)
- **Color:** DARK
- **Alignment:** Left
- **Spacing:** before: 40, after: 40

### 5.5 — Section Header
- **Content:** Section title, UPPERCASE (e.g., TECHNICAL SKILLS, PROFESSIONAL EXPERIENCE, EDUCATION, CERTIFICATIONS)
- **Font:** MB (Montserrat Bold)
- **Size:** 11pt (22 half-points)
- **Color:** ACCENT
- **Alignment:** Left
- **Spacing:** before: 200, after: 60
- **Border:** Bottom — `BorderStyle.SINGLE`, size: 1, color: ACCENT

### 5.6 — Skill Line
- **Layout:** Simple left-flow. Label text immediately followed by colon-space, then individual skills separated by blue commas. All on one line.
- **DO NOT** use tab alignment — variable label widths create uneven gaps.
- **Category Label:**
  - Font: MB (Montserrat Bold)
  - Size: 9.5pt (19 half-points)
  - Color: DARK (#1A1A1A)
- **Individual Skill Terms:**
  - Font: QR (Quantico Regular)
  - Size: 9.5pt (19 half-points)
  - Color: DARK_GRAY (#333333)
- **Comma Separators:**
  - Font: QR (Quantico Regular)
  - Size: 9.5pt (19 half-points)
  - Color: ACCENT (#2B579A)
- **Spacing:** before: 14, after: 14
- **Note:** Skills must be passed as an array, not a single string. Each skill gets its own TextRun so commas can be colored independently.

### 5.7 — Job Entry: Organization + Location
- **Organization Name (left):**
  - Font: MB (Montserrat Bold)
  - Size: 10pt (20 half-points)
  - Color: DARK_GRAY
- **Location (right-aligned via tab pattern — see 1.6):**
  - Font: MM (Montserrat Medium)
  - Size: 9.5pt (19 half-points)
  - Color: DARK ← Black, NOT gray. Distinguishes from dates.
- **Spacing:** before: 140, after: 0
- **keepNext:** true (prevents widow headers at page bottom)

### 5.8 — Job Entry: Role Title + Dates
- **Role Title (left):**
  - Font: QB (Quantico Bold)
  - Size: 10pt (20 half-points)
  - Color: DARK
- **Dates (right-aligned via tab pattern — see 1.6):**
  - Font: QR (Quantico Regular)
  - Size: 9.5pt (19 half-points)
  - Color: GRAY
  - Format: `MON.YYYY \u2013 MON.YYYY` (abbreviated month, period, 4-digit year, en-dash separator). Current roles use `MON.YYYY \u2013 PRESENT`.
- **Spacing:** before: 0, after: 20
- **keepNext:** true (prevents widow headers at page bottom)

### 5.9 — Job Summary / Headline
- **Content:** 1–2 line description of the role
- **Font:** MM (Montserrat Medium)
- **Size:** 9.5pt (19 half-points)
- **Color:** GRAY
- **Spacing:** before: 20, after: 40

### 5.10 — Bullet Point
- **Content:** Achievement or responsibility
- **Font:** MR (Montserrat Regular)
- **Size:** 9.5pt (19 half-points)
- **Color:** DARK
- **Spacing:** before: 14, after: 14
- **Bullet:** Use `LevelFormat.BULLET` with text `"\u2022"` — NEVER use manual unicode bullets
- **Indent:** left: 360, hanging: 180

### 5.11 — Education: Institution + Location
- **Institution Name (left):**
  - Font: MB (Montserrat Bold)
  - Size: 9.5pt (19 half-points)
  - Color: DARK_GRAY
- **Location (right-aligned via tab pattern — see 1.6):**
  - Font: MM (Montserrat Medium)
  - Size: 9.5pt (19 half-points)
  - Color: DARK
- **Spacing:** before: 40, after: 0

### 5.12 — Education: Degree + Date
- **Degree (left):**
  - Font: QB (Quantico Bold)
  - Size: 9.5pt (19 half-points)
  - Color: DARK
- **Date (right-aligned via tab pattern — see 1.6):**
  - Font: MM (Montserrat Medium)
  - Size: 9.5pt (19 half-points)
  - Color: GRAY
- **Spacing:** before: 0, after: 10

### 5.13 — Certification: Provider + Date (Line 1)
- **Provider Name (left):**
  - Font: MB (Montserrat Bold)
  - Size: 9.5pt (19 half-points)
  - Color: DARK_GRAY
- **Date (right-aligned via tab pattern — see 1.6):**
  - Font: MM (Montserrat Medium)
  - Size: 9.5pt (19 half-points)
  - Color: GRAY
- **Spacing:** before: 40, after: 0

### 5.14 — Certification: Name (Line 2)
- **Certification Name:**
  - Font: QB (Quantico Bold)
  - Size: 9.5pt (19 half-points)
  - Color: DARK
- **Spacing:** before: 0, after: 10

---

## 6. DOCUMENT STRUCTURE ORDER

Render elements in this exact sequence. Repeat grouped elements as needed per the source content.

```
5.1  Full Name
5.2  Professional Title
5.3  Contact Line (with blue underline)
5.4  Professional Summary

5.5  Section Header → "TECHNICAL SKILLS"
     5.6  Skill Line (repeat per category)

5.5  Section Header → "PROFESSIONAL EXPERIENCE"
     For each job (most recent first):
       5.7   Organization + Location
       5.8   Role Title + Dates
       5.9   Job Summary
       5.10  Bullet Points (repeat per bullet)

5.5  Section Header → "EDUCATION"
     For each institution:
       5.11  Institution + Location
       5.12  Degree + Date

5.5  Section Header → "CERTIFICATIONS"
     For each certification:
       5.13  Provider + Date
       5.14  Certification Name
```

---

## 7. TYPOGRAPHY RULES

### 7.0 Formatting Conventions
- **Organization names:** UPPERCASE in the content (e.g., "GENESYS WORKS", "HNI CORPORATION")
- **Section headers:** UPPERCASE (e.g., "TECHNICAL SKILLS", "PROFESSIONAL EXPERIENCE")
- **Date format:** `MON.YYYY` — 3-letter abbreviated month, period, 4-digit year (e.g., "NOV.2025")
- **Date ranges:** Use en-dash `\u2013` as separator (e.g., "DEC.2024 \u2013 OCT.2025", "NOV.2025 \u2013 PRESENT")
- **Pipe separators:** Contact line items separated by ` | ` (space-pipe-space)

### 7.1 Orphan Prevention
No bullet or paragraph should produce a final line with fewer than 3 words. If it does, trim 1–2 words to pull the orphan back, or add 2–3 words to make the final line substantial (≥50% line width).

### 7.2 Line Balance
- Skill lines must not wrap to a second line. If they do, trim the values list.
- Job summaries: 1–2 lines max.
- Professional summary: fill lines evenly, no single-word final line.

### 7.3 Anti-Patterns
- **DO NOT** use tab alignment for skill lines (variable label widths create ugly gaps)
- **DO NOT** use tables for layout
- **DO NOT** use manual unicode bullet characters (use LevelFormat.BULLET)
- **DO NOT** use `\n` for line breaks (use separate Paragraph elements)
- **DO NOT** default to A4 paper (always set US Letter explicitly)

### 7.4 Widow/Orphan Prevention
- Job header paragraphs (Organization + Location, Role Title + Dates) must have `keepNext: true` to prevent headers from appearing at the bottom of a page without their content.
- If a job header would be the last element on a page, it should push to the next page entirely.

---

## 8. VISUAL HIERARCHY (Quick Reference)

```
 #  Element          Font                    Size    Color
 1  Full Name        Montserrat Bold         14pt    DARK
 2  Section Headers  Montserrat Bold         11pt    ACCENT + underline
 3  Prof. Title      Quantico Bold           11pt    ACCENT
 4  Org Names        Montserrat Bold         10pt    DARK_GRAY
 5  Role Titles      Quantico Bold           10pt    DARK
 6  Skill Categories Montserrat Bold         9.5pt   DARK
 7  Contact Line     Montserrat Medium       9.5pt   GRAY
 8  Summary          Montserrat Medium       9.5pt   DARK
 9  Skill Terms      Quantico Regular        9.5pt   DARK_GRAY
10  Skill Commas     Quantico Regular        9.5pt   ACCENT
11  Job Summary      Montserrat Medium       9.5pt   GRAY
12  Locations        Montserrat Medium       9.5pt   DARK (not gray)
13  Dates            Quantico Regular        9.5pt   GRAY
14  Bullets          Montserrat Regular      9.5pt   DARK
```

---

## 9. VALIDATION & OUTPUT

```bash
# 1. Generate .docx
node generate-resume.js

# 2. Validate
python /mnt/skills/public/docx/scripts/office/validate.py output.docx

# 3. Convert to PDF
python /mnt/skills/public/docx/scripts/office/soffice.py --headless --convert-to pdf output.docx

# 4. Preview (optional)
pdftoppm -jpeg -r 200 output.pdf preview-page
```

Always validate before converting. If validation fails, fix and regenerate.

---

*SamResumeDesignSpec v1.1 — Content-agnostic resume formatting blueprint. Audit-verified against Grand Resume output.*
