# ABM Engineering Group Flutter Rebuild

Progress checklist for rebuilding the existing static website as a Flutter Web app. Update this file as work is completed; do not mark a task complete until it has been verified.

## Agreed direction

- Flutter Web only for the first release.
- Develop and review locally, then replace the live site at `abmengg.com`.
- Prefer the current GitHub Pages hosting if it is feasible and appropriate for the business site.
- Keep GitHub Pages tentative; confirm policy suitability before any deployment, while continuing local Flutter work.
- Port all current pages and content, with a modern professional redesign that retains ABM's brand.
- New Flutter routes are acceptable; compare hosting and SEO options before choosing deployment details.
- Prefer clean Flutter URLs such as `/gallery`, rather than hash URLs.
- Use Flutter-only for public pages and accept best-effort SEO; validate indexing and social previews.
- Keep Google Translate links opening in a new tab.
- Keep all portfolio images. Display optimized versions in the gallery and load the original-resolution image in a fullscreen modal with previous/next controls.
- Keep Instagram updates lazy-loaded and manually maintained in a local JSON data file. No CMS or backend for now.
- Keep the current contact details and balanced calls to action. Contact form submission should open the visitor's email app.

## Progress

### 0. Preparation and source preservation

- [x] Create and switch to the `dev` branch.
- [x] Copy the existing site source and assets into `backupfolder/`.
- [x] Keep agent and MCP files outside the backup and untouched.
- [x] Remove the backed-up site files and image directories from the repository root, as requested.
- [x] Gather initial requirements for platform, pages, design, images, updates, contact, and deployment.
- [x] Verify that `backupfolder/` contains all selected source files and assets before implementation.

### 1. Hosting, routing, and SEO decisions

- [x] Compare GitHub Pages/static hosting and other Flutter Web hosting options for this project's needs.
- [x] Research route-refresh/fallback behavior, custom-domain setup, and HTTPS for candidate hosts.
- [x] Compare SEO and social-preview behavior for Flutter Web with the current static HTML site.
- [ ] Verify candidate pricing/quotas and confirm which DNS provider manages `abmengg.com`.
- [x] Choose the SEO posture: Flutter-only, with best-effort SEO and crawler/social-preview validation.
- [x] Record GitHub Pages as the preferred hosting option, subject to feasibility and policy review.
- [x] Select clean route URLs as the preference.
- [ ] Choose the hosting provider before building route-specific deployment assumptions.
- [x] Review official GitHub Pages policy language; note that applicability to this business site is unresolved.
- [x] Decide to keep GitHub Pages tentative and continue local development; do not deploy until policy suitability is confirmed.
- [ ] Confirm GitHub Pages policy suitability or select another host before deployment.
- [x] Prototype clean-route loading and refresh locally using static route-entry pages.
- [ ] Verify clean routes and HTTP status codes on a GitHub Pages preview; use a working fallback or revisit the host.
- [x] Define the public route map for Home, About, Services, Projects, Milestones, Gallery, Updates, Career, and Contact.
- [x] Add route titles, descriptions, canonical URLs, and Open Graph/Twitter metadata; keep initial static metadata in `web/index.html`.

#### Initial hosting and SEO comparison

Research checked on 2026-12-27; GitHub Pages and clean URLs are preferred, but final feasibility and route strategy remain to be verified.

| Option | Flutter route refreshes and custom domain | Fit for this rebuild |
| --- | --- | --- |
| GitHub Pages | Already used with the `abmengg.com` CNAME. It serves static build output, but clean Flutter routes need a fallback strategy such as a custom 404 workaround. | Least change to the current setup, but verify its commercial-use policy and route behavior before choosing it. |
| Cloudflare Pages | Automatically falls back to root `index.html` for SPA paths when there is no top-level `404.html`. Custom apex domains require the domain to be a Cloudflare zone with nameservers pointed to Cloudflare. | Strong static Flutter candidate if changing DNS nameservers is acceptable. |
| Netlify | Supports clean SPA routes with a `/*` to `/index.html` rewrite. | Straightforward route fallback; compare domain/DNS and pricing details before selection. |
| Firebase Hosting | Supports ordered rewrites/redirects in `firebase.json`; offers custom domains, SSL provisioning, and CDN delivery. | Works for static hosting and leaves a path to Firebase services if needs grow, but introduces Firebase project/configuration. |

