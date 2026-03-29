# News SEO Technical Setup

> NewsArticle schema, sitemaps, technical requirements, and site architecture.


---

# NewsArticle Schema Markup (JSON-LD) -- Complete Guide for News Sites

Structured data helps search engines understand your news content and qualify it for rich results such as Top Stories carousels, fact-check labels, live badges, and voice assistant readouts. This guide covers every NewsArticle-related schema type with practical JSON-LD examples.

## 1. Core NewsArticle Schema

The base `NewsArticle` type from schema.org describes any article whose content reports news or provides supporting context. Google has no strictly *required* properties, but the following are strongly recommended.

### Recommended Properties

| Property | Type | Purpose |
|---|---|---|
| `headline` | Text | Article title (max ~110 characters for display) |
| `image` | URL array | Provide 16:9, 4:3, and 1:1 aspect ratios |
| `datePublished` | ISO 8601 | Original publish timestamp |
| `dateModified` | ISO 8601 | Last update timestamp |
| `author` | Person / Organization | Include `name` and `url` sub-properties |
| `publisher` | Organization | Include `name` and `logo` (ImageObject) |
| `description` | Text | Summary, under 200 characters |
| `mainEntityOfPage` | URL | Canonical URL of the article page |

### Minimal JSON-LD Example

```json
{
  "@context": "https://schema.org",
  "@type": "NewsArticle",
  "headline": "City Council Approves New Transit Plan",
  "image": [
    "https://example.com/photos/16x9/transit.jpg",
    "https://example.com/photos/4x3/transit.jpg",
    "https://example.com/photos/1x1/transit.jpg"
  ],
  "datePublished": "2026-03-05T08:00:00-05:00",
  "dateModified": "2026-03-05T14:30:00-05:00",
  "author": {
    "@type": "Person",
    "name": "Jane Rivera",
    "url": "https://example.com/staff/jane-rivera"
  },
  "publisher": {
    "@type": "Organization",
    "name": "Metro Daily News",
    "logo": {
      "@type": "ImageObject",
      "url": "https://example.com/logo.png"
    }
  },
  "description": "The city council voted 7-2 to fund a light rail expansion connecting downtown to the airport.",
  "mainEntityOfPage": "https://example.com/news/transit-plan-approved"
}
```


## 2. NewsArticle Subtypes

Schema.org defines five specialized subtypes (currently in "pending" status). These give search engines more granular signals about the editorial nature of the content.

### ReportageNewsArticle

For first-hand factual reporting based on direct observation or verified sources. This is the strictest journalistic type.

```json
{ "@type": "ReportageNewsArticle" }
```

### AnalysisNewsArticle

For articles that go beyond reporting to provide deeper analytical context. Can be combined with ReportageNewsArticle using an array type.

```json
{ "@type": ["ReportageNewsArticle", "AnalysisNewsArticle"] }
```

### OpinionNewsArticle

For editorials, columns, or op-eds where the author expresses a personal viewpoint.

```json
{ "@type": "OpinionNewsArticle" }
```

### ReviewNewsArticle

For news articles that include critical reviews -- book reviews, product reviews within a news context.

```json
{ "@type": "ReviewNewsArticle" }
```

### BackgroundNewsArticle

For explainers, backgrounders, and FAQ-style articles that provide historical context or in-depth definitions on a topic.

```json
{ "@type": "BackgroundNewsArticle" }
```

> **Implementation note:** Use these subtypes in place of the base `NewsArticle` value in the `@type` field. All inherited properties (headline, author, datePublished, etc.) remain the same.


## 3. LiveBlogPosting Schema

Use `LiveBlogPosting` for rolling, real-time coverage of ongoing events. Google may display a "LIVE" label in Top Stories for pages with this markup.

### Key Properties

- `coverageStartTime` / `coverageEndTime` -- ISO 8601 timestamps for the coverage window.
- `liveBlogUpdate` -- An array of `BlogPosting` objects, each representing one update entry.
- `about` -- Describes the event being covered.

```json
{
  "@context": "https://schema.org",
  "@type": "LiveBlogPosting",
  "headline": "Live: Election Night Results",
  "coverageStartTime": "2026-11-03T18:00:00-05:00",
  "coverageEndTime": "2026-11-04T02:00:00-05:00",
  "datePublished": "2026-11-03T18:00:00-05:00",
  "author": { "@type": "Organization", "name": "Metro Daily News" },
  "liveBlogUpdate": [
    {
      "@type": "BlogPosting",
      "headline": "Polls close in eastern districts",
      "datePublished": "2026-11-03T19:00:00-05:00",
      "articleBody": "Voting has ended in all eastern districts. Early counts expected within the hour."
    },
    {
      "@type": "BlogPosting",
      "headline": "First results reported",
      "datePublished": "2026-11-03T20:15:00-05:00",
      "articleBody": "District 4 reports 62% turnout with preliminary counts showing a tight race."
    }
  ]
}
```

Update the `liveBlogUpdate` array and `dateModified` each time a new entry is published. Search engines re-crawl pages with LiveBlogPosting markup more frequently during active coverage windows.


## 4. SpeakableSpecification for Voice Assistants

The `speakable` property identifies sections of an article suitable for text-to-speech playback by voice assistants such as Google Assistant. Currently limited to English-language content for U.S. users.

