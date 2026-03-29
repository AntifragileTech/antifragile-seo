# SEO Implementation Guide

This folder is your complete SEO knowledge base — 61 files, 82,000+ lines covering every aspect of SaaS SEO. Point Claude at this README when starting SEO work on any project.

## How to Use

```
Read /path/to/SEO-Guidelines-Optimized/README.md and use it as your SEO reference
for implementing SEO on [PROJECT_NAME] at [PROJECT_PATH].
```

---

## Execution Phases (Follow in Order)

Each phase depends on the previous one. Do not skip ahead.

### Phase 1: Audit & Foundation (Week 1)

**Goal:** Understand current state, fix blocking issues.

| Step | What to Do | Reference File | Depends On |
|------|-----------|----------------|------------|
| 1.1 | Run full technical SEO audit | `02-technical-seo/technical-requirements.md` | Nothing — start here |
| 1.2 | Check Core Web Vitals (LCP < 2.5s, INP < 200ms, CLS < 0.1) | `02-technical-seo/mobile-and-ux.md` | 1.1 |
| 1.3 | Fix robots.txt — allow all AI crawlers | `02-technical-seo/technical-requirements.md` | 1.1 |
| 1.4 | Fix or create XML sitemap | `02-technical-seo/technical-requirements.md` | 1.1 |
| 1.5 | Fix crawl errors, broken links, redirect chains | `02-technical-seo/migrations-and-recovery.md` | 1.1 |
| 1.6 | Implement canonical tags | `02-technical-seo/technical-requirements.md` | 1.1 |
| 1.7 | Set up Google Search Console + GA4 | `09-tools-and-automation/analytics-measurement.md` | 1.1 |
| 1.8 | Set up rank tracking | `09-tools-and-automation/seo-tools-stack.md` | 1.7 |

**Checklist:** `09-tools-and-automation/seo-checklists.md` → Website Launch Checklist

---

### Phase 2: On-Page & Schema (Week 2)

**Goal:** Optimize existing pages for search engines and AI.

| Step | What to Do | Reference File | Depends On |
|------|-----------|----------------|------------|
| 2.1 | Optimize title tags using formulas by page type | `02-technical-seo/on-page-optimization.md` | Phase 1 |
| 2.2 | Write meta descriptions using 5-formula matrix | `02-technical-seo/on-page-optimization.md` | 2.1 |
| 2.3 | Fix header hierarchy (H1 → H2 → H3) | `02-technical-seo/on-page-optimization.md` | 2.1 |
| 2.4 | Add Organization + Article + FAQ schema markup | `02-technical-seo/serp-features.md` | Phase 1 |
| 2.5 | Optimize images (WebP, alt text, lazy loading) | `03-content-strategy/multimedia-seo.md` | Phase 1 |
| 2.6 | Implement internal linking (15 rules) | `02-technical-seo/on-page-optimization.md` | 2.3 |
| 2.7 | Set up breadcrumb schema | `02-technical-seo/serp-features.md` | 2.4 |
| 2.8 | Add author bios with E-E-A-T signals | `01-foundations/seo-fundamentals.md` | 2.1 |

**Checklist:** `09-tools-and-automation/seo-checklists.md` → Content Publishing Checklist

---

### Phase 3: AI/GEO Optimization (Week 2-3)

**Goal:** Get cited by AI chatbots (ChatGPT, Gemini, Perplexity, Claude).

| Step | What to Do | Reference File | Depends On |
|------|-----------|----------------|------------|
| 3.1 | Read GEO foundations — understand how AI citations work | `06-ai-seo/geo-foundations.md` | Phase 1 |
| 3.2 | Create llms.txt at site root | `06-ai-seo/ai-technical-setup.md` | 3.1 |
| 3.3 | Configure AI crawler strategy in robots.txt | `06-ai-seo/ai-technical-setup.md` | 1.3 |
| 3.4 | Add rich schema (fill ALL properties, not just required) | `06-ai-seo/ai-technical-setup.md` | 2.4 |
| 3.5 | Rewrite key pages with answer-first format | `06-ai-seo/ai-content-strategy.md` | Phase 2 |
| 3.6 | Optimize for each AI platform | `06-ai-seo/platform-specific.md` | 3.5 |
| 3.7 | Set up AI citation monitoring | `06-ai-seo/ai-monitoring.md` | 3.6 |

