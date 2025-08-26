# Assets Directory

This directory contains static assets for the Vanguard Logistics website.

## Contents

- **Images**: Company logos, hero images, service icons
- **Documents**: PDF files, brochures, technical documents
- **Icons**: Custom icons and graphics

## Usage

Assets in this directory can be referenced in your Angular components using relative paths:

```typescript
// In component template
<img src="assets/images/logo.png" alt="Vanguard Logistics">

// In component styles
.logo {
  background-image: url('/assets/images/hero-bg.jpg');
}
```

## File Organization

- `/images/` - Image files (PNG, JPG, SVG)
- `/documents/` - PDF and document files
- `/icons/` - Icon files (SVG, ICO)
