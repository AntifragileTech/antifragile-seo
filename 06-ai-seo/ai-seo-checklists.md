# AI SEO Checklists

> Technical audit, pre-publish, and monthly review checklists for AI optimization.


---

# Technical Audit Checklist for GEO

> **When to use:** Run this checklist once during initial GEO implementation, then re-run quarterly.
> This covers the technical foundation that AI systems need to discover, crawl, and parse your content.
>
> **Estimated time:** 2-4 hours for initial audit. 30-60 minutes for quarterly re-check.

---

## 1. Crawl Access (Agent 1 Scope)

### robots.txt Configuration

- [ ] **robots.txt exists at site root** — `curl https://yourdomain.com/robots.txt` returns a valid file with 200 status code.
- [ ] **OAI-SearchBot is allowed** — No `Disallow: /` rule for `User-agent: OAI-SearchBot`. Explicitly add `User-agent: OAI-SearchBot` with `Allow: /` if needed.
- [ ] **ChatGPT-User is allowed** — Same check for `User-agent: ChatGPT-User`.
- [ ] **GPTBot is allowed** — Same check for `User-agent: GPTBot`.
- [ ] **PerplexityBot is allowed** — Same check for `User-agent: PerplexityBot`.
- [ ] **ClaudeBot is allowed** — Same check for `User-agent: ClaudeBot`.
- [ ] **Google-Extended is allowed** — Same check for `User-agent: Google-Extended`.
- [ ] **Bingbot is allowed** — Same check for `User-agent: Bingbot`.
- [ ] **Googlebot is allowed** — Same check for `User-agent: Googlebot`.
- [ ] **CCBot is allowed** — Same check for `User-agent: CCBot` (Common Crawl, feeds many AI training sets).
- [ ] **Amazonbot is allowed** — Same check for `User-agent: Amazonbot` (Alexa answers).
- [ ] **Applebot-Extended is allowed** — Same check for `User-agent: Applebot-Extended` (Apple Intelligence).
- [ ] **YouBot is allowed** — Same check for `User-agent: YouBot` (You.com search).
- [ ] **DuckAssistBot is allowed** — Same check for `User-agent: DuckAssistBot` (DuckDuckGo AI).

### Access Controls

- [ ] **Sensitive paths are blocked** — The following paths return `Disallow` for all user agents: `/admin`, `/api`, `/dashboard`, `/private`, `/internal`, `/login`, `/account`.
- [ ] **Sitemap directive is in robots.txt** — File contains `Sitemap: https://yourdomain.com/sitemap.xml` (full absolute URL).
- [ ] **No WAF rules blocking AI bots** — Check Cloudflare/AWS WAF/CDN rules. AI bot user agents should NOT be in any block list. Test: `curl -H "User-Agent: GPTBot" https://yourdomain.com/` returns 200, not 403.
- [ ] **No rate limiting on AI bots** — AI bots are excluded from aggressive rate limiting rules, or rate limits are set high enough (100+ req/min) to allow full crawls.
- [ ] **Verification test passes** — `curl -s https://yourdomain.com/robots.txt` returns the expected content with all bots allowed.

---

## 2. Sitemap (Agent 1 Scope)

- [ ] **XML sitemap exists** — `curl https://yourdomain.com/sitemap.xml` returns valid XML with 200 status.
- [ ] **Sitemap validates** — No XML parsing errors. Use an XML validator or `xmllint --noout sitemap.xml`.
- [ ] **All content pages are included** — Every published blog post, guide, landing page, and product page has a `<url>` entry. Compare page count in CMS vs sitemap URL count.
- [ ] **No non-content pages in sitemap** — Remove: login pages, admin pages, search results pages, paginated archive pages, duplicate URLs, non-canonical URLs.
- [ ] **lastmod dates are accurate** — `<lastmod>` values reflect the actual last modification date, not the sitemap generation date. Spot-check 5 pages.
- [ ] **lastmod dates update automatically** — When content is edited, the lastmod value in the sitemap changes. Test by editing a page and regenerating the sitemap.
- [ ] **Sitemap submitted to Google Search Console** — Verify under Sitemaps section in GSC. Status shows "Success".
- [ ] **Sitemap submitted to Bing Webmaster Tools** — Verify under Sitemaps section in BWT. Status shows successful processing.
- [ ] **Sitemap is under 50,000 URLs** — If over 50,000 URLs, a sitemap index file (`<sitemapindex>`) splits them into multiple sitemaps.
- [ ] **Sitemap uses HTTPS URLs** — All `<loc>` entries use `https://`, not `http://`.