**Full audit prompt:** `06-ai-seo/geo-audit-prompt.md` — copy into Claude on any project
**Implementation guide:** `06-ai-seo/geo-implementation-guide.md`
**Checklist:** `06-ai-seo/ai-seo-checklists.md`

---

### Phase 4: Keyword Research & Content Strategy (Week 3-4)

**Goal:** Build the content engine.

| Step | What to Do | Reference File | Depends On |
|------|-----------|----------------|------------|
| 4.1 | Run keyword research (VITAL framework) | `03-content-strategy/keyword-research.md` | Phase 1 |
| 4.2 | Map keywords to funnel stages (TOFU/MOFU/BOFU) | `01-foundations/seo-fundamentals.md` | 4.1 |
| 4.3 | Choose content frameworks (VITAL, SPHERE, IMPACT) | `03-content-strategy/content-frameworks.md` | 4.1 |
| 4.4 | Build content calendar with mix ratios | `03-content-strategy/content-creation-workflow.md` | 4.2, 4.3 |
| 4.5 | Set up content templates by type | `03-content-strategy/content-creation-workflow.md` | 4.3 |
| 4.6 | Competitor keyword gap analysis | `08-saas-specific/competitor-analysis.md` | 4.1 |
| 4.7 | Identify programmatic SEO opportunities | `08-saas-specific/programmatic-seo.md` | 4.1, 4.6 |

---

### Phase 5: Content Production (Ongoing)

**Goal:** Publish high-quality content consistently.

| Step | What to Do | Reference File | Depends On |
|------|-----------|----------------|------------|
| 5.1 | Follow 8-step writing process | `03-content-strategy/content-creation-workflow.md` | Phase 4 |
| 5.2 | Score content quality (100-point rubric) | `03-content-strategy/content-creation-workflow.md` | 5.1 |
| 5.3 | Optimize for voice/AI search | `06-ai-seo/voice-ai-search.md` | 5.1, Phase 3 |
| 5.4 | Distribute across channels (50/50 rule) | `03-content-strategy/content-distribution.md` | 5.1 |
| 5.5 | Repurpose content (1-to-10 workflow) | `03-content-strategy/multimedia-seo.md` | 5.1 |
| 5.6 | Build video SEO strategy | `03-content-strategy/multimedia-seo.md` | 5.1 |
| 5.7 | Run content refresh cycle | `03-content-strategy/content-refresh.md` | 5.1 (monthly) |

**Checklist:** `09-tools-and-automation/seo-checklists.md` → Content Publishing Checklist

---

### Phase 6: Link Building (Month 2+)

**Goal:** Build domain authority through quality backlinks.

| Step | What to Do | Reference File | Depends On |
|------|-----------|----------------|------------|
| 6.1 | Submit to high-DA directories (tier 1 first) | `04-link-building/directories-citations.md` | Phase 2 |
| 6.2 | Run link reclamation (unlinked mentions) | `04-link-building/link-reclamation.md` | 1.7 |
| 6.3 | Launch outreach campaigns (12 strategies) | `04-link-building/link-building-strategies.md` | Phase 5 |
| 6.4 | Build content partnerships | `04-link-building/content-partnerships.md` | Phase 5 |
| 6.5 | Monitor anchor text distribution | `04-link-building/link-building-strategies.md` | 6.3 |

---

### Phase 7: Conversion & Growth (Month 3+)

**Goal:** Turn traffic into revenue.

