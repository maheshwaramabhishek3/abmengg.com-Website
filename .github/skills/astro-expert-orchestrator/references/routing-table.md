# Routing Table

Task type → primary skill → supporting skills. Load the primary; add supporting only as the task demands.

## Design / architecture

| Task | Primary | Supporting |
| --- | --- | --- |
| New project / feature design | `astro-architecture` | `astro-native-first`, `astro-rendering` |
| Project type pattern | `astro-architecture-patterns` | `astro-architecture` |

## Core implementation

| Task | Primary | Supporting |
| --- | --- | --- |
| Pages / components | `astro-core` | `astro-assets`, `astro-accessibility` |
| Routes / URLs | `astro-routing` | `astro-rendering`, `astro-i18n` |
| Rendering mode | `astro-rendering` | `astro-architecture`, `astro-deployment` |
| Interactivity | `astro-islands` | `astro-ui-framework-selection`, framework skill |
| Images/fonts | `astro-assets` | `astro-performance` |
| Content | `astro-content` | `astro-routing` |
| Navigation UX | `astro-navigation` | `astro-islands` |
| Multilingual | `astro-i18n` | `astro-routing`, `astro-seo`, `astro-content` |

## Server / data

| Task | Primary | Supporting |
| --- | --- | --- |
| Endpoints / middleware / cookies | `astro-server` | `astro-actions`, `astro-auth` |
| Mutations / forms | `astro-actions` | `astro-server`, `astro-security` |
| Login / sessions / OAuth | `astro-auth` | `astro-server`, `astro-database` |
| External data | `astro-data-fetching` | `astro-rendering`, `astro-content` |
| Database / ORM | `astro-database` | `astro-actions`, `astro-deployment` |
| Headless CMS | `astro-cms` | `astro-content`, `astro-data-fetching` |

## Ecosystem

| Task | Primary | Supporting |
| --- | --- | --- |
| Framework choice | `astro-ui-framework-selection` | `astro-native-first`, `astro-islands` |
| Framework implementation | framework skill | `astro-islands` |
| Integrations / Vite | `astro-integrations` | `astro-native-first` |

## Quality / operations

| Task | Primary | Supporting |
| --- | --- | --- |
| Performance | `astro-performance` | `astro-islands`, `astro-assets`, `astro-rendering` |
| SEO | `astro-seo` | `astro-routing`, `astro-i18n` |
| Accessibility | `astro-accessibility` | `astro-core`, `astro-navigation` |
| Security | `astro-security` | `astro-auth`, `astro-server`, `astro-actions` |
| Testing | `astro-testing` | `astro-verification` |
| CLI / build | `astro-cli` | `astro-verification` |
| Debugging | `astro-debugging` | `astro-version-awareness`, `astro-cli` |
| Deployment | `astro-deployment` | `astro-rendering`, `astro-verification` |
| Migrations | `astro-migrations` | `astro-version-awareness`, `astro-docs-research` |

## Gates

| Gate | Skill |
| --- | --- |
| Version check | `astro-version-awareness` |
| Dependency check | `astro-native-first` |
| Post-implementation | `astro-verification` |
| Whole-project audit | `astro-audit` |
| Launch | `astro-production-readiness` |
| Research | `astro-docs-research` |
