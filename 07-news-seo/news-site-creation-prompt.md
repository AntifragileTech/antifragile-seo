# News Site Creation -- Master Prompt & Checklist

Use this as a copy-paste prompt when building a new news/blog site with an AI coding assistant. Every item is actionable. Reference guides in `guides/` and templates in `templates/` for full examples.

---

## 1. PRE-BUILD PLANNING

- [ ] Choose domain name (short, brandable, `.com` preferred)
- [ ] Define content niche/beats (pick 3-5 core topics you can cover consistently)
- [ ] Plan site sections: map each beat to a URL category (e.g., `/politics/`, `/technology/`)
- [ ] Use an SSR framework: **Next.js (React)** with ISR or **Nuxt.js (Vue)** -- SSR sites index ~35% faster
- [ ] Plan author roster: every article needs a real named author with a bio page
- [ ] Register Google Search Console and Google Publisher Center from day one

---

## 2. SITE ARCHITECTURE RULES

**URL patterns** (category-based recommended):
```
/politics/senate-passes-climate-bill
/technology/ai/openai-releases-new-model
/sports/nfl/super-bowl-preview
```
Keep URLs under 60 chars, lowercase, hyphens only, primary keyword in slug. See `guides/08-news-site-architecture.md`.

- [ ] Define 5-10 primary sections matching editorial beats
- [ ] Create section landing pages (`/politics/`) with unique H1, meta title, and 100-200 word intro
- [ ] Build topic hub/pillar pages for major ongoing stories (link all related articles back)
- [ ] Implement breadcrumb navigation on every page with `BreadcrumbList` JSON-LD schema
- [ ] Internal linking: 5-10 contextual links per 2,000-word article; every article links to its parent section
- [ ] Tag pages: only create when 5+ articles exist; `noindex` thin tag pages
- [ ] Pagination: use static URLs (`/news/page/2/`), not JS-only infinite scroll
- [ ] Homepage: single H1, persistent section nav, featured stories, 3-5 recent articles per section
- [ ] Every article reachable within 3 clicks from homepage

---

## 3. REQUIRED PAGES (Non-Negotiable)

These pages are required for Google News eligibility. Missing them can prevent inclusion.

- [ ] **About page** -- ownership structure, funding sources, editorial mission, leadership team with names/photos, physical address
- [ ] **Contact page** -- editorial email, physical address, phone; secure tip line (SecureDrop) optional
- [ ] **Editorial Standards / Ethics Policy** -- fact-checking process, sourcing requirements, anonymous source policy, AI content disclosure policy, news vs opinion separation
- [ ] **Corrections & Retractions Policy** -- how to report errors, correction process, visible correction notices with timestamps, retraction procedures
- [ ] **Privacy Policy**
- [ ] **Terms of Service**
- [ ] **Author bio pages** (one per author) -- name, headshot, beat, experience, education, awards, links to recent articles, `Person` schema with `sameAs` links to LinkedIn/Twitter

---

## 4. HTML TEMPLATE REQUIREMENTS

Use `templates/news-article-html-template.html` and `templates/head-meta-tags-template.html` as starting points.

### Required Meta Tags (every article page)
```html
<meta name="robots" content="max-image-preview:large, max-snippet:-1, max-video-preview:-1">
<meta name="googlebot-news" content="index, follow">
<link rel="canonical" href="SELF_URL">
<meta property="article:published_time" content="ISO_8601_DATE">
<meta property="article:modified_time" content="ISO_8601_DATE">
<meta property="article:author" content="AUTHOR_PAGE_URL">
<meta property="article:section" content="CATEGORY">
<meta property="og:type" content="article">
<meta property="og:title" content="HEADLINE">
<meta property="og:description" content="150-160 chars">
<meta property="og:image" content="URL_1200x630">
<meta property="og:image:width" content="1200">
<meta property="og:image:height" content="630">
<meta name="twitter:card" content="summary_large_image">
<meta name="twitter:title" content="HEADLINE">
<meta name="twitter:image" content="URL_1200x630">
<link rel="alternate" type="application/rss+xml" title="Site RSS" href="/rss.xml">
```