### Guidelines

- Mark 2-3 concise sentences per speakable section (roughly 20-30 seconds of audio).
- Target headlines and summaries, not full article bodies.
- Avoid captions, datelines, and photo credits.
- Use either `cssSelector` or `xPath` as the content locator -- not both.

```json
{
  "@context": "https://schema.org",
  "@type": "NewsArticle",
  "headline": "New Climate Report Released",
  "speakable": {
    "@type": "SpeakableSpecification",
    "cssSelector": [".article-headline", ".article-summary"]
  },
  "url": "https://example.com/news/climate-report"
}
```


## 5. Paywalled Content with isAccessibleForFree

If your news site uses a paywall or metered access, structured data prevents Google from treating gated content as cloaking. Use `isAccessibleForFree` at the article level and `hasPart` to identify restricted sections.

```json
{
  "@context": "https://schema.org",
  "@type": "NewsArticle",
  "headline": "Exclusive: Behind the Merger",
  "isAccessibleForFree": false,
  "hasPart": [
    {
      "@type": "WebPageElement",
      "isAccessibleForFree": false,
      "cssSelector": ".paywall-content"
    }
  ]
}
```

For multiple gated sections, add separate objects to the `hasPart` array, each with its own `cssSelector` pointing to the relevant HTML class. Free articles should set `isAccessibleForFree` to `true` or omit the property entirely.


## 6. ClaimReview for Fact-Checking

`ClaimReview` markup enables fact-check labels in Google Search results. It is a standalone schema type, separate from NewsArticle, placed on the page that contains the fact-check.

### Required Properties

| Property | Description |
|---|---|
| `claimReviewed` | Short text of the claim (under 75 characters) |
| `reviewRating` | Rating object with `alternateName` (e.g., "False") |
| `url` | URL of the fact-check page |

### Rating Scale Convention

| ratingValue | alternateName |
|---|---|
| 1 | False |
| 2 | Mostly False |
| 3 | Half True |
| 4 | Mostly True |
| 5 | True |

```json
{
  "@context": "https://schema.org",
  "@type": "ClaimReview",
  "url": "https://example.com/factcheck/rainfall-claim",
  "claimReviewed": "Annual rainfall in region X doubled since 2020",
  "author": { "@type": "Organization", "name": "Metro Daily News" },
  "reviewRating": {
    "@type": "Rating",
    "ratingValue": 2,
    "bestRating": 5,
    "worstRating": 1,
    "alternateName": "Mostly False"
  },
  "itemReviewed": {
    "@type": "Claim",
    "author": { "@type": "Person", "name": "Senator A. Smith" },
    "datePublished": "2026-02-20"
  }
}
```


## 7. VideoObject with BroadcastEvent for Live Streams

Combine `VideoObject` with a nested `BroadcastEvent` to enable the LIVE badge on video search results. This is ideal for live press conferences, breaking news streams, and event coverage.

```json
{
  "@context": "https://schema.org",
  "@type": "VideoObject",
  "name": "Live: Press Conference on Infrastructure Bill",
  "description": "Watch the governor's press conference on the new infrastructure spending bill.",
  "thumbnailUrl": "https://example.com/thumbnails/press-conf.jpg",
  "uploadDate": "2026-03-06T09:00:00-05:00",
  "contentUrl": "https://example.com/video/press-conf-stream",
  "publication": {
    "@type": "BroadcastEvent",
    "isLiveBroadcast": true,
    "startDate": "2026-03-06T10:00:00-05:00",
    "endDate": "2026-03-06T11:00:00-05:00"
  }
}
```

After the stream ends, update `isLiveBroadcast` to `false` and add a `duration` property in ISO 8601 format (e.g., `"PT58M"`).


## 8. Validation and Testing

- **Google Rich Results Test** -- https://search.google.com/test/rich-results -- validates JSON-LD and previews rich result appearance.
- **Schema.org Validator** -- https://validator.schema.org/ -- checks compliance with the full schema.org vocabulary.
- Place JSON-LD in a `<script type="application/ld+json">` tag in the page `<head>` or `<body>`.
- Use `JSON.parse()` in the browser console to catch syntax errors before deployment.


## 9. Quick Reference: Which Schema for Which Content

| Content Type | Schema Type |
|---|---|
| Standard news report | `NewsArticle` |
| Investigative / firsthand reporting | `ReportageNewsArticle` |
| Deep analysis piece | `AnalysisNewsArticle` |
| Editorial / opinion column | `OpinionNewsArticle` |
| Book or product review in news context | `ReviewNewsArticle` |
| Explainer / backgrounder / FAQ | `BackgroundNewsArticle` |
| Rolling live coverage | `LiveBlogPosting` |
| Fact-check article | `ClaimReview` |
| Live video stream | `VideoObject` + `BroadcastEvent` |
| Paywalled article | `NewsArticle` + `isAccessibleForFree` |
| Voice-optimized article | `NewsArticle` + `SpeakableSpecification` |

## Sources