---

## 3. Schema Markup (Agent 2 Scope)

### Organization & Site-Level Schema

- [ ] **Organization schema on homepage** — Includes: `name`, `url`, `logo`, `description`, `sameAs` (array of social profile URLs), `contactPoint`, `foundingDate`.
- [ ] **Organization schema is complete** — No empty or placeholder values. Every field contains real, accurate data.
- [ ] **WebSite schema with SearchAction** — Homepage includes `WebSite` schema with `potentialAction` for site search (if site has search).

### Content Page Schema

- [ ] **Article schema on every blog post/article** — Each content page has `Article` or `BlogPosting` schema. Verify on 5 random pages.
- [ ] **Article schema fields are complete** — Each includes: `headline`, `author`, `datePublished`, `dateModified`, `publisher`, `description`, `image`, `mainEntityOfPage`.
- [ ] **FAQPage schema on pages with FAQ sections** — Every page that has a visible FAQ section also has corresponding `FAQPage` schema. Cross-check 5 pages.
- [ ] **Product/Service schema on product pages** — Includes: `name`, `description`, `offers` (with `price` and `priceCurrency`), `brand`, `image`.
- [ ] **Person schema on team/founder pages** — Includes: `name`, `jobTitle`, `worksFor`, `sameAs` (social links), `description`, `image`.

### Schema Quality

- [ ] **All schema validates** — Test 10 representative pages in Google Rich Results Test. Zero errors on all.
- [ ] **Schema matches visible content** — Author names in schema match on-page names. Dates in schema match visible dates. Descriptions in schema match meta descriptions.
- [ ] **No sparse/generic schema** — Every schema entity has 5+ meaningful properties filled. Remove any schema that only has `name` and `@type`.
- [ ] **Schema uses absolute URLs** — All `url`, `image`, and `logo` fields use full absolute URLs starting with `https://`.

---

## 4. Rendering & Performance (Agent 6 Scope)

### Content Accessibility

- [ ] **Key content visible in raw HTML** — For 5 important pages, run: `curl -s [URL] | grep "[first sentence]"`. Content must appear without JavaScript execution.
- [ ] **Content does NOT require JavaScript to render** — Disable JavaScript in browser and reload. All text content, headings, and data tables remain visible.
- [ ] **No content hidden behind "Read More" clicks** — Full article text is in the HTML source. Collapsed/accordion content is acceptable only if it is in the HTML source (hidden via CSS, not injected via JS).

### Semantic HTML

- [ ] **Semantic elements used throughout** — Pages use `<article>`, `<section>`, `<nav>`, `<header>`, `<footer>`, `<main>`, `<aside>` appropriately. Not everything in generic `<div>` tags.
- [ ] **One H1 per page** — Every page has exactly one `<h1>` tag. Check 10 random pages.
- [ ] **Heading hierarchy is correct** — No skipped levels on any page. H1 > H2 > H3 progression. Check 10 random pages.
- [ ] **HTML tables for tabular data** — Comparison data, pricing tiers, feature matrices use `<table>` elements with `<thead>` and `<tbody>`. Not CSS grid or flexbox layouts.
- [ ] **Lists use list elements** — `<ul>` for unordered lists, `<ol>` for ordered lists. Not paragraphs with dashes or custom CSS.
- [ ] **Images have descriptive alt text** — All `<img>` tags have `alt` attributes with meaningful descriptions (not empty, not just filenames).

### Performance