### Semantic HTML5 Article Structure
```html
<article itemscope itemtype="https://schema.org/NewsArticle">
  <header>
    <h1 itemprop="headline">Headline</h1>
    <p itemprop="description">Summary</p>
  </header>
  <div role="contentinfo" aria-label="Article metadata">
    <a href="/authors/name" itemprop="author" itemscope itemtype="https://schema.org/Person">
      <span itemprop="name">Author Name</span>
    </a>
    <time itemprop="datePublished" datetime="ISO_DATE">Date</time>
    <time itemprop="dateModified" datetime="ISO_DATE">Updated Date</time>
  </div>
  <figure>
    <img src="hero.jpg" width="1200" height="630" loading="eager" fetchpriority="high" alt="...">
  </figure>
  <div itemprop="articleBody">Content...</div>
</article>
```

### Image Rules
- Hero image: min 1200px wide, `fetchpriority="high"`, `loading="eager"`, never lazy-load
- Below-fold images: `loading="lazy"`, `decoding="async"`
- Always include `width` and `height` attributes to prevent CLS
- Serve WebP/AVIF with JPEG fallback

---

## 5. TECHNICAL SEO SETUP

### Indexing & Discovery
- [ ] Verify site in Google Search Console
- [ ] Create news sitemap at `/news-sitemap.xml` -- only articles from last 48 hours, max 1,000 URLs. See `guides/04-google-news-sitemap.md`
- [ ] Create standard XML sitemap for all pages
- [ ] Submit both sitemaps in Search Console
- [ ] Set up RSS feeds: main feed + per-category feeds + per-author feeds. Add `<link rel="alternate" type="application/rss+xml">` auto-discovery tags
- [ ] Implement WebSub (PubSubHubbub) for real-time feed push
- [ ] Set up Google Indexing API for breaking news (200 URLs/day default quota)
- [ ] Implement IndexNow for Bing/Yandex

### robots.txt
```
User-agent: Googlebot
Allow: /

User-agent: Googlebot-News
Allow: /
Disallow: /search/
Disallow: /print/
Disallow: /tag/*/page/
Disallow: /author/*/page/

User-agent: GPTBot
Disallow: /

User-agent: CCBot
Disallow: /

Sitemap: https://yoursite.com/sitemap-index.xml
Sitemap: https://yoursite.com/news-sitemap.xml
```

### Performance Targets
- [ ] LCP < 2.5s, INP < 200ms, CLS < 0.1
- [ ] Use CDN with edge caching; set `stale-while-revalidate` on article HTML
- [ ] Inline critical CSS, defer ad/analytics scripts
- [ ] Preload hero image: `<link rel="preload" as="image" href="hero.webp" fetchpriority="high">`
- [ ] Reserve space for ads: `<div style="min-height:250px" id="ad-slot"></div>`

---

## 6. SCHEMA MARKUP CHECKLIST

See `guides/02-newsarticle-schema-markup.md` for full examples.

- [ ] **NewsArticle** (every article) -- `headline`, `image` (3 ratios: 16:9, 4:3, 1:1), `datePublished`, `dateModified`, `author` (with `name` + `url`), `publisher` (with `name` + `logo`), `description`, `mainEntityOfPage`
- [ ] **BreadcrumbList** (every page) -- position, name, item URL for each level
- [ ] **NewsMediaOrganization** (site-wide, on homepage or all pages) -- `name`, `url`, `logo`, `sameAs` array
- [ ] **Person** schema (each author page) -- `name`, `jobTitle`, `url`, `sameAs`, `worksFor`, `image`, `description`
- [ ] **LiveBlogPosting** (live coverage) -- `coverageStartTime`, `coverageEndTime`, `liveBlogUpdate` array
- [ ] **VideoObject + BroadcastEvent** (live video) -- `isLiveBroadcast`, `startDate`, `endDate`
- [ ] **SpeakableSpecification** (optional, US English only) -- `cssSelector` targeting headline + summary
- [ ] **isAccessibleForFree** (paywalled content) -- set `false` + `hasPart` with `cssSelector`
- [ ] **WebSite schema with SearchAction** (homepage) -- enables sitelinks search box

---

## 7. CONTENT RULES