- [schema.org -- NewsArticle](https://schema.org/NewsArticle) | [Markup for News](https://schema.org/docs/news.html) | [LiveBlogPosting](https://schema.org/LiveBlogPosting) | [ClaimReview](https://schema.org/ClaimReview) | [SpeakableSpecification](https://schema.org/SpeakableSpecification)
- [Google -- Article](https://developers.google.com/search/docs/appearance/structured-data/article) | [Speakable](https://developers.google.com/search/docs/appearance/structured-data/speakable) | [Paywalled Content](https://developers.google.com/search/docs/appearance/structured-data/paywalled-content) | [Fact Check](https://developers.google.com/search/docs/appearance/structured-data/factcheck) | [Video/BroadcastEvent](https://developers.google.com/search/docs/appearance/structured-data/video)


---

# Technical SEO for News Sites

A practical guide covering performance, indexing, crawl management, and markup for news publishers.

---

## 1. Core Web Vitals

Google measures these at the 75th percentile of real user data. The three metrics (as of 2025):

| Metric | Target | Measures |
|--------|--------|----------|
| LCP (Largest Contentful Paint) | < 2.5s | Load speed of largest visible element |
| INP (Interaction to Next Paint) | < 200ms | Responsiveness to interactions (replaced FID, March 2024) |
| CLS (Cumulative Layout Shift) | < 0.1 | Visual stability during load |

LCP is the hardest to pass (only 62% of mobile pages succeed). INP is the most commonly failed metric, with 43% of sites over the 200ms threshold. News sites with heavy ad scripts are especially vulnerable to both.

### LCP Optimization

```html
<link rel="preload" as="image" href="/images/hero.webp" fetchpriority="high">
<picture>
  <source srcset="/images/hero.avif" type="image/avif">
  <source srcset="/images/hero.webp" type="image/webp">
  <img src="/images/hero.jpg" alt="Story headline" width="1200" height="630" fetchpriority="high">
</picture>
```

### INP and CLS

- Defer non-critical JS (ads, analytics) with `defer` or `async`. Break long tasks using `scheduler.yield()`.
- Reserve space for ads and dynamic elements to prevent layout shifts:

```html
<div style="min-height: 250px; min-width: 300px;" id="ad-slot-1"></div>
<div style="aspect-ratio: 16/9;" class="video-container"></div>
```

---

## 2. Page Speed Optimization

- **Serve images in WebP/AVIF** -- 25-50% smaller than JPEG.
- **Use a CDN** with edge caching for assets and article pages.
- **Inline critical CSS** for above-the-fold content; defer the rest.
- **Audit third-party scripts** with Chrome DevTools Coverage tab.
- **Add resource hints** for known origins:

```html
<link rel="preconnect" href="https://cdn.example.com">
<link rel="dns-prefetch" href="https://securepubads.g.doubleclick.net">
```

---

## 3. AMP Deprecation

AMP lost preferential treatment in stages: Top Stories requirement removed (2020), badges removed from SERPs (2021), Core Web Vitals fully replaced AMP as the page experience signal (2025).

**What replaced it**: Any page meeting CWV thresholds receives equal treatment in Top Stories and search features. If you still run AMP, redirect to optimized responsive pages with canonical tags pointing from AMP to the standard version.

---

## 4. Server-Side Rendering (SSR)

SSR delivers fully rendered HTML to crawlers without JS execution. SSR sites are indexed roughly 35% faster and load up to 50% quicker than CSR equivalents.

**Recommended frameworks**: Next.js (React) with ISR, Nuxt.js (Vue). For breaking news, use on-demand revalidation:

```javascript
// Next.js on-demand revalidation endpoint
export default async function handler(req, res) {
  await res.revalidate(`/news/${req.query.slug}`);
  return res.json({ revalidated: true });
}
```

---

## 5. Mobile-First Indexing

Google indexes and ranks using the mobile version of your site.

- All content, structured data, and meta tags must be identical across mobile and desktop.
- Do not hide content behind expandable sections on mobile that are visible on desktop.
- Use responsive design, not separate mobile URLs.
- Viewport meta tag is mandatory: `<meta name="viewport" content="width=device-width, initial-scale=1">`

---

## 6. Crawl Budget Management

News sites publish hundreds of pages daily. Wasted crawl budget delays indexing of breaking stories.

- Block low-value URLs (tag archives, internal search, print pages) in robots.txt.
- Return correct HTTP status codes: 404 for removed articles, 301 for moved content.
- Keep XML sitemaps current -- update `<lastmod>` within minutes of publishing.
- Eliminate redirect chains. Monitor crawl stats in Search Console under Settings > Crawl Stats.

---

## 7. Robots.txt for News Sites

```text
User-agent: Googlebot
Allow: /

User-agent: Googlebot-News
Allow: /
Disallow: /author/*/page/
Disallow: /tag/*/page/
Disallow: /search/
Disallow: /print/
Disallow: /amp/

# Block AI training crawlers (optional)
User-agent: GPTBot
Disallow: /
User-agent: CCBot
Disallow: /

Sitemap: https://example.com/sitemap-index.xml
Sitemap: https://example.com/news-sitemap.xml
```

Never block CSS or JS that Googlebot needs for rendering. Do not use robots.txt to manage duplicate content -- use canonical tags or noindex instead.

---

## 8. Meta Tags for News

```html
<!-- Full indexing with large image previews for Discover and News -->
<meta name="robots" content="index, follow, max-snippet:-1, max-image-preview:large">

<!-- Paywalled content: restrict snippet but allow indexing -->
<meta name="robots" content="noarchive, max-snippet:50, max-image-preview:large">

<!-- Article dates (Open Graph) -->
<meta property="article:published_time" content="2026-03-06T08:00:00Z">
<meta property="article:modified_time" content="2026-03-06T10:30:00Z">
```

The `max-image-preview:large` directive is critical -- Google case studies show it can increase clicks by up to 333% by enabling full-size previews in Discover and News. The `news_keywords` meta tag was deprecated in 2018 and has no effect.

---

## 9. Google Indexing API

Notifies Google of new or updated URLs for near-instant crawling. Officially supported for `JobPosting` and `BroadcastEvent` schema, but widely used by news publishers for breaking stories.

**Setup**: Enable the Indexing API in Google Cloud Console, create a service account, add it as owner in Search Console.

```javascript
const { google } = require('googleapis');
async function notifyGoogle(url, type = 'URL_UPDATED') {
  const auth = new google.auth.GoogleAuth({
    keyFile: './service-account-key.json',
    scopes: ['https://www.googleapis.com/auth/indexing'],
  });
  const indexing = google.indexing({ version: 'v3', auth });
  return (await indexing.urlNotifications.publish({
    requestBody: { url, type },
  })).data;
}
```

Default quota is 200 URLs/day. Request increases through Google Cloud for high-volume sites.

---

## 10. IndexNow Protocol

Notifies Bing, Yandex, Seznam, and Naver of content changes instantly. Google does not support IndexNow as of early 2026, though adoption is anticipated.

Host your API key file at the site root, then submit URLs:

```bash
# Single URL
curl "https://api.indexnow.org/IndexNow?url=https://example.com/news/story&key=YOUR_KEY"

# Bulk submission
curl -X POST "https://api.indexnow.org/IndexNow" \
  -H "Content-Type: application/json" \
  -d '{"host":"example.com","key":"YOUR_KEY","urlList":["https://example.com/news/s1","https://example.com/news/s2"]}'
```

**Best practice**: Run IndexNow alongside XML sitemaps so all major engines are covered.

---

## 11. Canonical Tags and Duplicate Content

Every article page needs a self-referencing canonical:

```html
<link rel="canonical" href="https://example.com/news/2026/03/story-slug">
```

### Syndicated content

Google no longer recommends cross-domain canonicals for syndication. Updated guidance:

- **Syndication partners** must add `<meta name="googlebot-news" content="noindex">` on their copies.
- The **original publisher** remains the only indexed version.

### Common duplicate sources

- AMP vs. non-AMP (canonical from AMP to standard page).
- HTTP vs. HTTPS, www vs. non-www (enforce one via 301 redirects).
- UTM parameters (`?utm_source=...`) -- handle with canonical tags.

---

## 12. Pagination and Infinite Scroll

Search crawlers do not scroll or trigger JS-based loading. Content behind infinite scroll alone will not be indexed.

- Use **crawlable paginated URLs** (`/news/page/2/`, `/news/page/3/`).
- Link pages to each other in HTML (Google deprecated `rel="next/prev"` in 2019, but internal links remain essential for discovery).
- Include paginated pages in XML sitemaps.
- **Hybrid approach**: Render initial articles server-side with pagination links in the HTML, then layer infinite scroll as a JS enhancement. Crawlers see paginated HTML; users get seamless scrolling.

---

## 13. Lazy Loading Images

Lazy loading below-the-fold images improves LCP and reduces payload, but incorrect implementation hides images from crawlers.

```html
<!-- Hero image: NEVER lazy-load, it is the LCP element -->
<img src="lead-photo.webp" alt="..." width="1200" height="630"
     loading="eager" fetchpriority="high">

<!-- Below-fold images -->
<img src="photo-2.webp" alt="..." width="800" height="450"
     loading="lazy" decoding="async">
```

Always include `width` and `height` to prevent CLS. If using JS-based lazy loading libraries, add `<noscript>` fallbacks so Googlebot discovers images without JS execution.

---

## Quick Reference Checklist

| Area | Action |
|------|--------|
| Core Web Vitals | LCP < 2.5s, INP < 200ms, CLS < 0.1 |
| Hero image | Preload with `fetchpriority="high"`, never lazy-load |
| Image format | Serve WebP/AVIF with JPEG fallback |
| SSR | Deliver full HTML on first response |
| Robots meta | Include `max-image-preview:large` on all articles |
| Canonical | Self-referencing on every article page |
| Syndication | Partners use `noindex`, not cross-domain canonicals |
| Indexing API | Notify Google within seconds of publish |
| IndexNow | Notify Bing/Yandex in parallel with sitemaps |
| Sitemaps | Update `<lastmod>` within minutes of publish |
| Pagination | Use crawlable paginated URLs, not JS-only infinite scroll |
| Ads/embeds | Reserve space with explicit dimensions to prevent CLS |
| robots.txt | Block search, print, and deep pagination paths |


---

# Google News Sitemap Specifications

A Google News Sitemap is a specialized XML file that tells Google about your news articles and their metadata. It extends the standard sitemap protocol with news-specific tags, enabling faster discovery and indexing of time-sensitive content in Google News and Google Search.

This guide covers the official specification, required elements, formatting rules, and practical implementation details.

---

## How a News Sitemap Differs from a Regular Sitemap

| Aspect | Regular Sitemap | News Sitemap |
|---|---|---|
| Namespace | `sitemaps.org/schemas/sitemap/0.9` | Adds `google.com/schemas/sitemap-news/0.9` |
| Content scope | All indexable pages on the site | Only news articles from the last 48 hours |
| URL limit per file | 50,000 | 1,000 |
| Required metadata | `<loc>` (others optional) | `<loc>`, `<news:publication>`, `<news:publication_date>`, `<news:title>` |
| Freshness | No time constraint | Articles must be under 2 days old |
| Purpose | General crawl discovery | Fast indexing for news content |

You can either extend your existing sitemap with news-specific tags or maintain a separate news sitemap file. Most publishers choose a dedicated file for cleaner management.

---

## XML Namespace and Schema

The news sitemap uses two namespaces declared in the root `<urlset>` element:

```xml
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9"
        xmlns:news="http://www.google.com/schemas/sitemap-news/0.9">
```

The schemas are available at:

- Core sitemap: `https://www.sitemaps.org/schemas/sitemap/0.9/sitemap.xsd`
- News extension: `https://www.google.com/schemas/sitemap-news/0.9/sitemap-news.xsd`

---

## Required Elements

Every `<url>` entry in a news sitemap must contain these elements:

### `<loc>`

The full canonical URL of the article. Must match the URL visitors see in the browser.

### `<news:news>`

The parent container for all news-specific metadata. Each `<url>` has exactly one `<news:news>` block.

### `<news:publication>`

Contains two required child elements that identify the publisher:

- **`<news:name>`** -- The publication name. This must exactly match the name as it appears on your articles in news.google.com. Omit any trailing parentheticals.
- **`<news:language>`** -- The language of your publication as an ISO 639 code (2 or 3 letters). Use `zh-cn` for Simplified Chinese and `zh-tw` for Traditional Chinese.

### `<news:publication_date>`

The original date and time the article was published on your site. Do not use the time the article was added to the sitemap.

Accepted W3C date formats:

| Format | Example |
|---|---|
| Complete date | `2026-03-06` |
| Date + hours and minutes | `2026-03-06T14:30+05:30` |
| Date + hours, minutes, seconds | `2026-03-06T14:30:00+05:30` |
| Date + fractional seconds | `2026-03-06T14:30:00.0+05:30` |

The timezone designator (TZD) is either `Z` for UTC or an offset like `+05:30` or `-04:00`.

### `<news:title>`

The headline of the article. This should match the title displayed on the article page.

---

## Complete XML Example

```xml
<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9"
        xmlns:news="http://www.google.com/schemas/sitemap-news/0.9">
  <url>
    <loc>https://www.example.com/news/2026/03/merger-talks.html</loc>
    <news:news>
      <news:publication>
        <news:name>The Example Times</news:name>
        <news:language>en</news:language>
      </news:publication>
      <news:publication_date>2026-03-06T09:15:00Z</news:publication_date>
      <news:title>Companies A and B Enter Merger Talks</news:title>
    </news:news>
  </url>
  <url>
    <loc>https://www.example.com/news/2026/03/climate-report.html</loc>
    <news:news>
      <news:publication>
        <news:name>The Example Times</news:name>
        <news:language>en</news:language>
      </news:publication>
      <news:publication_date>2026-03-05T17:45:00Z</news:publication_date>
      <news:title>New Climate Report Shows Record Temperatures</news:title>
    </news:news>
  </url>
</urlset>
```

---

## The 48-Hour Freshness Rule

Google requires that a news sitemap only contains articles published within the last two days (48 hours). Once an article exceeds that age:

- Remove the `<url>` entry entirely from the news sitemap, **or**
- Keep the `<url>` but strip out the `<news:news>` metadata block

The article should still remain in your standard sitemap for regular indexing. The 48-hour rule applies only to the news sitemap.

Automate this cleanup. Most CMS plugins and custom scripts handle expiration automatically by checking the `publication_date` against the current time on each sitemap generation.

---

## The 1,000 URL Limit

A single news sitemap file can contain a maximum of 1,000 `<url>` entries with `<news:news>` tags. If your publication produces more than 1,000 articles in a 48-hour window, split them across multiple news sitemap files and reference them from a sitemap index.

---

## Sitemap Index Files for Large News Sites

When you need multiple news sitemaps, group them under a sitemap index file:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<sitemapindex xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
  <sitemap>
    <loc>https://www.example.com/news-sitemap-1.xml</loc>
    <lastmod>2026-03-06T10:00:00Z</lastmod>
  </sitemap>
  <sitemap>
    <loc>https://www.example.com/news-sitemap-2.xml</loc>
    <lastmod>2026-03-06T10:00:00Z</lastmod>
  </sitemap>
</sitemapindex>
```

A sitemap index can reference up to 50,000 individual sitemap files. For news publishers, organizing by date or category (e.g., `news-sitemap-2026-03-06.xml`) keeps things manageable.

You can also combine your regular sitemaps and news sitemaps under the same sitemap index file.

---

## Submitting Your News Sitemap to Google

There are three methods to notify Google about your news sitemap:

### 1. Google Search Console (recommended)

Navigate to **Sitemaps** in Google Search Console, enter the URL of your news sitemap (or sitemap index), and click Submit. This gives you submission status, error reports, and indexing statistics.

### 2. robots.txt

Add a `Sitemap` directive pointing to your news sitemap or sitemap index:

```
Sitemap: https://www.example.com/news-sitemap.xml
```

### 3. Ping endpoint

Send an HTTP GET request to notify Google directly:

```
https://www.google.com/ping?sitemap=https://www.example.com/news-sitemap.xml
```

For ongoing operations, use Google Search Console as your primary channel and robots.txt as a fallback. The ping method is useful for one-off notifications after publishing breaking news.

---

## Deprecated Tags (Do Not Use)

Google has removed support for several news sitemap tags that appear in older documentation and tutorials. Do not include these in your sitemap:

| Deprecated Tag | Status |
|---|---|
| `<news:keywords>` | Removed. Google ignores this tag. |
| `<news:stock_tickers>` | Removed. No longer processed. |
| `<news:genres>` | Removed. Previously used for PressRelease, Blog, etc. |
| `<news:access>` | Removed. Previously indicated subscription or registration content. |

Including deprecated tags will not cause errors, but they add unnecessary weight to your sitemap files. Strip them out for cleaner markup.

---

## Best Practices

**Automate sitemap generation.** Use your CMS, a plugin, or a custom script to rebuild the news sitemap each time an article is published. Manual updates are error-prone and slow.

**Update in place.** Do not create a new sitemap file for every article. Add new entries to the existing news sitemap and remove expired ones. Google monitors the file URL you submitted.

**Use original content only.** Include only URLs for articles you authored. Never list syndicated, aggregated, or republished content from other sources.

**Set accurate publication dates.** Use the actual time the article went live on your site. Do not backdate or use the sitemap generation time.

**Include timezone information.** Always provide a timezone designator in your datetime values. Using `2026-03-06T14:30:00` without a timezone is ambiguous and may cause incorrect indexing.

**Match your publication name exactly.** The value in `<news:name>` must match what Google News displays for your publication. A mismatch can prevent proper attribution.

**Keep URLs accessible.** Every URL in the sitemap must return a 200 status. Do not include URLs that 404, redirect, or require authentication.

**Use canonical URLs.** The `<loc>` value should be the same canonical URL referenced in the article's `<link rel="canonical">` tag.

---

## Common Mistakes

1. **Including articles older than 48 hours.** Google will ignore them and may flag your sitemap as having errors in Search Console.

2. **Exceeding the 1,000 URL limit.** Sitemaps with more than 1,000 news entries may be partially or fully rejected.

3. **Wrong publication name.** If `<news:name>` does not match your Google News listing, articles may not be attributed correctly.

4. **Using deprecated tags.** Adding `<news:keywords>` or `<news:genres>` clutters your sitemap without benefit.

5. **Missing namespace declaration.** Forgetting `xmlns:news="http://www.google.com/schemas/sitemap-news/0.9"` in the `<urlset>` tag makes all news elements invalid.

6. **Listing non-news pages.** Category pages, author bios, and tag archives do not belong in a news sitemap. Include only individual article URLs.

7. **Using sitemap generation time as publication date.** The `<news:publication_date>` must reflect when the article was first published, not when the sitemap was rebuilt.

8. **Not submitting the sitemap.** Creating the file is not enough. Submit it through Google Search Console or reference it in robots.txt so Google knows where to find it.

---

## Validation Checklist

Before submitting, verify these points:

- [ ] XML declaration is `<?xml version="1.0" encoding="UTF-8"?>`
- [ ] Both namespaces are declared in `<urlset>`
- [ ] Every `<url>` has `<loc>`, `<news:news>`, `<news:publication>`, `<news:publication_date>`, and `<news:title>`
- [ ] `<news:name>` matches your Google News publication name
- [ ] `<news:language>` uses a valid ISO 639 code
- [ ] All dates use W3C format with timezone designator
- [ ] No articles older than 48 hours
- [ ] Total entry count is under 1,000
- [ ] All URLs return HTTP 200
- [ ] No deprecated tags are present
- [ ] Sitemap is submitted in Google Search Console

---

## Further Reading

- [Create a News Sitemap -- Google Search Central](https://developers.google.com/search/docs/crawling-indexing/sitemaps/news-sitemap)
- [Google News Sitemap Schema (XSD)](https://www.google.com/schemas/sitemap-news/0.9/sitemap-news.xsd)
- [Sitemaps.org Protocol](https://www.sitemaps.org/protocol.html)
- [Google Publisher Center -- News Sitemap Errors](https://support.google.com/news/publisher-center/answer/9606470)


---

# News Site Architecture & URL Structure

## Why Architecture Matters for News SEO

Site architecture determines how search engines crawl, index, and rank your content. For news publishers, where thousands of articles are published weekly, a clear hierarchy ensures fast indexation, proper authority distribution, and strong topical signals. Poor architecture leads to orphaned pages, crawl budget waste, and diluted rankings.

---

## URL Structure Best Practices

### Core Principles

- Keep URLs under 60 characters when possible. Google truncates beyond 60-70 characters in search results.
- Use lowercase letters, hyphens between words, and no special characters.
- Include the primary keyword in the slug.
- Avoid parameter-heavy URLs (`?id=4827&cat=3`). Use clean, readable paths instead.

### Category-Based URL Patterns (Recommended)

Reflecting your site hierarchy in the URL helps both users and crawlers understand content relationships.

```
https://example.com/politics/senate-passes-climate-bill
https://example.com/technology/ai/openai-releases-new-model
https://example.com/sports/nfl/super-bowl-preview-2026
```

This mirrors how major publishers operate. The New York Times uses a `/section/` subfolder pattern, making it straightforward to organize and audit content by topic.

### Date-Based vs. Non-Date URLs

**Date-based format:**
```
https://example.com/2026/03/06/senate-passes-climate-bill
```

**Non-date format:**
```
https://example.com/politics/senate-passes-climate-bill
```

| Factor | Date-Based | Non-Date |
|---|---|---|
| Freshness signal | Users immediately see recency | Neutral -- no date bias |
| Evergreen potential | Older dates look stale even if content is updated | URL stays relevant indefinitely |
| URL length | Longer (adds /YYYY/MM/DD/) | Shorter, easier to share |
| Reorganization risk | Locked to publication date | Flexible; category changes are simpler |
| Best for | Breaking news, daily reporting | Analysis, guides, features, reference content |

**Recommendation:** Use category-based URLs as the default. Reserve date-based URLs only for time-sensitive daily news if your editorial workflow requires it. Many modern news sites (Vox, The Verge) have moved away from dates entirely.

---

## Content Siloing for Topical Authority

A content silo groups related articles under a shared topic to concentrate authority signals. Search engines interpret a cluster of interlinked content on one subject as deep expertise.

### Silo Structure for a News Site

```
/politics/                     (section landing page)
/politics/elections/           (subsection)
/politics/elections/2026-midterm-results
/politics/policy/
/politics/policy/infrastructure-bill-analysis
```

**Hard silos** use folder structure (URL paths) to enforce grouping. **Soft silos** use internal linking to associate content regardless of URL path. Most modern news sites combine both: folder-based sections with strategic cross-section linking.

### Implementation Rules

1. Define 5-10 primary sections aligned with your editorial beats.
2. Create subsections only when you have enough content (10+ articles) to justify them.
3. Link articles within the same silo to each other and up to the section page.
4. Limit cross-silo links to genuinely related content to avoid diluting topical focus.

---

## Topic Hub Pages (Pillar Pages)

A topic hub is a comprehensive page covering a broad subject that links out to individual articles (cluster pages) on subtopics. For news publishers, this is the equivalent of a live topic page.

### Examples

```
/politics/2026-midterm-elections    (hub page)
  -> /politics/elections/senate-race-results
  -> /politics/elections/house-key-races
  -> /politics/elections/voter-turnout-analysis

/technology/artificial-intelligence  (hub page)
  -> /technology/ai/openai-releases-new-model
  -> /technology/ai/eu-ai-regulation-update
  -> /technology/ai/ai-in-healthcare-2026
```

### Hub Page Content

Include a 300-800 word editorial overview, curated links to the most important cluster articles, and clear H2/H3 subheadings for subtopics. Update regularly as new stories publish. Hub pages rank for broad head terms ("artificial intelligence news") while cluster articles target long-tail queries.

---

## Internal Linking Strategy

### Link Frequency and Placement

Aim for 5-10 internal links per 2,000-word article. Place links contextually within body content, not just in sidebars or footers. Use descriptive anchor text with relevant keywords -- avoid generic phrases like "click here" or "read more."

### Linking Patterns for News Sites

1. **Article to section page:** Every article links back to its parent section.
2. **Article to related articles:** 2-4 contextual links to related stories within the same silo.
3. **Section page to top articles:** Section pages feature the most important current articles.
4. **Hub page to cluster articles:** Bidirectional links between hub and cluster content.
5. **Homepage to section pages:** Persistent navigation plus featured story links.

### Orphan Page Prevention

Audit regularly for articles with zero incoming internal links. These are invisible to crawlers relying on link discovery. Integrate them by linking from newer articles or adding them to relevant section and tag pages.

---

## Breadcrumb Navigation and Schema

Breadcrumbs show the user's position in the site hierarchy and provide crawlable internal links back up the chain.

### Visual Breadcrumb Example

```
Home > Politics > Elections > Senate Passes Climate Bill
```

### BreadcrumbList Schema (JSON-LD)

```json
{
  "@context": "https://schema.org",
  "@type": "BreadcrumbList",
  "itemListElement": [
    { "@type": "ListItem", "position": 1, "name": "Home", "item": "https://example.com/" },
    { "@type": "ListItem", "position": 2, "name": "Politics", "item": "https://example.com/politics/" },
    { "@type": "ListItem", "position": 3, "name": "Elections", "item": "https://example.com/politics/elections/" },
    { "@type": "ListItem", "position": 4, "name": "Senate Passes Climate Bill" }
  ]
}
```

When implemented, Google displays the breadcrumb path in search result snippets instead of the raw URL, improving click-through rates.

---

## Tag Pages and Category Pages

### Category Pages

Category pages (section pages) are high-value SEO assets. They can rank for competitive head terms like "technology news" or "sports news." Optimize them with:

- A unique H1 and 100-200 words of editorial intro text.
- Curated article listings (not just a reverse-chronological dump).
- Internal links to key subsections and hub pages.

### Tag Pages

Tags group content across categories around specific entities or topics (e.g., "climate change," "Elon Musk"). They build topical authority when managed carefully.

**Tag page rules:**

- Only create tags that will accumulate 5+ articles. Thin tag pages with 1-2 articles hurt SEO.
- Apply `noindex` to low-value or duplicate tag pages that overlap with category pages.
- Use controlled vocabularies -- restrict tag creation to editors, not open-ended contributor input.
- Reflect tags in the URL: `/tags/climate-change/`

---

## Pagination vs. Infinite Scroll

Pagination is the clear winner for news site SEO. Search engine crawlers cannot reliably trigger JavaScript-based infinite scroll, meaning dynamically loaded content may never get indexed.

| Factor | Pagination | Infinite Scroll |
|---|---|---|
| Crawlability | Each page has a static URL | Content hidden behind JS events |
| Indexation | Reliable | Unreliable for content below fold |
| Page speed | Fast per-page loads | Degrades as content accumulates |
| User navigation | Can jump to specific pages | Must scroll sequentially |
| Ad revenue | Predictable ad slots per page | Complex ad injection |

**Implementation:** Use `rel="next"` and `rel="prev"` link elements. Provide clear numbered pagination with 15-25 articles per page. If you must use infinite scroll for UX reasons, implement a hybrid approach with static paginated URLs (`?page=2`) that crawlers can follow.

---

## Homepage Optimization

The homepage is the highest-authority page on a news site. It passes the most link equity and gets crawled most frequently.

### Homepage Architecture Checklist

- **Single H1** with your site name or primary keyword.
- **Persistent section navigation** linking to all major categories.
- **Featured stories** with links that rotate as news develops.
- **Section blocks** showing 3-5 recent articles from each major category.
- **Trending/popular widget** surfacing high-engagement content.
- Links to hub pages and special coverage when relevant.

Avoid making the homepage excessively long. Content that requires multiple scrolls to reach gets less crawl priority and fewer user clicks.

---

## Section Pages and Landing Pages

Section landing pages (`/politics/`, `/technology/`, `/sports/`) serve as the top-level entry point for each content vertical. They are second in authority only to the homepage.

### Optimization Priorities

1. Unique meta title and description targeting the section's primary keyword.
2. Editorial intro paragraph (not just an article feed).
3. Subsection navigation (e.g., Politics > Elections | Policy | Congress).
4. Mix of latest articles and editorially curated "must read" content.
5. Links to the section's hub/pillar pages.

---

## Mobile Navigation Patterns

With mobile driving over 60% of news traffic and Google using mobile-first indexing, mobile navigation is a ranking factor.

### Key Patterns

- **Hamburger menu** for full section navigation. Keep it to two levels maximum.
- **Bottom navigation bar** for the 4-5 most-used sections (Home, Trending, Search, Sections, My Feed).
- **Sticky header** with the site logo and a compact search icon.
- **Swipeable section tabs** below the header for quick category switching.

### Mobile Navigation Rules

- All menu items must be tappable targets of at least 48x48 pixels.
- Critical content should be reachable in 2 taps or fewer.
- Navigation must be crawlable by Googlebot -- no content behind interactions that bots cannot execute.
- Test with one-handed use; 49% of users navigate with a single thumb.

---

## Site Speed Architecture

Page speed is a confirmed ranking factor and directly impacts Core Web Vitals scores. For news sites with heavy media content, infrastructure choices are critical.

### CDN Configuration

Serve all static assets (images, CSS, JS, fonts) through a CDN. Edge caching can reduce response times from 500ms to under 50ms. Set Cache-Control headers by content type:

| Content Type | TTL |
|---|---|
| Hashed static assets, fonts | 1 year |
| Images | 1-24 hours |
| Article HTML | 1-5 minutes (stale-while-revalidate) |
| Homepage / section pages | 30-60 seconds |

### Caching Strategy

- **Browser cache:** Set long TTLs for versioned assets.
- **Edge cache (CDN):** Short TTLs for HTML, long for static files.
- **Origin cache (Varnish/Redis):** Cache database queries and API responses.
- Use `stale-while-revalidate` headers so users get cached content instantly while the CDN refreshes in the background.

### Additional Speed Measures

- Lazy-load images below the fold and use responsive images with `srcset`.
- Preload critical CSS and fonts. Defer non-essential JavaScript (analytics, ad scripts).
- Implement AMP or signed exchanges for Google News surfaces where applicable.

---

## Architecture Audit Checklist

- [ ] Every article is reachable within 3 clicks from the homepage.
- [ ] All articles have at least one incoming internal link.
- [ ] Section pages have unique meta titles, H1s, and intro content.
- [ ] BreadcrumbList schema is implemented on all article and section pages.
- [ ] Tag pages with fewer than 5 articles are noindexed.
- [ ] Pagination uses static URLs with rel next/prev.
- [ ] Mobile navigation is crawlable and passes the 2-tap test.
- [ ] CDN is configured with appropriate TTLs for each content type.
- [ ] XML sitemaps are segmented by section and updated in real time.
- [ ] Hub/pillar pages exist for every major ongoing topic.