- [ ] **LCP under 2.5 seconds** — Largest Contentful Paint < 2.5s on mobile. Test via PageSpeed Insights.
- [ ] **FID under 100ms** — First Input Delay < 100ms (or INP < 200ms for newer metric). Test via PageSpeed Insights.
- [ ] **CLS under 0.1** — Cumulative Layout Shift < 0.1. Test via PageSpeed Insights.
- [ ] **All pages served over HTTPS** — No pages accessible via plain HTTP. `curl -I http://yourdomain.com` returns 301 redirect to HTTPS.
- [ ] **HTTP redirects to HTTPS** — All HTTP requests 301-redirect to HTTPS equivalents.
- [ ] **No mixed content warnings** — No HTTP resources loaded on HTTPS pages. Check browser console for warnings.

### URL & Link Health

- [ ] **Clean URL structure** — URLs are human-readable, use hyphens, no excessive query parameters. Pass: `/blog/geo-optimization-guide`. Fail: `/p?id=4827&cat=3`.
- [ ] **Canonical tags on all pages** — Every page has `<link rel="canonical">` pointing to the preferred URL.
- [ ] **Mobile responsive** — All pages render correctly on mobile viewports. Test with Chrome DevTools device toolbar.
- [ ] **No broken internal links** — Run a crawl tool (Screaming Frog, or `wget --spider`). Zero 404s on internal links.

---

## 5. Search Engine Registration

- [ ] **Google Search Console verified** — Site is verified and showing data in GSC.
- [ ] **Bing Webmaster Tools verified** — Site is verified and showing data in BWT.
- [ ] **IndexNow API key configured (recommended)** — API key file exists at site root. New/updated content pings IndexNow automatically.
- [ ] **No manual actions or penalties** — Check GSC and BWT for any manual actions. Resolve before proceeding with GEO.

---

## Audit Summary Template

After completing this audit, fill in:

```
Site: _______________
Audit Date: _______________
Auditor: _______________

Crawl Access:    ___/20 items passed
Sitemap:         ___/10 items passed
Schema:          ___/14 items passed
Rendering:       ___/20 items passed
Registration:    ___/4 items passed

TOTAL:           ___/68 items passed

Critical failures (must fix before GEO content work):
1.
2.
3.

Priority fixes (fix within 1 week):
1.
2.
3.
```


---

# Pre-Publish Checklist for AI Citation Optimization

> **When to use:** Run this checklist BEFORE publishing any new or significantly updated content.
> Every item has a clear pass/fail criterion. Do not publish until all applicable items pass.
>
> **Estimated time:** 15-30 minutes per page

---

## Content Structure

- [ ] **Opening paragraph answers the core question directly** — First 40-60 words provide a complete, standalone answer to the page's primary question. A reader (or AI) should get the answer without scrolling.
- [ ] **Opening paragraph contains at least 1 specific data point** — Include a number, percentage, date, or measurable fact. Pass: "costs $50-200/month". Fail: "costs vary significantly".
- [ ] **Opening paragraph works as a standalone snippet** — Copy-paste the first paragraph alone. Does it make sense without any surrounding context? If yes, pass.
- [ ] **Every H2 section leads with a direct answer** — The first 1-2 sentences after each H2 heading directly answer the question implied by the heading. No preamble, no "Let's explore...".
- [ ] **Heading hierarchy is correct** — Exactly one H1 tag. H2s follow the H1. H3s nest under H2s. No skipped levels (H1 to H3 without H2).
- [ ] **Page has exactly one H1 tag** — Check HTML source. One `<h1>` element. Not zero, not two.
- [ ] **Headings use question format where natural** — At least 2-3 H2s are phrased as questions people actually ask (e.g., "How much does X cost?" not "Pricing Information").
- [ ] **Self-contained segment test** — Pick any 200-word block from the middle of the page. Does it make sense on its own without reading what comes before? If yes, pass.

---

## Data & Specificity