- [ ] All content must be original; no scraping or light rewrites of wire copy
- [ ] AI-assisted content requires human editorial review before publishing
- [ ] Syndicated copies must use `<meta name="googlebot-news" content="noindex">`; publish your version first with 15-30 min delay before partners
- [ ] **Headlines**: 70-110 chars, primary keyword in first 60 chars, no clickbait, no question format, no ALL CAPS
- [ ] **Article length**: Breaking 300-600 words, Standard 800-1,200, In-depth 1,500-3,000
- [ ] **Images**: min 1200px wide for Discover/Top Stories, descriptive alt text (80-125 chars), original photography preferred
- [ ] **Bylines**: real verifiable names linked to author pages; never "Staff Reporter" or "Admin"
- [ ] **Dates**: visible "Published" and "Updated" labels matching `datePublished`/`dateModified` in schema
- [ ] Attribute all claims to sources; link to primary source documents
- [ ] Clearly label opinion/editorial content separately from news

---

## 8. E-E-A-T IMPLEMENTATION

See `guides/05-eeat-news-publishers.md` for the full framework.

**Experience signals:**
- [ ] Placelines on field reporting ("WASHINGTON --")
- [ ] Original photos/video/documents from the field
- [ ] "How We Reported This" methodology sections on investigations

**Expertise signals:**
- [ ] Detailed author bio pages with beat, credentials, awards
- [ ] Author pages display recent articles on their beat
- [ ] `sameAs` links in Person schema to LinkedIn, Twitter, Wikipedia

**Authoritativeness signals:**
- [ ] Topic hub pages for every major beat
- [ ] Consistent coverage cadence (not sporadic)
- [ ] Internal links: every new article links 2-3 prior related stories

**Trustworthiness signals:**
- [ ] About page with ownership, funding, mission
- [ ] Published editorial standards and corrections policy
- [ ] AI content disclosure policy
- [ ] News and opinion visually distinguished

---

## 9. GOOGLE DISCOVER OPTIMIZATION

See `guides/07-google-discover-optimization.md`.

- [ ] `<meta name="robots" content="max-image-preview:large">` on ALL article pages (can increase clicks up to 333%)
- [ ] Every article has at least one image 1200px+ wide (16:9 preferred)
- [ ] Set `og:image` and schema `image` property to the same high-res image
- [ ] No clickbait headlines -- the Feb 2026 update drops sites 30-60% for engagement-bait
- [ ] Build entity-based topical authority: consistent publishing on defined beats
- [ ] Treat Discover as a separate optimization track from search SEO
- [ ] Monitor Discover performance in Search Console > Performance > Discover

---

## 10. POST-LAUNCH CHECKLIST

- [ ] Google Search Console verified and news sitemap submitted
- [ ] Test ALL structured data with Rich Results Test (https://search.google.com/test/rich-results)
- [ ] Validate news sitemap: all dates W3C format, no articles older than 48h, under 1,000 entries
- [ ] Run PageSpeed Insights on 3+ article pages -- confirm CWV passing
- [ ] Verify `robots.txt` allows Googlebot and Googlebot-News full access
- [ ] Confirm canonical tags are self-referencing on all original articles
- [ ] Test RSS feeds with W3C Feed Validation Service
- [ ] Check mobile rendering with Google Mobile-Friendly Test
- [ ] Set up Google Analytics 4
- [ ] Monitor Google News inclusion: search `site:yoursite.com` on news.google.com
- [ ] Submit homepage and 5-10 key articles via Google Indexing API

---

## 11. ONGOING MAINTENANCE

- [ ] Publish new content on a consistent schedule (daily minimum for news sites)
- [ ] Validate structured data weekly via Search Console > Enhancements
- [ ] Monitor news sitemap for errors in Search Console
- [ ] Audit Core Web Vitals monthly via PageSpeed Insights
- [ ] Check for orphan pages (articles with zero internal links) monthly
- [ ] Update author bio pages when roles/beats change
- [ ] Review and rotate homepage featured content regularly
- [ ] Never artificially refresh article dates without substantive changes
- [ ] Keep ad-to-content ratio low (content must dominate the page)
- [ ] Stay current with Google News policy updates via Publisher Center announcements