| Step | What to Do | Reference File | Depends On |
|------|-----------|----------------|------------|
| 7.1 | Optimize conversion paths (CRO-SEO alignment) | `08-saas-specific/conversion-optimization.md` | Phase 5 |
| 7.2 | Build comparison/alternative pages | `08-saas-specific/competitor-analysis.md` | 4.6 |
| 7.3 | Optimize help center for SEO | `08-saas-specific/help-center-docs-seo.md` | Phase 2 |
| 7.4 | Brand SERP optimization | `08-saas-specific/brand-building-seo.md` | Phase 6 |
| 7.5 | SEO by business model adjustments | `08-saas-specific/seo-by-business-model.md` | All phases |
| 7.6 | Synergize PPC with SEO data | `01-foundations/seo-ppc-synergy.md` | 1.7, Phase 4 |

---

## Specialist Modules (Use When Needed)

These are not sequential — use based on project requirements:

| Module | When to Use | Reference Files |
|--------|-------------|-----------------|
| **JavaScript SEO** | SPA/React/Next.js/Vue apps | `02-technical-seo/javascript-seo.md` |
| **International SEO** | Multi-language or multi-region sites | `02-technical-seo/international-seo.md` |
| **Local SEO** | Business with physical locations or local service area | `05-local-seo/local-seo-guide.md` |
| **News SEO** | News publishers, blogs with timely content | `07-news-seo/` (all files) |
| **Seasonal SEO** | Seasonal products or campaigns | `03-content-strategy/seasonal-trend-seo.md` |
| **Migration** | Domain change, CMS switch, redesign | `02-technical-seo/migrations-and-recovery.md` |
| **Crisis Management** | Negative PR, penalty, traffic drop | `08-saas-specific/crisis-management.md` |
| **Community/Forum SEO** | UGC, forums, community features | `08-saas-specific/community-forum-seo.md` |
| **Product Launch SEO** | New product or feature launch | `08-saas-specific/product-launch-seo.md` |
| **Programmatic SEO** | Template-based pages at scale | `08-saas-specific/programmatic-seo.md` |

---

## Automation & Monitoring

| What | Reference File |
|------|----------------|
| SEO automation scripts and workflows | `09-tools-and-automation/seo-automation.md` |
| Tool stack by budget tier ($15 → $5K+/mo) | `09-tools-and-automation/seo-tools-stack.md` |
| Technical implementation patterns (Next.js, WP, headless) | `09-tools-and-automation/technical-implementation.md` |
| KPI hierarchy and reporting cadence | `09-tools-and-automation/analytics-measurement.md` |
| All checklists (launch, publish, audit, monthly, outreach) | `09-tools-and-automation/seo-checklists.md` |

---

## Implementation Plans

| Plan | Reference File |
|------|----------------|
| 30-day technical SEO sprint (day-by-day) | `11-implementation-plans/30-day-technical-sprint.md` |
| First 90 days strategic plan | `11-implementation-plans/first-90-days.md` |

---

## Case Studies & Proven Tactics

| What | Reference File |
|------|----------------|
| 15 SaaS SEO case studies with results | `10-case-studies-and-tactics/saas-case-studies.md` |
| Growth sprint tactics from 15 companies | `10-case-studies-and-tactics/growth-sprint-tactics.md` |

---

## Team & Budget Planning

| What | Reference File |
|------|----------------|
| Team structure by company stage | `01-foundations/seo-team-and-budget.md` |
| Budget allocation ($2K → $300K+/mo) | `01-foundations/seo-team-and-budget.md` |
| Hiring order and KPIs by role | `01-foundations/seo-team-and-budget.md` |

---

## Quick Reference

- **All files:** See `00-master-index.md` for the complete file list with line counts
- **Total knowledge:** 61 files, 82,000+ lines
- **Sources:** Consolidated from 100+ source files across 12 research folders + 15 Growth Sprints blog analyses