- [ ] **At least 3 specific data points with sources** — Each data point includes the source name and ideally the year. Pass: "42% of marketers (HubSpot, 2024)". Fail: "many marketers".
- [ ] **No vague qualifiers remain** — Search the page for: "significant", "many", "various", "growing", "substantial", "considerable", "numerous". Replace every instance with a specific number or remove.
- [ ] **Claims follow the attribution pattern** — Key claims are formatted as: "[Specific finding], according to [Source Name]" or "[Source Name] found that [specific finding]."
- [ ] **Statistics are in HTML text, not images** — All key numbers, percentages, and data points exist as selectable text in the HTML. Not embedded in screenshots, infographics, or images without alt text.
- [ ] **Data is current** — No statistics older than 3 years unless they are historical benchmarks. If older data is used, it is explicitly labeled with the year.

---

## Format & Structure

- [ ] **Comparison table present (if applicable)** — If the page compares options, features, or products, at least one HTML `<table>` element exists. CSS grid layouts do NOT count.
- [ ] **FAQ section with 3-5 questions** — Section exists with properly marked up questions and answers. Each answer is 40-60 words.
- [ ] **FAQ answers are self-contained** — No FAQ answer uses phrases like "as mentioned above", "see the section on...", or "as we discussed". Each answer is independently understandable.
- [ ] **Lists use proper HTML elements** — Bullet lists use `<ul><li>`. Numbered lists use `<ol><li>`. Not paragraphs with dash characters or emoji bullets.
- [ ] **Word count meets minimum** — Pillar/guide content: 2,000+ words. Definition/explainer pages: 1,000+ words. Check with a word count tool.
- [ ] **Key definitions are clearly formatted** — Important terms are defined in a clear pattern: "**[Term]** is [definition]." or within a `<dl>` definition list.

---

## Author & Trust Signals

- [ ] **Author name is visible on the page** — The author's full name appears in the visible page content (not just in metadata or schema).
- [ ] **Author bio includes credentials** — Bio contains: author's title/role, relevant qualifications or experience, and at least one link to a social profile or personal site.
- [ ] **Publication date is visible** — The date the content was first published appears on the page in a human-readable format.
- [ ] **"Last Updated" date is visible (if applicable)** — If the content has been updated since original publication, a "Last Updated" or "Updated on" date is displayed.

---

## Schema Markup

- [ ] **Article schema present with all required fields** — Includes: `headline`, `author` (with `name` and `url`), `datePublished`, `dateModified`, `publisher` (with `name` and `logo`), `description`, `image`.
- [ ] **Author schema matches visible content** — The author name in schema matches the author name on the page exactly. Author URL in schema points to a real, accessible page.
- [ ] **FAQPage schema added (if FAQ section exists)** — If the page has an FAQ section, corresponding `FAQPage` schema with `Question` and `acceptedAnswer` entities exists.
- [ ] **Dates are dynamic, not hardcoded** — `datePublished` and `dateModified` are generated from the CMS or build system, not manually typed strings that will go stale.
- [ ] **Schema validates without errors** — Paste the page URL into Google's Rich Results Test (https://search.google.com/test/rich-results) or Schema.org validator. Zero errors. Warnings are acceptable but should be reviewed.

---

## Technical

- [ ] **Content renders in raw HTML** — Run `curl -s [URL] | grep "[first sentence of content]"`. If the content appears, pass. If not, the page relies on client-side JavaScript rendering and will NOT be indexed by most AI systems.
- [ ] **Canonical URL is set** — `<link rel="canonical" href="...">` exists in the `<head>` and points to the correct, preferred URL for this page.
- [ ] **Meta title is optimized** — `<title>` tag is 50-60 characters, contains the primary keyword, and accurately describes the page content.
- [ ] **Meta description is optimized** — `<meta name="description">` is 140-160 characters, contains the primary keyword, and reads as a compelling summary.
- [ ] **Page loads in under 3 seconds** — Test with Google PageSpeed Insights or WebPageTest. Total load time < 3s on mobile.
- [ ] **No broken links** — All internal and external links on the page return 200 status codes. No 404s, no redirect chains longer than 2 hops.

---

## Distribution

