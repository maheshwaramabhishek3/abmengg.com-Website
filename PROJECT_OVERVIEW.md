# ABM Engineering Group Website: Project Overview

## Summary

This document is a historical overview of the original Vishwakarma ABM Engineering Group website at `abmengg.com`, a multi-page site built from plain HTML, CSS, and browser JavaScript. At the user's request, its backup copy was later removed after migration; only app-required images remain in `assets/gallery/originals/`. The custom-domain file is now `web/CNAME`.

## Structure and responsibilities

| File or directory | Purpose |
| --- | --- |
| `index.html` | Home page, service highlights, project totals, an automatically rotating hero carousel, and four image slideshows. |
| `about.html` | Founder profile, company story, mission, vision, and reasons to choose the company. |
| `services.html` | Architectural design, surveying, structural engineering, construction, and outsourced services. |
| `projects.html` | Residential, commercial, and industrial project categories, currently presented as generic descriptions rather than individual case studies. |
| `milestone.html` | Company timeline with achievements and work descriptions for 2021–2026. |
| `gallery.html` | Four categorized image galleries with a fullscreen modal, previous/next controls, and keyboard navigation. |
| `updates.html` | A manually maintained chronological archive of 219 Instagram post/reel embeds, dated from 2021 through 2026. It loads Instagram's embed script. |
| `career.html` | Application instructions and contact details; applicants are directed to apply by email. |
| `contact.html` | Company contact details, a Google Maps embed, and a contact form. |
| `common-header-footer.js` | Builds and injects the shared header, navigation, and footer into page placeholders. Also marks the current navigation link and opens Google Translate for language choices. |
| `common-styles.css` | Shared page background, typography, sections, image grids, slideshow, and responsive rules. |
| `images-data.js` | Shared image-path arrays for ABMC, ABMS, 3D elevation, and structural design work. The home page and gallery use these arrays. |
| `contact-popup.js` | Creates a floating contact widget with call, WhatsApp, email, and contact-page links. |
| `web/CNAME` | Custom-domain declaration retained for the Flutter web build: `abmengg.com`. |
| `.github/copilot-instructions.md` | Project-specific guidance for coding assistants. |
| `Images/` (legacy source) | Seven logos, founder/company images, and the site background; the original directory was removed after migration. |
| `Photos ABMC/`, `photos ABMS/`, `3D Elevation Designing/`, `Structural Designing/` (legacy source) | Original image categories; the 81 gallery-referenced originals were moved to `assets/gallery/originals/`, and the legacy directories were removed. |

At initial inventory, the five original image directories contained 121 files, about 280 MiB in total. The 81 images referenced by the shared arrays (about 119 MiB) were retained in the Flutter app; the remaining legacy image files were removed with the backup.

## How the site fits together

- Each page is a separate HTML document and links directly to other `.html` pages.
- Pages generally include the shared scripts and stylesheet, provide `header-placeholder` and `footer-placeholder` elements, then call `injectHeaderFooter(...)`.
- The homepage builds its carousels from the shared image arrays. The gallery builds its sections from the same arrays.
- The site relies on browser-side JavaScript and remote services rather than a site backend: examples include Google Maps, Google Fonts, Font Awesome's CDN, and Instagram embeds.
- The pages include viewport metadata and Open Graph/Twitter sharing metadata. Most page content and page-specific styling are embedded directly in the HTML.
- No package manifest, build configuration, test suite, or deployment workflow is present in the inspected repository files.

## Strengths

- **Simple to host and run:** Static HTML/CSS/JS can be served without a server runtime or dependency installation.
- **Clear visitor-facing content:** Separate pages cover company information, services, milestones, gallery, careers, and contact options.
- **Reusable shared elements:** The header/footer, contact widget, common styles, and categorized image arrays reduce some repetition across pages.
- **Substantial portfolio material:** The repository includes a sizeable, categorized collection of project images and a long social-update archive.
- **Responsive intent:** Shared and page-specific media queries adjust layouts for smaller screens.
- **Contact paths are visible:** Phone, email, WhatsApp, social links, and a map are provided in relevant places.
- **Sharing metadata is present:** Pages define Open Graph and Twitter card titles, descriptions, and images.

## Weaknesses and risks

- **Large media footprint:** The images total about 280 MiB, with most of the size in `photos ABMS/`. The gallery creates image elements for all 81 images in the shared arrays, which total about 119 MiB; the homepage also uses images in multiple rotating displays. A static scan also suggests that roughly 35 image files (about 150 MiB) have no page-code references; confirm whether these are archival before considering cleanup.
- **Third-party-heavy updates page:** `updates.html` contains 219 Instagram cards on one page, but only 218 distinct post URLs (one April 23, 2026 URL is duplicated). Rendering and availability depend on Instagram, and loading many embeds can make the page slow and expose visitors to third-party requests.
- **Contact form does not deliver messages:** The form in `contact.html` has no `action`, `method`, or JavaScript submit handler. As written, it does not send an email or submit to a service.
- **Broken gallery favicon reference:** `gallery.html` refers to `Images/graphical logo.png`, which is not present in the repository.
- **Hero controls and captions have bugs:** In `index.html`, clicking a carousel dot does not set the active slide index, so dot navigation cannot select the intended slide. The image list and caption list are also shuffled independently; captions can mismatch, although the caption overlay is currently hidden by CSS.
- **Contact widget may reset during startup:** `contact-popup.js` initializes on both `DOMContentLoaded` and `window.load`. The second initialization removes and rebuilds the widget, potentially resetting it if a visitor opens it before all page resources load.
- **Malformed page markup:** Static inspection found an unclosed container in `services.html`, an unclosed list in the 2026 milestone card, and an unclosed gallery grid in `updates.html`. Browsers recover from these errors, but the resulting nesting can be surprising and hard to maintain.
- **Maintenance relies on manual editing:** Much of the styling and markup is inline, the shared header/footer is a large HTML template inside JavaScript, and page setup is repeated. Some code is also stale or duplicated: `gallery.html` loads the shared-header script twice, the homepage includes the popup script and Font Awesome twice, the updates page loads Instagram's embed script twice, and `gallery.html` contains an image-rendering loop after a `return`.
- **Shared header has stale behavior:** Its mobile hamburger and current-page-label logic refer to elements that are no longer injected. The missing label also causes a console warning on page load.
- **Some shared resources are loaded unnecessarily:** Pages such as the contact and career pages include `images-data.js` even though they do not use the image arrays.
- **Mobile navigation is not collapsed:** The injected header has no hamburger element, and its hamburger CSS hides that control; its menu links instead wrap onto multiple rows.
- **Accessibility is limited for scripted controls:** Some interactive items are clickable spans or divs rather than buttons, and the gallery modal does not manage keyboard focus like a dialog.
- **JavaScript is needed for shared page chrome:** The header and footer, and the gallery content, are injected by JavaScript rather than present in each page's initial HTML.
- **Projects page is easy to miss:** `projects.html` exists and is recognized by the navigation script, but no link to it is included in the shared navigation.
- **Portfolio detail is uneven:** `projects.html` contains broad project-type descriptions rather than individual project examples, while more specific examples appear elsewhere in the timeline and gallery.
- **No standard verification setup is checked in:** There are no automated tests, lint rules, build checks, or deployment workflow in the inspected files.

## Review scope

This overview is based on the repository's HTML, CSS, JavaScript, custom-domain file, assistant guidance, and the inventory of image assets. The image files were inventoried by filename and size, not visually inspected. External services and the live site were not tested. A local-reference check found the gallery favicon path missing; the homepage's generated `${img}` template reference is dynamic and is not a missing file by itself.