Flutter's official Web FAQ says Flutter Web is geared toward app-like experiences and that its output is not aligned with search engines' indexing needs for static, text-rich sites. Hosting rewrites make routes load, but do not make Flutter-rendered page content equivalent to crawlable static HTML. Options to decide between:

1. **Flutter-only:** Keep every page in Flutter and accept best-effort SEO/social previews; set route titles and metadata and test major crawlers.
2. **Hybrid:** Keep crawlable HTML for important company/service pages and use Flutter for app-like gallery interactions. This improves document-style SEO but duplicates some content/maintenance.
3. **Dart-rendered static site:** Evaluate Jaspr for document-style pages, but note it is Dart and not Flutter UI.

**Selected SEO posture:** Flutter-only, as requested. This is best-effort SEO, not equivalent to crawlable static HTML; test route content and social previews before launch.

**Hosting preference and policy check:** GitHub Pages remains the user's preference if feasible. Its official policy says it is not intended as free hosting for online businesses or websites primarily directed at commercial transactions or SaaS. This site promotes engineering services and invites business inquiries, so applicability is uncertain and should be confirmed before relying on GitHub Pages. No definitive policy determination has been made. If unsuitable, compare Cloudflare Pages, Netlify, and Firebase Hosting.

**Route preference and prototype result:** Use clean URLs. Flutter's Path URL Strategy requires the host to serve `index.html` for app routes; Flutter's local dev server does this, but GitHub Pages has no general SPA rewrite setting. GitHub Pages supports a custom `404.html`, but that is an error page, not a successful rewrite. A disposable Flutter 3.47.9 + `go_router` probe used path URL strategy and static route-entry pages (`/about/index.html`, `/gallery/index.html`). Locally, direct loads and refreshes for `/about/` and `/gallery/` returned HTTP 200, and an unknown path returned 404. The Flutter bootstrap and main JS loaded from the root base path when opened at `/about/`. This proves the static-directory approach locally, not on GitHub Pages itself; test the published preview before adopting it. Do not silently accept broken refreshes or inappropriate HTTP status codes.

Official references:

- [Flutter Web FAQ: SEO and suitable use cases](https://docs.flutter.dev/platform-integration/web/faq)
- [Flutter: build and release a web app](https://docs.flutter.dev/deployment/web)
- [GitHub Pages: custom domains](https://docs.github.com/en/pages/configuring-a-custom-domain-for-your-github-pages-site)
- [GitHub Pages: usage limits and policy](https://docs.github.com/en/pages/getting-started-with-github-pages/github-pages-limits)
- [GitHub Pages: custom 404 pages](https://docs.github.com/en/pages/getting-started-with-github-pages/creating-a-custom-404-page-for-your-github-pages-site)
- [Flutter: web URL strategies and server configuration](https://docs.flutter.dev/ui/navigation/url-strategies)
- [Cloudflare Pages: SPA fallback and serving behavior](https://developers.cloudflare.com/pages/configuration/serving-pages/)
- [Cloudflare Pages: custom domains](https://developers.cloudflare.com/pages/configuration/custom-domains/)
- [Netlify: SPA rewrites](https://docs.netlify.com/manage/routing/redirects/rewrites-proxies/)
- [Firebase Hosting: rewrites and configuration](https://firebase.google.com/docs/hosting/full-config)
- [Firebase Hosting: custom domains](https://firebase.google.com/docs/hosting/custom-domain)

### 2. Flutter project foundation

- [x] Create the Flutter Web project on `dev` without altering `backupfolder/`.
- [x] Confirm local Flutter Web build and run instructions.
- [x] Set up a lightweight feature-oriented structure for routing, page metadata, and placeholder pages.
- [ ] Defer footer and broader responsive-navigation refinements; retain the existing shell for this page migration.
- [x] Configure clean-path routes for all nine pages and verify a direct `/about` route in a widget test.
- [x] Run `flutter analyze`, `flutter test`, and `flutter build web --release` successfully.
- [ ] Verify browser history, unknown-route behavior, and direct-route refresh on the chosen hosting provider.

### 3. Content and asset preparation

- [x] Inventory the backed-up text, links, image usage, and page-specific behaviors against [PROJECT_OVERVIEW.md](./PROJECT_OVERVIEW.md).
- [x] Create structured Dart models/data for services, milestones, projects, contact details, and social links where that improves maintainability.
- [x] Prepare four optimized homepage portfolio images from the backup without modifying the original files.
- [x] Prepare an optimized founder portrait from the backup without modifying the original file.
- [x] Prepare optimized gallery thumbnails while retaining original image files for the fullscreen viewer.
- [x] Confirm optimized assets and Flutter asset declarations work on web; measure initial gallery loading.
- [x] Keep gallery categories for ABMC, ABMS, 3D Elevation Designing, and Structural Designing.
- [x] Review the 219 existing Instagram cards for dates and duplicate URLs; preserve the duplicate historical entry.
- [x] Define and validate a local JSON schema for updates, including date, post type/title, and Instagram permalink.
- [x] Store the updates JSON as a bundled asset so publishing a content change requires rebuilding and redeploying the static site.
- [x] Preserve the current contact information and social destinations in the migrated pages.

### 4. Build the pages

- [ ] Defer app-shell redesign and responsive navigation per scope; retain the existing shell while migrating page content.
- [x] Replace placeholder circle icons in the navigation drawer with page-specific icons matching the legacy navigation.
- [x] Build Home with company introduction, services summary, project count, track-record/gallery links, and a responsive portfolio carousel.
- [x] Build About with founder profile, founder’s note, story, mission, vision, differentiators, and founder social/contact links.
- [x] Build Services with current service categories, details, and consultation link.
- [x] Build Projects with residential, commercial, and industrial content.
- [x] Build Milestones with the complete 2021–2026 timeline.
- [x] Build Gallery with the four source categories, optimized thumbnails, and an accessible fullscreen original-image viewer with previous/next navigation.
- [x] Build Updates from the bundled JSON file and lazy-load Instagram embeds.
- [x] Build Career with the current application instructions and contact options.
- [x] Build Contact with address, map, phone, email, WhatsApp catalogue, and a form that opens the visitor's email app.
- [x] Restore Google Translate choices for English, Telugu, and Hindi; open the current route in a new tab.
- [x] Add accessible labels and keyboard controls to the fullscreen gallery viewer; reduced-motion review remains pending.

### 5. Verification and acceptance

- [x] Check all nine page routes and migrated content against the backed-up pages.
- [x] Smoke-test clean routes locally in the Flutter web server.
- [ ] Test responsive layouts at phone, tablet, and desktop sizes.
- [ ] Test direct links, browser back/forward, route refresh, and custom-domain fallback on the chosen host.
- [x] Test that gallery thumbnails load optimized files and opening an image loads the original.
- [x] Test lazy Instagram embeds and validate the manual JSON update workflow; error states are surfaced in the page.
- [x] Verify migrated contact details, map, phone/email/WhatsApp actions, and email-app form validation.
- [x] Run formatting, `flutter analyze`, focused widget tests, and a release web build.
- [x] Verify route metadata in the browser and add `robots.txt` plus a sitemap for the nine clean routes.
- [x] Verify gallery viewer keyboard controls for previous/next and Escape.
- [x] Verify gallery network loading: 23 thumbnails requested initially, no originals until opening the viewer; opening one original transfers about 1.18 MB.
- [ ] Validate public crawler and social-preview behavior after choosing a host. Flutter-only routes update metadata client-side; crawlers that do not run the app may see only the static homepage tags. Reliable route-specific social cards may require prerendered or hybrid HTML.
- [ ] Audit keyboard navigation across all routes and assistive technologies.
- [ ] Review the complete site locally and obtain approval before production cutover.

### 6. Production cutover

- [ ] Confirm the chosen host supports the `abmengg.com` custom domain and HTTPS.
- [ ] Prepare a deploy/rollback procedure; the original source backup was removed early at the user's request, so retain a separate rollback snapshot before cutover.
- [ ] Deploy the approved Flutter Web build to a preview or staging target.
- [ ] Verify the production build and all routes on the preview target.
- [ ] Replace the live site at `abmengg.com` only after approval.
- [ ] Verify the live domain, route refreshes, metadata, contact actions, and key pages after cutover.
- [x] Move the 81 required full-resolution gallery originals and custom-domain file out of `backupfolder/`, then remove the backup as requested.

### 7. Requested shell, background, and performance refinements

- [x] Restore optimized copies of the original homepage logo and site background from Git history.
- [x] Add the translucent site-wide image background and transparent scaffold treatment.
- [x] Resize the founder portrait and place it beside the note on wide layouts; stack it on narrow layouts.
- [x] Bundle the legacy Caveat and Dancing Script fonts and apply them to the founder note and signature.
- [x] Add responsive gallery and updates grids with incremental Load more controls.
- [x] Make Instagram previews opt-in so Updates does not create an iframe for every archive item.
- [x] Put the hamburger at the right of the app bar and use the original homepage logo in place of its text title.
- [x] Verify Updates-to-Gallery/Career navigation, responsive founder layout, browser rendering, tests, analysis, and a release build.

### 8. Additional navigation, mobile loading, and footer refinements

- [x] Make the app-bar logo and “ABM Engineering Group” title navigate to Home.
- [x] Limit Gallery and Updates to four initial items on narrow screens and load four more per tap; retain larger desktop batches.
- [x] Show Instagram previews directly in update cards while keeping embeds lazy-rendered by the grid.
- [x] Add a shared contact, social, and quick-navigation footer to all nine page scroll views.
- [x] Verify mobile pagination, inline previews, footer placement, brand navigation, analysis, tests, and a release web build.

## Notes

- The original HTML/CSS/JavaScript backup was removed at the user's request after extracting required app assets. The historical source review remains in [PROJECT_OVERVIEW.md](./PROJECT_OVERVIEW.md).
- The Home page is migrated with responsive sections, service highlights, the 250+ project claim, track-record/gallery links, and an accessible four-category carousel. Its four optimized display images remain in `assets/home/`.
- The About page is migrated with the original founder’s note, profile, story, mission, vision, differentiators, and LinkedIn/Instagram/email/WhatsApp links. Its optimized founder portrait remains in `assets/about/`.
- All nine routes now render migrated content. The Services, Projects, Milestones, Gallery, Updates, Career, and Contact pages replace their placeholders; shared-shell refinements remain out of scope.
- The gallery preserves all 81 source-referenced originals under `assets/gallery/originals/`. Its 81 480×360 thumbnails total about 2.48 MiB; a local browser smoke test requested 23 visible/cached thumbnails (about 0.60 MiB) and no original until the viewer opened one (about 1.18 MB). The release output includes all 81 originals (about 119.05 MiB), which Flutter requests individually when opened.
- The bundled Instagram archive contains all 219 source entries, including one duplicate permalink (218 unique links). The Instagram iframe rendered in the local browser.
- The previous site included about 280 MiB of images. The 81 referenced originals and their optimized thumbnails are retained for the gallery; other unreferenced backup assets were removed.
- The contact form will use the visitor's configured email app; it will not submit directly to a server.
- The updates archive is static data. Adding a post to the JSON file requires rebuilding and redeploying the app.
- The recovered homepage logo and background are optimized copies in `assets/branding/` and `assets/background/`; the original homepage logo was removed from the working tree during backup cleanup but remains in Git history. The founder-note fonts are bundled locally with their OFL licenses.
- Gallery and Updates show an initial 12 items per category/page and expose Load more controls. Updates embeds load only after a visitor requests a preview; the Contact map embed remains unchanged.
- Route-specific titles, descriptions, canonical URLs, and social tags are updated by Flutter after startup; the initial HTML carries the homepage metadata. Since the host is undecided and there is no prerendering, route-specific crawler/social-card behavior is not yet verified.
- The Flutter scaffold, clean-path router, all nine page migrations, and local release build are complete. SEO validation, hosting/provider decisions, preview verification, and production cutover remain pending. No commit or deployment was made.