- [ ] **Page added to XML sitemap** — The new URL appears in the sitemap. Verify by checking the sitemap file directly.
- [ ] **Internal links from 2-5 related pages** — At least 2 existing pages on the site link to this new page with descriptive anchor text (not "click here").
- [ ] **Open Graph tags set** — `og:title`, `og:description`, `og:image`, and `og:url` are present in the `<head>`. Image is at least 1200x630px.
- [ ] **Submit URL to Google Search Console** — Use the URL Inspection tool to request indexing.
- [ ] **Submit URL to Bing Webmaster Tools** — Use the URL Submission tool or IndexNow API to notify Bing.

---

## Quick Reference: Common Failures

| Failure | Fix |
|---------|-----|
| Opening paragraph is vague | Rewrite first 40-60 words as a direct answer with a data point |
| Headings are not questions | Rephrase 2-3 H2s as natural questions |
| FAQ answers say "as mentioned above" | Rewrite each FAQ answer to be fully self-contained |
| Schema has hardcoded dates | Connect dates to CMS fields or build-time variables |
| Content only renders via JavaScript | Implement SSR or SSG for content pages |


---

# Monthly GEO Review Checklist

> **When to use:** Follow this checklist every month to maintain and improve AI citation performance.
> Work is spread across 4 weeks to avoid overwhelming any single session.
>
> **Total monthly time commitment:** 6-9 hours (spread across 4 weeks)

---

## Week 1: Citation Audit (2 hours)

### Preparation (15 minutes)

- [ ] **Open the query library** — Load `geo-implementation/monitoring/query-library.md`. If it does not exist yet, create it with your tracked queries.
- [ ] **Open the tracking spreadsheet** — Load or create the month's tracking sheet with columns: Query, Platform, Cited (Y/N), Position, Snippet, Date.
- [ ] **Confirm platform access** — Verify you can query all 5 platforms: ChatGPT, Perplexity, Google AI Overview, Bing Copilot, Claude.

### Branded Query Testing (30 minutes)

- [ ] **Test all branded queries** — Run every branded query (e.g., "[Your Brand] reviews", "What is [Your Brand]") across all 5 platforms.
- [ ] **Record each result** — For each query on each platform, log: cited (yes/no), position in response (1st, 2nd, 3rd mention), exact text quoted, source link provided.
- [ ] **Screenshot notable citations** — Save screenshots of any citation where your brand is mentioned. Name files: `YYYY-MM-platform-query.png`.

### Non-Branded Query Testing (30 minutes)

- [ ] **Test all non-branded queries** — Run every non-branded query (e.g., "best [category] tools", "how to [solve problem]") across all 5 platforms.
- [ ] **Record each result** — Same logging format as branded queries.
- [ ] **Identify new competitor citations** — Note any competitor that appears in responses where they did not appear last month.

### Industry Query Testing (30 minutes)

- [ ] **Test all industry queries** — Run every industry/educational query (e.g., "what is [industry term]", "[industry] best practices") across all 5 platforms.
- [ ] **Record each result** — Same logging format.
- [ ] **Note new queries to add** — If you discover new relevant queries during testing, add them to the query library.

### Metrics Calculation (15 minutes)

- [ ] **Calculate Share of Voice (SoV)** — Formula: (number of queries where you are cited / total queries tested) x 100. Calculate per-platform and overall.
- [ ] **Calculate Citation Rate** — Formula: (total citations across all platforms / total query-platform combinations) x 100.
- [ ] **Calculate Average Position** — For queries where you are cited, what is the average position (1st mention = 1, 2nd = 2, etc.)?
- [ ] **Compare to previous month** — Record delta for each metric. Flag any metric that dropped more than 10%.
- [ ] **Identify gaps** — List queries where you are NOT cited but competitors ARE. These are priority targets for Week 2.

---

## Week 2: Content Action (2-4 hours)

### Content Gap Analysis (30 minutes)

- [ ] **Review gaps from Week 1 audit** — Pull the list of queries where competitors are cited but you are not.
- [ ] **Prioritize by impact** — Rank gaps by: search volume (if known), business relevance, and competitive density. Pick top 3-5 to address.
- [ ] **Identify existing pages that could rank** — For each gap, check if you already have a page on the topic that needs improvement vs. needing new content.

### Update Existing Content (1-2 hours)

