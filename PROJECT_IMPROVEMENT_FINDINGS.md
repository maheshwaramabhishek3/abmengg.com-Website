# Project Improvement Findings

Review date: 2026-12-27

## Scope and provenance

This is a read-only review of the Flutter Web website. Copilot was excluded as requested. OpenCode returned a complete static review; the findings below include follow-up checks against the current workspace. Grok returned progress text but no completed findings. Kilo's file-inspection request was auto-rejected, and Cline stopped because the workspace was not trusted. No findings are attributed to those incomplete attempts.

Items marked **Verified** were checked against the current files during follow-up. Other items are findings from the completed OpenCode review and should be confirmed before implementation. No application files were changed as part of the review.

## Prioritized findings

### High priority

1. **Mobile viewport metadata is missing — Verified**

   `web/index.html` has neither a viewport meta tag nor a language attribute on `<html>`. Without a device-width viewport, mobile browsers may lay out the page at a wider virtual width, undermining the app's responsive breakpoints. The missing language also affects assistive technology.

   **Next step:** Add `meta name="viewport" content="width=device-width, initial-scale=1.0"` and set the document language (for example, `lang="en"`). Check the built site on a real narrow viewport.

2. **Preview and production deployment settings disagree — Verified**

   `.github/workflows/deploy-pages.yml` builds with a repository-path base href and removes `CNAME`; meanwhile, `web/index.html` and Flutter's metadata code use `https://abmengg.com` for canonical and social URLs. This is appropriate to resolve before production cutover: a repository-path build is not interchangeable with a root-domain deployment, and the preview advertises the production canonical URL.

   **Next step:** Make the base href, CNAME handling, canonical origin, and social URLs explicitly depend on the deployment target. Keep the personal-fork preview separate from production settings.

3. **Route-specific SEO/social metadata is applied only after Flutter starts — OpenCode finding**

   `lib/ui/widgets/page_metadata.dart` calls the web metadata updater from widget initialization, and `page_metadata_platform_web.dart` changes the document head at runtime. A crawler or social-preview bot that does not execute the Flutter app may see only the shared metadata in `web/index.html`.

   **Next step:** Consider static HTML shells or prerendered metadata for key routes, then validate with search and social-preview tools. The current clean-route HTTP 200 checks establish route delivery, not crawler visibility.

4. **Services cards can exceed narrow phone widths — Verified**

   `lib/ui/features/services/services_page.dart` gives each service card a fixed width of 350 px inside a list with 24 px horizontal padding. At narrow viewport widths, the card can be wider than the available content area.

   **Next step:** Derive the card width from its constraints and add a narrow-phone overflow test for Services.

### Content and UX

5. **The Projects page describes categories rather than showing project work — Verified**

   `lib/ui/features/projects/projects_page.dart` lists generic categories such as villas, offices, factories, and warehouses with short descriptions. This does not provide the concrete project evidence visitors expect from a portfolio and overlaps with the services, milestones, and gallery content.

   **Next step:** Either populate Projects with real case studies (project, scope, images, and outcome) or consolidate it into the existing portfolio/gallery experience. Check navigation and sitemap entries if removing the route.

6. **Updates are hard to distinguish — Verified**

   `assets/updates/updates.json` contains 219 entries: 215 titled “Instagram” and four titled “Instagram Reel”. These generic titles make cards difficult to scan and screen-reader labels less informative.

   **Next step:** Use descriptive titles where source content permits. If a meaningful title is unavailable, provide a useful date/category label and ensure each card has an accessible name.

7. **The About footer is nested in the founder card — Verified**

   In `lib/ui/features/about/about_page.dart`, `SiteFooter` is returned from `_buildFounderLinks`, which is used inside the About card. This places the footer inside the card rather than at the page level.

   **Next step:** Move the footer to the root page content, consistent with the other routes.

8. **Value propositions and project claims are repeated — OpenCode finding**

   The review found overlapping “strengths” and “differentiators” lists on Home and About, along with repeated project-count claims. Repetition can make the pages feel longer without adding new information.

   **Next step:** Keep a concise shared set of company differentiators and use the remaining space for specific project evidence, process details, or customer-relevant outcomes.

### Consistency, performance, and maintainability

9. **Color usage is inconsistent despite an existing theme — Verified**

   `lib/app.dart` defines a seeded `ColorScheme`, but pages also use repeated hard-coded navy, blue, and surface colors. Examples appear across `home_page.dart`, `about_page.dart`, `gallery_page.dart`, and `updates_page.dart`.

   **Next step:** Define shared theme tokens and use `Theme.of(context).colorScheme` for common foreground, surface, and accent roles. Avoid changing the brand palette solely for novelty; audit contrast for all text, controls, and overlays after consolidating colors. OpenCode reported that its sampled pairs passed WCAG AA, but that is not a complete contrast audit.

10. **Gallery media increases the deployed asset footprint — OpenCode finding**

    The review measured a large collection of full-resolution gallery originals included by `pubspec.yaml`. The originals may be needed for the image viewer, but bundling them increases the site artifact and can make gallery viewing expensive on slower connections.

    **Next step:** Keep optimized thumbnails for the grid; resize/re-encode viewer images where practical, and consider on-demand delivery or a CDN. Compare actual release artifact size and image quality before changing assets.

11. **Repeated logic can drift between pages — OpenCode finding**

    The review identified repeated external-link launching/error handling, contact details, service/checklist UI, pagination logic, and route lists across Dart code, the sitemap, and the Pages workflow.

    **Next step:** Extract only the shared pieces that have multiple real call sites (for example, contact constants and an external-link helper). Keep generated or deployment-specific route lists synchronized without introducing an abstraction that makes simple page code harder to follow.

12. **Accessibility and responsive regression coverage can improve — OpenCode finding**

    The review flagged generic gallery alt text, an unlabeled full-screen gallery dialog/image, reduced-motion handling, and limited narrow-screen coverage.

    **Next step:** Review image descriptions and dialog semantics; respect reduced-motion preferences; add focused semantics and overflow tests for gallery and the main routes at phone widths.

## Suggested order

1. Fix viewport/language metadata and the Services narrow-width layout.
2. Decide and separate preview versus production URL/base-path configuration before any production cutover.
3. Improve project/update content and correct the About footer placement.
4. Consolidate theme colors, then audit contrast and responsive/accessibility behavior.
5. Reduce media cost and extract shared logic where it materially prevents drift.

## References

- [MDN: viewport meta tag](https://developer.mozilla.org/en-US/docs/Web/HTML/Reference/Elements/meta/name/viewport)
- [Flutter Web FAQ](https://docs.flutter.dev/platform-integration/web/faq)
- [WCAG 2.1](https://www.w3.org/TR/WCAG21/)
- [Open Graph protocol](https://ogp.me/)