- [ ] **Update top 3-5 existing pages** — For each page: refresh statistics with current data, update the "Last Updated" date, add any missing data points or sources.
- [ ] **Strengthen opening paragraphs** — Ensure each updated page's first paragraph directly answers the core query in 40-60 words with a specific data point.
- [ ] **Add/update FAQ sections** — Add FAQ sections to pages that lack them. Update existing FAQs with new questions discovered during the citation audit.
- [ ] **Add/update comparison tables** — Where applicable, add HTML `<table>` elements comparing options, features, or approaches.
- [ ] **Update schema markup** — Ensure `dateModified` reflects the update. Add FAQPage schema for any new FAQ sections.

### Create New Content (1-2 hours, if applicable)

- [ ] **Create 1-2 new pieces targeting gap queries** — Write content specifically designed to answer queries where you have no existing coverage.
- [ ] **Run pre-publish checklist on each new page** — Complete every item in `pre-publish-checklist.md` before publishing.
- [ ] **Run pre-publish checklist on each updated page** — Verify all updated pages still pass the full checklist after changes.

---

## Week 3: Entity & Authority Building (1-2 hours)

### External Profile Maintenance (30 minutes)

- [ ] **Google Business Profile is current** — Hours, description, categories, photos, and services are accurate and up to date.
- [ ] **LinkedIn company page is current** — Description, employee count, specialties, and recent activity are up to date.
- [ ] **Other directory listings are current** — Check Crunchbase, industry directories, and any niche platforms relevant to your business.
- [ ] **Wikipedia/Wikidata (if applicable)** — If your entity has a Wikipedia page, verify information is accurate. Do NOT edit your own Wikipedia page (policy violation), but note any errors for correction.

### Reputation & Reviews (30 minutes)

- [ ] **Respond to all new reviews** — Reply to every new Google, G2, Capterra, Trustpilot, or industry-specific review since last month.
- [ ] **Request reviews from recent customers** — Send review requests to 3-5 customers who had positive experiences this month.
- [ ] **Monitor brand mentions** — Search for your brand name across the web. Respond to any mentions that need engagement.

### Community Engagement (30-60 minutes)

- [ ] **Post 1-2 helpful contributions** — Answer questions on relevant forums, Reddit communities, Stack Overflow, or industry Slack channels. Provide genuine value, not promotional content.
- [ ] **Check for citation/mention opportunities** — Look for "listicle" or "best of" articles being written where your product/service could be included. Reach out to authors if appropriate.
- [ ] **Pitch for guest content (if applicable)** — Identify 1-2 industry publications where a guest post or expert quote could build authority.

---

## Week 4: Technical Health Check (1 hour)

### Crawl Access Verification (15 minutes)

- [ ] **robots.txt is unchanged** — Run `curl https://yourdomain.com/robots.txt` and verify all AI bots are still allowed. Compare to your baseline file.
- [ ] **No new bot blocks** — Check CDN/WAF dashboards for any new rules that might block AI crawlers.
- [ ] **Check for new AI bot user agents** — Search for any newly announced AI bot user agents that should be added to robots.txt.

### Sitemap & Indexing (15 minutes)

- [ ] **Sitemap includes all new content** — Verify that pages published this month appear in the sitemap with correct lastmod dates.
- [ ] **Check crawl errors** — Review Google Search Console and Bing Webmaster Tools for new crawl errors. Fix any that affect content pages.
- [ ] **Check index coverage** — In GSC, verify no important pages have been dropped from the index.

### Performance & Rendering (15 minutes)

- [ ] **Core Web Vitals within targets** — Spot-check 3-5 pages in PageSpeed Insights. LCP < 2.5s, CLS < 0.1, INP < 200ms.
- [ ] **Content still renders without JavaScript** — Spot-check 2-3 important pages: `curl -s [URL] | grep "[first sentence]"`. Content must appear.
- [ ] **No broken links introduced** — Check for any new 404s in Search Console or run a quick internal link check on recently modified pages.

### Schema Validation (15 minutes)

- [ ] **Spot-check schema on 3-5 pages** — Paste URLs into Google Rich Results Test. Zero errors.
- [ ] **New pages have correct schema** — All pages published this month have Article schema, and FAQPage schema if they have FAQ sections.
- [ ] **Review server logs for AI bot activity** — Check access logs for GPTBot, ClaudeBot, PerplexityBot, and other AI crawlers. Verify they are crawling successfully (200 responses, not 403/429).

---

## Monthly Summary Report

Complete this section at the end of Week 4.

- [ ] **Document SoV change** — "Share of Voice moved from ___% to ___% (change: ___%)."
- [ ] **Document Citation Rate change** — "Citation Rate moved from ___% to ___% (change: ___%)."
- [ ] **List top 3 wins** — Specific citations gained, rankings improved, or content that performed well.
- [ ] **List top 3 priorities for next month** — Based on gaps identified, what should next month focus on?
- [ ] **Record AI referral traffic** — Check analytics for traffic from ai.chatgpt.com, perplexity.ai, bing.com/chat, and other AI referrers. Log total sessions and trend.
- [ ] **Note strategy adjustments** — Document any changes to approach, query library, or content strategy based on this month's findings.

### Report Template

```
Month: _______________
Completed by: _______________

METRICS:
  Share of Voice:   ___% (prev: ___%, delta: ___%)
  Citation Rate:    ___% (prev: ___%, delta: ___%)
  Avg Position:     ___ (prev: ___, delta: ___)
  AI Referral Traffic: ___ sessions (prev: ___, delta: ___%)

TOP 3 WINS:
  1.
  2.
  3.

TOP 3 PRIORITIES FOR NEXT MONTH:
  1.
  2.
  3.

STRATEGY CHANGES:
  -
```

---

## Quarterly Deep Dive (Months 3, 6, 9, 12)

> Add these items to the regular monthly checklist during quarter-end months.
> **Additional time:** 3-4 hours on top of regular monthly review.

### Competitive Analysis (1 hour)

- [ ] **Full competitive citation audit** — Test all queries from the query library and record which competitors are cited, how often, and in what position.
- [ ] **Analyze competitor content changes** — Review top 3 competitors' recent content. Note new pages, updated content, or new schema implementations.
- [ ] **Update competitive benchmarks** — Recalculate SoV for each competitor. Update the benchmark table.

### Full Schema Audit (1 hour)

- [ ] **Validate schema on every content page** — Run all content URLs through a schema validator. Log any pages with errors or missing schema.
- [ ] **Check for new schema opportunities** — Review Schema.org for any new or updated schema types relevant to your content (e.g., new AI-related schema types).
- [ ] **Verify schema-to-content alignment** — Spot-check 10 pages to ensure schema data still matches visible page content.

### Content Freshness Audit (30 minutes)

- [ ] **Flag stale content** — Identify all pages not updated in the past 6 months. List them with their last modified date.
- [ ] **Prioritize updates** — Rank stale pages by traffic and citation importance. Schedule the top 10 for updates next quarter.
- [ ] **Archive or redirect dead content** — For pages that are no longer relevant, set up 301 redirects to the best alternative page.

### Strategy Review (30 minutes)

- [ ] **Review and update query library** — Add new queries discovered during the quarter. Remove queries that are no longer relevant.
- [ ] **Assess what is working** — Which content formats, topics, and structures are earning the most citations? Double down on those.
- [ ] **Assess what is NOT working** — Which efforts produced no citation gains? Stop or restructure those approaches.
- [ ] **Set goals for next quarter** — Define specific, measurable targets for SoV, Citation Rate, and content output.

### Quarterly Goals Template

```
Quarter: Q_ ____
Review Date: _______________

CURRENT STATE:
  SoV: ___%  |  Citation Rate: ___%  |  AI Referral: ___ sessions/mo

NEXT QUARTER TARGETS:
  SoV: ___%  |  Citation Rate: ___%  |  AI Referral: ___ sessions/mo

KEY INITIATIVES:
  1.
  2.
  3.

CONTENT PLAN:
  New pages to create: ___
  Existing pages to update: ___
  Pages to archive/redirect: ___
```
