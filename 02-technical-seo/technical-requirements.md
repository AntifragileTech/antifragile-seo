# Technical SEO Requirements

> Crawling, indexing, Core Web Vitals, site architecture, and performance.


---

# Technical SEO Requirements for SaaS Websites

> **Scope:** Comprehensive technical SEO implementation guide covering crawling, indexing, performance, architecture, and advanced techniques

---

## Table of Contents

1. [Crawling and Indexing Fundamentals](#1-crawling-and-indexing-fundamentals)
2. [Site Speed Optimization and Core Web Vitals](#2-site-speed-optimization-and-core-web-vitals)
3. [URL Structure Best Practices](#3-url-structure-best-practices)
4. [HTTPS/SSL Requirements](#4-httpsssl-requirements)
5. [XML Sitemaps Advanced Techniques](#5-xml-sitemaps-advanced-techniques)
6. [Robots.txt Advanced Configuration](#6-robotstxt-advanced-configuration)
7. [Canonical Tags and Duplicate Content](#7-canonical-tags-and-duplicate-content)
8. [Hreflang for International SaaS](#8-hreflang-for-international-saas)
9. [Log File Analysis](#9-log-file-analysis)
10. [Server-Side Rendering vs Client-Side Rendering](#10-server-side-rendering-vs-client-side-rendering)
11. [Edge SEO Techniques](#11-edge-seo-techniques)
12. [CDN Configuration for SEO](#12-cdn-configuration-for-seo)

---

## 1. Crawling and Indexing Fundamentals

### How Search Engines Discover SaaS Pages

Search engine crawlers (Googlebot, Bingbot, etc.) discover pages through three primary mechanisms: following links from already-known pages, processing submitted sitemaps, and using URL lists from browser data (Chrome Usage Statistics for Google). For SaaS websites, crawl efficiency is critical because:

- **Application pages** (behind login) must be blocked from crawling
- **Marketing pages** (landing pages, blog, docs) must be prioritized
- **Dynamic content** (pricing tiers, feature comparisons) must be rendered correctly

### Crawl Budget Management

Crawl budget is defined by two components:

- **Crawl Rate Limit:** The maximum fetching rate Googlebot can use without overloading your server
- **Crawl Demand:** How much Google wants to crawl based on page popularity and staleness

#### Optimizing Crawl Budget for SaaS

```python
# Example: Monitoring crawl budget via server logs
# Parse Nginx access logs for Googlebot requests

import re
from collections import Counter, defaultdict
from datetime import datetime

GOOGLEBOT_PATTERN = re.compile(r'Googlebot|googlebot|Google-InspectionTool')

def analyze_crawl_budget(log_file_path):
    """Analyze server logs for Googlebot crawl patterns."""
    crawl_data = defaultdict(list)
    status_codes = Counter()
    urls_crawled = Counter()

    with open(log_file_path, 'r') as f:
        for line in f:
            if GOOGLEBOT_PATTERN.search(line):
                # Extract timestamp, URL, status code
                match = re.search(
                    r'\[(\d{2}/\w+/\d{4}:\d{2}:\d{2}:\d{2})',
                    line
                )
                url_match = re.search(r'"GET\s+(\S+)', line)
                status_match = re.search(r'"\s+(\d{3})\s+', line)

                if match and url_match and status_match:
                    timestamp = match.group(1)
                    url = url_match.group(1)
                    status = int(status_match.group(1))

                    hour = timestamp.split(':')[1]
                    crawl_data[hour].append(url)
                    status_codes[status] += 1
                    urls_crawled[url] += 1

    return {
        'hourly_distribution': {k: len(v) for k, v in crawl_data.items()},
        'status_codes': dict(status_codes),
        'top_crawled_urls': urls_crawled.most_common(20),
        'total_crawls': sum(status_codes.values()),
        'wasted_crawls': status_codes.get(404, 0) + status_codes.get(301, 0)
    }
```

#### Key Crawl Budget Rules for SaaS

| Action | Impact |
|--------|--------|
| Remove soft 404 pages | Recovers wasted crawl budget |
| Fix redirect chains (>2 hops) | Prevents crawl drop-off |
| Block faceted navigation parameters | Eliminates duplicate crawling |
| Serve fresh XML sitemaps | Directs crawlers to priority pages |
| Maintain < 500ms server response | Increases crawl rate limit |
| Eliminate duplicate content | Prevents index bloat |

### Indexing Controls

SaaS websites must use precise indexing directives:

```html
<!-- Allow indexing (default behavior) -->
<meta name="robots" content="index, follow">

<!-- Block indexing of app dashboard pages -->
<meta name="robots" content="noindex, nofollow">

<!-- Allow indexing but prevent link equity flow -->
<meta name="robots" content="index, nofollow">

<!-- Prevent caching of dynamically priced pages -->
<meta name="robots" content="noindex, noarchive">

<!-- HTTP Header approach for non-HTML resources (PDFs, images) -->
<!-- X-Robots-Tag: noindex, nofollow -->
```

#### Using the Indexing API for SaaS

For SaaS sites with frequently changing content (changelogs, release notes, status pages), Google's Indexing API provides near-instant indexing:

```javascript
// Google Indexing API - Notify Google of new/updated pages
const { google } = require('googleapis');

async function requestIndexing(url, type = 'URL_UPDATED') {
  const auth = new google.auth.GoogleAuth({
    keyFile: './service-account-key.json',
    scopes: ['https://www.googleapis.com/auth/indexing'],
  });

  const indexing = google.indexing({ version: 'v3', auth });

  try {
    const result = await indexing.urlNotifications.publish({
      requestBody: {
        url: url,
        type: type, // 'URL_UPDATED' or 'URL_DELETED'
      },
    });
    console.log(`Indexing requested for ${url}: ${result.status}`);
    return result;
  } catch (error) {
    console.error(`Indexing failed for ${url}:`, error.message);
  }
}

// Batch notify for new feature release pages
const newPages = [
  'https://yoursaas.com/changelog/v4-release',
  'https://yoursaas.com/features/ai-automation',
  'https://yoursaas.com/blog/introducing-v4',
];

newPages.forEach(url => requestIndexing(url));
```

---

## 2. Site Speed Optimization and Core Web Vitals

### Core Web Vitals Metrics

Google's Core Web Vitals are the primary page experience ranking signals. As of 2025-2026, the three metrics are:

| Metric | What It Measures | Good | Needs Improvement | Poor |
|--------|-----------------|------|-------------------|------|
| **LCP** (Largest Contentful Paint) | Loading performance | <= 2.5s | <= 4.0s | > 4.0s |
| **INP** (Interaction to Next Paint) | Responsiveness | <= 200ms | <= 500ms | > 500ms |
| **CLS** (Cumulative Layout Shift) | Visual stability | <= 0.1 | <= 0.25 | > 0.25 |

**INP (Interaction to Next Paint)** replaced FID (First Input Delay) as of March 2024 and measures the latency of all interactions throughout the page lifecycle, not just the first input.

### LCP Optimization for SaaS

```html
<!-- Preload the LCP element (hero image or heading font) -->
<link rel="preload" as="image" href="/images/hero-dashboard.webp"
      fetchpriority="high">

<!-- Preload critical fonts -->
<link rel="preload" as="font" type="font/woff2"
      href="/fonts/inter-var.woff2" crossorigin>

<!-- Preconnect to critical third-party origins -->
<link rel="preconnect" href="https://cdn.yoursaas.com">
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="dns-prefetch" href="https://analytics.yoursaas.com">
```

```nginx
# Nginx: Enable Brotli compression (superior to gzip)
brotli on;
brotli_comp_level 6;
brotli_types text/plain text/css application/json application/javascript
             text/xml application/xml application/xml+rss text/javascript
             image/svg+xml;

# Enable gzip as fallback
gzip on;
gzip_vary on;
gzip_comp_level 6;
gzip_types text/plain text/css application/json application/javascript
           text/xml application/xml text/javascript image/svg+xml;

# Cache static assets aggressively
location ~* \.(js|css|png|jpg|jpeg|gif|ico|svg|woff2|webp|avif)$ {
    expires 1y;
    add_header Cache-Control "public, immutable";
    add_header Vary "Accept-Encoding";
}
```

### INP Optimization

INP is particularly challenging for SaaS marketing sites with complex interactive demos:

```javascript
// Break up long tasks to improve INP
// BAD: Single long-running task blocks main thread
function processLargeDataset(data) {
  data.forEach(item => heavyComputation(item)); // Blocks for 800ms+
}

// GOOD: Yield to the main thread using scheduler.yield()
async function processLargeDatasetOptimized(data) {
  const chunks = chunkArray(data, 50);

  for (const chunk of chunks) {
    chunk.forEach(item => heavyComputation(item));

    // Yield to the main thread between chunks
    if ('scheduler' in window && 'yield' in scheduler) {
      await scheduler.yield();
    } else {
      await new Promise(resolve => setTimeout(resolve, 0));
    }
  }
}

// Use requestIdleCallback for non-critical work
function loadNonCriticalFeatures() {
  requestIdleCallback(() => {
    import('./analytics.js');
    import('./chatwidget.js');
    import('./feature-tour.js');
  }, { timeout: 3000 });
}

// Debounce expensive event handlers
function debounce(fn, delay) {
  let timer;
  return (...args) => {
    clearTimeout(timer);
    timer = setTimeout(() => fn(...args), delay);
  };
}

// Attach debounced handlers to interactive elements
document.querySelector('.pricing-calculator')
  .addEventListener('input', debounce(recalculatePricing, 150));
```

### CLS Optimization

```css
/* Reserve space for dynamic content to prevent layout shifts */

/* Always set dimensions on images and videos */
img, video {
  width: 100%;
  height: auto;
  aspect-ratio: 16 / 9; /* Prevents CLS before image loads */
}

/* Reserve space for ad slots or dynamic banners */
.announcement-banner {
  min-height: 48px;
  contain: layout;
}

/* Prevent font-swap CLS */
@font-face {
  font-family: 'Inter';
  src: url('/fonts/inter-var.woff2') format('woff2');
  font-display: optional; /* Prevents FOUT-induced CLS */
  size-adjust: 107%;      /* Matches fallback font metrics */
  ascent-override: 90%;
  descent-override: 22%;
  line-gap-override: 0%;
}

/* Contain intrinsic size for lazy-loaded elements */
.feature-card {
  contain-intrinsic-size: 0 400px;
  content-visibility: auto;
}
```

### Performance Budget for SaaS Marketing Sites

```json
{
  "budgets": [
    {
      "resourceSizes": [
        { "resourceType": "document", "budget": 50 },
        { "resourceType": "script", "budget": 200 },
        { "resourceType": "stylesheet", "budget": 50 },
        { "resourceType": "image", "budget": 300 },
        { "resourceType": "font", "budget": 100 },
        { "resourceType": "total", "budget": 600 },
        { "resourceType": "third-party", "budget": 100 }
      ],
      "resourceCounts": [
        { "resourceType": "script", "budget": 15 },
        { "resourceType": "stylesheet", "budget": 5 },
        { "resourceType": "third-party", "budget": 8 }
      ],
      "timings": [
        { "metric": "largest-contentful-paint", "budget": 2500 },
        { "metric": "interactive", "budget": 3500 },
        { "metric": "cumulative-layout-shift", "budget": 0.1 },
        { "metric": "total-blocking-time", "budget": 200 }
      ]
    }
  ]
}
```

---

## 3. URL Structure Best Practices

### SaaS URL Architecture

A clean URL hierarchy is essential for crawlers and users:

```
# Marketing Site Structure
https://yoursaas.com/                          # Homepage
https://yoursaas.com/features/                 # Features hub
https://yoursaas.com/features/analytics/       # Individual feature
https://yoursaas.com/pricing/                  # Pricing page
https://yoursaas.com/blog/                     # Blog index
https://yoursaas.com/blog/category/growth/     # Blog category
https://yoursaas.com/blog/how-to-automate/     # Blog post
https://yoursaas.com/docs/                     # Documentation hub
https://yoursaas.com/docs/api/authentication/  # API doc page
https://yoursaas.com/customers/                # Case studies hub
https://yoursaas.com/customers/acme-corp/      # Individual case study
https://yoursaas.com/integrations/             # Integrations hub
https://yoursaas.com/integrations/salesforce/  # Integration page
https://yoursaas.com/changelog/                # Changelog
https://yoursaas.com/compare/competitor-name/  # Comparison page

# Application (blocked from indexing)
https://app.yoursaas.com/dashboard/
https://app.yoursaas.com/settings/

# API (blocked from indexing)
https://api.yoursaas.com/v2/
```

### URL Rules

```nginx
# Nginx: Enforce trailing slash consistency (with trailing slash)
rewrite ^([^.]*[^/])$ $1/ permanent;

# Enforce lowercase URLs
location ~ [A-Z] {
    rewrite ^(.*)$ $scheme://$host$uri permanent;
}

# Remove index.html / index.php
rewrite ^(.*)/index\.(html|php)$ $1/ permanent;

# Remove query parameters that create duplicates
if ($args ~* "^utm_") {
    rewrite ^(.*)$ $1? permanent;
}
```

### URL Parameter Handling

```html
<!-- For pages with filtering/sorting parameters that create duplicate content -->
<!-- Signal the canonical (parameterless) version -->
<link rel="canonical" href="https://yoursaas.com/integrations/">

<!-- In Google Search Console: configure URL parameters -->
<!-- Mark the following as non-content-changing:
     - sort (passive parameter)
     - view (passive parameter)
     - ref (tracking parameter)
     - utm_source, utm_medium, utm_campaign (tracking parameters)
-->
```

### Pagination URL Patterns

```html
<!-- Page 1 (canonical to self, no rel=prev) -->
<link rel="canonical" href="https://yoursaas.com/blog/">
<link rel="next" href="https://yoursaas.com/blog/page/2/">

<!-- Page 2 -->
<link rel="canonical" href="https://yoursaas.com/blog/page/2/">
<link rel="prev" href="https://yoursaas.com/blog/">
<link rel="next" href="https://yoursaas.com/blog/page/3/">

<!-- Last page -->
<link rel="canonical" href="https://yoursaas.com/blog/page/12/">
<link rel="prev" href="https://yoursaas.com/blog/page/11/">
```

---

## 4. HTTPS/SSL Requirements

### TLS Configuration for SaaS

HTTPS is a confirmed ranking signal. SaaS websites must implement TLS correctly across all subdomains:

```nginx
# Nginx: Modern TLS configuration
server {
    listen 443 ssl http2;
    listen [::]:443 ssl http2;
    server_name yoursaas.com www.yoursaas.com;

    # TLS 1.2 minimum, TLS 1.3 preferred
    ssl_protocols TLSv1.2 TLSv1.3;

    # Modern cipher suite
    ssl_ciphers 'ECDHE-ECDSA-AES128-GCM-SHA256:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-ECDSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-GCM-SHA384:ECDHE-ECDSA-CHACHA20-POLY1305:ECDHE-RSA-CHACHA20-POLY1305';
    ssl_prefer_server_ciphers off;

    # Certificate and key
    ssl_certificate /etc/letsencrypt/live/yoursaas.com/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/yoursaas.com/privkey.pem;

    # OCSP Stapling
    ssl_stapling on;
    ssl_stapling_verify on;
    ssl_trusted_certificate /etc/letsencrypt/live/yoursaas.com/chain.pem;
    resolver 8.8.8.8 8.8.4.4 valid=300s;
    resolver_timeout 5s;

    # HSTS - Tell browsers to always use HTTPS
    add_header Strict-Transport-Security
        "max-age=63072000; includeSubDomains; preload" always;

    # Security headers
    add_header X-Content-Type-Options "nosniff" always;
    add_header X-Frame-Options "SAMEORIGIN" always;
    add_header Referrer-Policy "strict-origin-when-cross-origin" always;
    add_header Permissions-Policy
        "camera=(), microphone=(), geolocation=()" always;
}

# Redirect all HTTP to HTTPS
server {
    listen 80;
    listen [::]:80;
    server_name yoursaas.com www.yoursaas.com;
    return 301 https://yoursaas.com$request_uri;
}

# Redirect www to non-www (or vice versa - pick one)
server {
    listen 443 ssl http2;
    server_name www.yoursaas.com;
    ssl_certificate /etc/letsencrypt/live/yoursaas.com/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/yoursaas.com/privkey.pem;
    return 301 https://yoursaas.com$request_uri;
}
```

### Mixed Content Audit

```javascript
// Script to detect mixed content issues across a SaaS site
const puppeteer = require('puppeteer');

async function auditMixedContent(urls) {
  const browser = await puppeteer.launch();
  const results = [];

  for (const url of urls) {
    const page = await browser.newPage();
    const mixedContentIssues = [];

    page.on('requestfailed', request => {
      if (request.url().startsWith('http://') &&
          page.url().startsWith('https://')) {
        mixedContentIssues.push({
          type: 'blocked',
          resource: request.url(),
          resourceType: request.resourceType()
        });
      }
    });

    page.on('console', msg => {
      if (msg.text().includes('Mixed Content')) {
        mixedContentIssues.push({
          type: 'warning',
          message: msg.text()
        });
      }
    });

    await page.goto(url, { waitUntil: 'networkidle0' });
    results.push({ url, issues: mixedContentIssues });
    await page.close();
  }

  await browser.close();
  return results;
}
```

---

## 5. XML Sitemaps Advanced Techniques

### Multi-Sitemap Architecture for SaaS

Large SaaS sites should use a sitemap index file pointing to segmented sitemaps:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<sitemapindex xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
  <!-- Core marketing pages -->
  <sitemap>
    <loc>https://yoursaas.com/sitemaps/pages-sitemap.xml</loc>
    <lastmod>2026-02-15</lastmod>
  </sitemap>

  <!-- Blog posts -->
  <sitemap>
    <loc>https://yoursaas.com/sitemaps/blog-sitemap.xml</loc>
    <lastmod>2026-02-17</lastmod>
  </sitemap>

  <!-- Documentation -->
  <sitemap>
    <loc>https://yoursaas.com/sitemaps/docs-sitemap.xml</loc>
    <lastmod>2026-02-10</lastmod>
  </sitemap>

  <!-- Integration pages -->
  <sitemap>
    <loc>https://yoursaas.com/sitemaps/integrations-sitemap.xml</loc>
    <lastmod>2026-01-28</lastmod>
  </sitemap>

  <!-- Customer case studies -->
  <sitemap>
    <loc>https://yoursaas.com/sitemaps/customers-sitemap.xml</loc>
    <lastmod>2026-02-01</lastmod>
  </sitemap>

  <!-- Changelog/release notes -->
  <sitemap>
    <loc>https://yoursaas.com/sitemaps/changelog-sitemap.xml</loc>
    <lastmod>2026-02-17</lastmod>
  </sitemap>

  <!-- Comparison/alternative pages -->
  <sitemap>
    <loc>https://yoursaas.com/sitemaps/compare-sitemap.xml</loc>
    <lastmod>2026-02-05</lastmod>
  </sitemap>

  <!-- Image sitemap -->
  <sitemap>
    <loc>https://yoursaas.com/sitemaps/images-sitemap.xml</loc>
    <lastmod>2026-02-12</lastmod>
  </sitemap>

  <!-- Video sitemap -->
  <sitemap>
    <loc>https://yoursaas.com/sitemaps/video-sitemap.xml</loc>
    <lastmod>2026-01-20</lastmod>
  </sitemap>
</sitemapindex>
```

### Dynamic Sitemap Generation

```javascript
// Node.js: Dynamic sitemap generation for SaaS
const { SitemapStream, streamToPromise } = require('sitemap');
const { createGzip } = require('zlib');

async function generateBlogSitemap(req, res) {
  res.header('Content-Type', 'application/xml');
  res.header('Content-Encoding', 'gzip');

  const smStream = new SitemapStream({
    hostname: 'https://yoursaas.com'
  });
  const pipeline = smStream.pipe(createGzip());

  // Fetch all published blog posts from database
  const posts = await db.posts.findAll({
    where: { status: 'published' },
    order: [['updatedAt', 'DESC']]
  });

  posts.forEach(post => {
    smStream.write({
      url: `/blog/${post.slug}/`,
      lastmod: post.updatedAt.toISOString(),
      changefreq: calculateChangeFreq(post),
      priority: calculatePriority(post),
      img: post.featuredImage ? [{
        url: post.featuredImage,
        title: post.title,
        caption: post.excerpt
      }] : []
    });
  });

  smStream.end();
  const sitemapBuffer = await streamToPromise(pipeline);
  res.send(sitemapBuffer);
}

function calculateChangeFreq(post) {
  const daysSinceUpdate = (Date.now() - post.updatedAt) / (1000 * 60 * 60 * 24);
  if (daysSinceUpdate < 7) return 'daily';
  if (daysSinceUpdate < 30) return 'weekly';
  if (daysSinceUpdate < 180) return 'monthly';
  return 'yearly';
}

function calculatePriority(post) {
  // Boost pillar content and high-traffic posts
  if (post.isPillar) return 0.9;
  if (post.monthlyViews > 5000) return 0.8;
  if (post.monthlyViews > 1000) return 0.7;
  return 0.5;
}
```

### Video Sitemap for SaaS Product Demos

```xml
<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9"
        xmlns:video="http://www.google.com/schemas/sitemap-video/1.1">
  <url>
    <loc>https://yoursaas.com/features/analytics/</loc>
    <video:video>
      <video:thumbnail_loc>
        https://cdn.yoursaas.com/videos/analytics-thumb.jpg
      </video:thumbnail_loc>
      <video:title>Product Analytics Dashboard Walkthrough</video:title>
      <video:description>
        Learn how to use the analytics dashboard to track key metrics
        and generate custom reports for your team.
      </video:description>
      <video:content_loc>
        https://cdn.yoursaas.com/videos/analytics-demo.mp4
      </video:content_loc>
      <video:duration>245</video:duration>
      <video:publication_date>2026-01-15T08:00:00+00:00</video:publication_date>
      <video:family_friendly>yes</video:family_friendly>
      <video:tag>SaaS analytics</video:tag>
      <video:tag>dashboard tutorial</video:tag>
      <video:tag>product demo</video:tag>
    </video:video>
  </url>
</urlset>
```

---

## 6. Robots.txt Advanced Configuration

### Comprehensive Robots.txt for SaaS

```txt
# robots.txt for SaaS website
# Last updated: 2026-02-17

# ============================================
# DEFAULT RULES (all crawlers)
# ============================================
User-agent: *

# Block application/dashboard pages
Disallow: /app/
Disallow: /dashboard/
Disallow: /settings/
Disallow: /account/
Disallow: /admin/
Disallow: /internal/

# Block authentication flows
Disallow: /login
Disallow: /signup
Disallow: /register
Disallow: /forgot-password
Disallow: /reset-password
Disallow: /verify-email
Disallow: /oauth/
Disallow: /sso/

# Block API endpoints
Disallow: /api/
Disallow: /graphql
Disallow: /webhook/

# Block search results (creates infinite crawl paths)
Disallow: /search?
Disallow: /search/

# Block user-generated content pages that are thin
Disallow: /user/
Disallow: /profile/

# Block utility pages
Disallow: /thank-you
Disallow: /confirmation
Disallow: /unsubscribe
Disallow: /preview/
Disallow: /draft/

# Block duplicate parameter pages
Disallow: /*?sort=
Disallow: /*?filter=
Disallow: /*?ref=
Disallow: /*?utm_
Disallow: /*&utm_

# Block staging/development assets
Disallow: /_next/       # Next.js build artifacts
Disallow: /__/          # Firebase hosting
Disallow: /.well-known/ # Unless needed for verification

# ============================================
# GOOGLEBOT-SPECIFIC RULES
# ============================================
User-agent: Googlebot

# Allow important JavaScript and CSS for rendering
Allow: /assets/*.js
Allow: /assets/*.css
Allow: /_next/static/

# Block heavy resources that waste crawl budget
Disallow: /assets/videos/
Disallow: /downloads/*.zip

# ============================================
# AI CRAWLERS (control AI training data access)
# ============================================
User-agent: GPTBot
Disallow: /

User-agent: ChatGPT-User
Disallow: /

User-agent: CCBot
Disallow: /

User-agent: anthropic-ai
Disallow: /

User-agent: Claude-Web
Disallow: /

User-agent: Google-Extended
Disallow: /

User-agent: Bytespider
Disallow: /

User-agent: PerplexityBot
Disallow: /

# ============================================
# AGGRESSIVE/MALICIOUS BOTS
# ============================================
User-agent: AhrefsBot
Crawl-delay: 10

User-agent: SemrushBot
Crawl-delay: 10

User-agent: DotBot
Disallow: /

User-agent: MJ12bot
Disallow: /

# ============================================
# SITEMAPS
# ============================================
Sitemap: https://yoursaas.com/sitemaps/sitemap-index.xml
```

### Robots.txt Testing

```bash
#!/bin/bash
# Test robots.txt rules against specific URLs

DOMAIN="https://yoursaas.com"
ROBOTS_URL="${DOMAIN}/robots.txt"

# URLs that SHOULD be crawlable
ALLOWED_URLS=(
  "/"
  "/features/"
  "/features/analytics/"
  "/pricing/"
  "/blog/"
  "/blog/seo-guide/"
  "/docs/"
  "/integrations/"
  "/customers/acme/"
  "/changelog/"
)

# URLs that SHOULD be blocked
BLOCKED_URLS=(
  "/app/"
  "/dashboard/"
  "/login"
  "/signup"
  "/api/v2/users"
  "/search?q=test"
  "/settings/"
  "/admin/"
)

echo "Testing robots.txt rules..."
echo "=========================="

for url in "${ALLOWED_URLS[@]}"; do
  echo "SHOULD ALLOW: ${DOMAIN}${url}"
done

echo ""

for url in "${BLOCKED_URLS[@]}"; do
  echo "SHOULD BLOCK: ${DOMAIN}${url}"
done

echo ""
echo "Validate at: https://www.google.com/webmasters/tools/robots-testing-tool"
```

---

## 7. Canonical Tags and Duplicate Content

### Canonical Implementation Patterns for SaaS

SaaS websites frequently generate duplicate content through URL parameters, pagination, localized variations, and HTTP/HTTPS or www/non-www variants.

```html
<!-- Self-referencing canonical (every indexable page must have one) -->
<link rel="canonical" href="https://yoursaas.com/features/analytics/">

<!-- Cross-domain canonical (if content exists on multiple domains) -->
<link rel="canonical" href="https://yoursaas.com/blog/growth-guide/">

<!-- Canonical with trailing slash consistency -->
<!-- WRONG: Mixing trailing/non-trailing slash -->
<!-- <link rel="canonical" href="https://yoursaas.com/pricing"> -->
<!-- RIGHT: Consistent trailing slash -->
<link rel="canonical" href="https://yoursaas.com/pricing/">
```

### Canonical Strategy for Common SaaS Scenarios

```javascript
// Next.js: Dynamic canonical tag generation
// pages/_app.js or app/layout.tsx

function generateCanonical(path, locale) {
  const baseUrl = 'https://yoursaas.com';
  const cleanPath = path
    .split('?')[0]          // Remove query parameters
    .replace(/\/+$/, '/')   // Normalize trailing slash
    .toLowerCase();          // Enforce lowercase

  // For default locale, no prefix
  if (locale === 'en') {
    return `${baseUrl}${cleanPath}`;
  }

  // For other locales, include locale prefix
  return `${baseUrl}/${locale}${cleanPath}`;
}

// In your page component (Next.js App Router)
export async function generateMetadata({ params, searchParams }) {
  const canonical = generateCanonical(
    `/blog/${params.slug}/`,
    params.locale || 'en'
  );

  return {
    alternates: {
      canonical: canonical,
      languages: {
        'en': `https://yoursaas.com/blog/${params.slug}/`,
        'de': `https://yoursaas.com/de/blog/${params.slug}/`,
        'fr': `https://yoursaas.com/fr/blog/${params.slug}/`,
        'ja': `https://yoursaas.com/ja/blog/${params.slug}/`,
      }
    }
  };
}
```

### Duplicate Content Prevention Checklist

| Issue | Solution |
|-------|----------|
| HTTP + HTTPS versions | 301 redirect HTTP to HTTPS |
| www + non-www versions | 301 redirect to chosen variant |
| Trailing slash inconsistency | Server-level enforcement + canonical |
| URL parameters (sort, filter) | Canonical to parameterless URL |
| Pagination pages | Self-referencing canonical per page |
| Print-friendly pages | Canonical to original page |
| AMP pages | Canonical to non-AMP version |
| Localized content (same language) | Canonical to primary version |
| Session IDs in URLs | Canonical + server-side session handling |
| Case variations (/Page vs /page) | 301 redirect + canonical |

### HTTP Header Canonical for Non-HTML Resources

```nginx
# For PDFs, images, and other non-HTML resources
location ~* \.pdf$ {
    add_header Link '<https://yoursaas.com/resources/whitepaper.pdf>; rel="canonical"';
}
```

---

## 8. Hreflang for International SaaS

### Hreflang Implementation

Hreflang tells search engines which language/region version to show in search results. For SaaS products serving multiple markets, this is critical.

```html
<!-- Full hreflang implementation in <head> -->
<link rel="alternate" hreflang="en" href="https://yoursaas.com/pricing/" />
<link rel="alternate" hreflang="en-gb" href="https://yoursaas.com/en-gb/pricing/" />
<link rel="alternate" hreflang="de" href="https://yoursaas.com/de/pricing/" />
<link rel="alternate" hreflang="fr" href="https://yoursaas.com/fr/pricing/" />
<link rel="alternate" hreflang="ja" href="https://yoursaas.com/ja/pricing/" />
<link rel="alternate" hreflang="pt-br" href="https://yoursaas.com/pt-br/pricing/" />
<link rel="alternate" hreflang="es" href="https://yoursaas.com/es/pricing/" />
<link rel="alternate" hreflang="zh-hans" href="https://yoursaas.com/zh/pricing/" />
<link rel="alternate" hreflang="x-default" href="https://yoursaas.com/pricing/" />
```

### Hreflang in XML Sitemap (Scalable Approach)

For SaaS with hundreds of pages across multiple locales, sitemap-level hreflang is more manageable:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9"
        xmlns:xhtml="http://www.w3.org/1999/xhtml">
  <url>
    <loc>https://yoursaas.com/pricing/</loc>
    <xhtml:link rel="alternate" hreflang="en"
                href="https://yoursaas.com/pricing/" />
    <xhtml:link rel="alternate" hreflang="de"
                href="https://yoursaas.com/de/pricing/" />
    <xhtml:link rel="alternate" hreflang="fr"
                href="https://yoursaas.com/fr/pricing/" />
    <xhtml:link rel="alternate" hreflang="ja"
                href="https://yoursaas.com/ja/pricing/" />
    <xhtml:link rel="alternate" hreflang="x-default"
                href="https://yoursaas.com/pricing/" />
  </url>

  <url>
    <loc>https://yoursaas.com/de/pricing/</loc>
    <xhtml:link rel="alternate" hreflang="en"
                href="https://yoursaas.com/pricing/" />
    <xhtml:link rel="alternate" hreflang="de"
                href="https://yoursaas.com/de/pricing/" />
    <xhtml:link rel="alternate" hreflang="fr"
                href="https://yoursaas.com/fr/pricing/" />
    <xhtml:link rel="alternate" hreflang="ja"
                href="https://yoursaas.com/ja/pricing/" />
    <xhtml:link rel="alternate" hreflang="x-default"
                href="https://yoursaas.com/pricing/" />
  </url>
</urlset>
```

### Automated Hreflang Generation

```python
# Python: Generate hreflang XML sitemap entries for SaaS
import xml.etree.ElementTree as ET
from itertools import product as iter_product

LOCALES = {
    'en': '',            # Default, no prefix
    'de': '/de',
    'fr': '/fr',
    'ja': '/ja',
    'pt-br': '/pt-br',
    'es': '/es',
}

BASE_URL = 'https://yoursaas.com'

def generate_hreflang_sitemap(pages):
    """
    Generate a complete hreflang sitemap for all pages and locales.
    pages: list of paths like ['/pricing/', '/features/', '/blog/']
    """
    urlset = ET.Element('urlset')
    urlset.set('xmlns', 'http://www.sitemaps.org/schemas/sitemap/0.9')
    urlset.set('xmlns:xhtml', 'http://www.w3.org/1999/xhtml')

    for page in pages:
        for locale, prefix in LOCALES.items():
            url_elem = ET.SubElement(urlset, 'url')

            loc = ET.SubElement(url_elem, 'loc')
            loc.text = f'{BASE_URL}{prefix}{page}'

            # Add hreflang links for ALL locales (including self)
            for alt_locale, alt_prefix in LOCALES.items():
                link = ET.SubElement(url_elem, 'xhtml:link')
                link.set('rel', 'alternate')
                link.set('hreflang', alt_locale)
                link.set('href', f'{BASE_URL}{alt_prefix}{page}')

            # Add x-default
            xdefault = ET.SubElement(url_elem, 'xhtml:link')
            xdefault.set('rel', 'alternate')
            xdefault.set('hreflang', 'x-default')
            xdefault.set('href', f'{BASE_URL}{page}')

    tree = ET.ElementTree(urlset)
    ET.indent(tree, space='  ')
    tree.write(
        'hreflang-sitemap.xml',
        xml_declaration=True,
        encoding='UTF-8'
    )

# Usage
pages = [
    '/pricing/',
    '/features/',
    '/features/analytics/',
    '/features/reporting/',
    '/blog/',
    '/integrations/',
    '/customers/',
]

generate_hreflang_sitemap(pages)
```

### Hreflang Validation Rules

1. **Bidirectional confirmation:** If page A links to page B with hreflang, page B must link back to page A
2. **Self-referencing:** Every page must include a hreflang pointing to itself
3. **x-default required:** Always include an x-default for users in unmatched regions
4. **Canonical alignment:** The canonical URL must match one of the hreflang URLs
5. **Return code 200:** All hreflang URLs must return HTTP 200 (not redirects)

---

## 9. Log File Analysis

### Setting Up Log File Analysis for SEO

Log file analysis reveals how search engine crawlers actually interact with your site, identifying issues invisible to standard SEO tools.

```python
# Comprehensive Googlebot log analyzer for SaaS sites

import re
import json
import gzip
from collections import Counter, defaultdict
from datetime import datetime, timedelta
from pathlib import Path

class CrawlAnalyzer:
    """Analyze server logs for search engine crawler behavior."""

    BOT_PATTERNS = {
        'googlebot': re.compile(r'Googlebot(/\d|/)', re.I),
        'googlebot_mobile': re.compile(r'Googlebot-Mobile', re.I),
        'googlebot_image': re.compile(r'Googlebot-Image', re.I),
        'bingbot': re.compile(r'bingbot', re.I),
        'google_ads': re.compile(r'AdsBot-Google', re.I),
        'google_inspection': re.compile(r'Google-InspectionTool', re.I),
    }

    LOG_PATTERN = re.compile(
        r'(?P<ip>\S+)\s+\S+\s+\S+\s+'
        r'\[(?P<datetime>[^\]]+)\]\s+'
        r'"(?P<method>\S+)\s+(?P<url>\S+)\s+\S+"\s+'
        r'(?P<status>\d{3})\s+'
        r'(?P<bytes>\d+|-)\s+'
        r'"(?P<referrer>[^"]*)"\s+'
        r'"(?P<user_agent>[^"]*)"'
    )

    def __init__(self):
        self.data = []

    def parse_log_file(self, filepath):
        """Parse a single log file (supports .gz)."""
        opener = gzip.open if filepath.endswith('.gz') else open
        with opener(filepath, 'rt', errors='replace') as f:
            for line in f:
                match = self.LOG_PATTERN.match(line)
                if not match:
                    continue

                record = match.groupdict()
                bot = self._identify_bot(record['user_agent'])
                if bot:
                    record['bot'] = bot
                    record['status'] = int(record['status'])
                    self.data.append(record)

    def _identify_bot(self, user_agent):
        for name, pattern in self.BOT_PATTERNS.items():
            if pattern.search(user_agent):
                return name
        return None

    def generate_report(self):
        """Generate comprehensive crawl analysis report."""
        report = {
            'summary': self._summary(),
            'status_distribution': self._status_distribution(),
            'top_crawled_urls': self._top_urls(50),
            'crawl_frequency': self._crawl_frequency(),
            'wasted_crawl_budget': self._wasted_budget(),
            'response_time_analysis': self._response_times(),
            'section_analysis': self._section_analysis(),
            'orphan_candidates': self._potential_orphans(),
        }
        return report

    def _summary(self):
        return {
            'total_bot_requests': len(self.data),
            'bots_seen': Counter(r['bot'] for r in self.data),
            'date_range': {
                'start': min(r['datetime'] for r in self.data),
                'end': max(r['datetime'] for r in self.data),
            }
        }

    def _status_distribution(self):
        status_counts = Counter()
        for record in self.data:
            status_counts[record['status']] += 1
        return dict(status_counts.most_common())

    def _wasted_budget(self):
        """Identify crawl budget waste: 404s, 301s, blocked resources."""
        wasted = defaultdict(list)
        for record in self.data:
            if record['status'] == 404:
                wasted['not_found'].append(record['url'])
            elif record['status'] in (301, 302):
                wasted['redirects'].append(record['url'])
            elif record['status'] == 410:
                wasted['gone'].append(record['url'])
            elif record['status'] >= 500:
                wasted['server_errors'].append(record['url'])

        return {
            category: {
                'count': len(urls),
                'top_urls': Counter(urls).most_common(20)
            }
            for category, urls in wasted.items()
        }

    def _section_analysis(self):
        """Analyze which site sections get the most crawl attention."""
        sections = Counter()
        for record in self.data:
            parts = record['url'].strip('/').split('/')
            section = parts[0] if parts and parts[0] else 'homepage'
            sections[section] += 1
        return dict(sections.most_common(20))

    def _top_urls(self, n=50):
        url_counts = Counter(r['url'] for r in self.data)
        return dict(url_counts.most_common(n))

    def _crawl_frequency(self):
        daily = Counter()
        for record in self.data:
            day = record['datetime'][:11]
            daily[day] += 1
        return dict(sorted(daily.items()))

    def _response_times(self):
        # Note: requires $request_time in log format
        return {'note': 'Add $request_time to Nginx log format for analysis'}

    def _potential_orphans(self):
        """URLs crawled only via sitemap (no internal link referrals)."""
        # Logic: URLs with no referrer from own domain
        orphan_candidates = []
        for record in self.data:
            ref = record.get('referrer', '-')
            if ref == '-' or 'yoursaas.com' not in ref:
                orphan_candidates.append(record['url'])
        return Counter(orphan_candidates).most_common(20)


# Usage
analyzer = CrawlAnalyzer()
analyzer.parse_log_file('/var/log/nginx/access.log')
analyzer.parse_log_file('/var/log/nginx/access.log.1.gz')
report = analyzer.generate_report()

print(json.dumps(report, indent=2, default=str))
```

### Key Metrics from Log Analysis

| Metric | What to Look For | Action |
|--------|-----------------|--------|
| Crawl frequency per section | Blog crawled 10x more than docs | Improve internal linking to docs |
| 404 crawl rate | >5% of crawls hitting 404 | Fix broken links or implement proper 410s |
| Crawl of blocked resources | Googlebot hitting /app/ pages | Strengthen robots.txt rules |
| Redirect chains | Same URL 301-crawled repeatedly | Fix redirect targets at source |
| Crawl depth | Key pages only reached at depth 5+ | Flatten site architecture |
| Response times | Average TTFB > 500ms for bot requests | Optimize server performance |

---

## 10. Server-Side Rendering vs Client-Side Rendering

### The Rendering Spectrum for SaaS SEO

| Strategy | SEO Impact | Use Case |
|----------|-----------|----------|
| **Static Site Generation (SSG)** | Best for SEO | Marketing pages, blog, docs |
| **Incremental Static Regeneration (ISR)** | Excellent | Pricing, integrations, changelog |
| **Server-Side Rendering (SSR)** | Very Good | Dynamic landing pages, user-specific content |
| **Client-Side Rendering (CSR)** | Poor for SEO | Application dashboard (behind login) |
| **Hybrid (SSG + CSR)** | Good | Marketing site with interactive demos |

### Next.js Hybrid Rendering for SaaS

```typescript
// app/blog/[slug]/page.tsx - Static Generation for blog posts
import { Metadata } from 'next';

// Generate static pages at build time
export async function generateStaticParams() {
  const posts = await getAllPublishedPosts();
  return posts.map(post => ({ slug: post.slug }));
}

// Generate metadata for SEO
export async function generateMetadata(
  { params }: { params: { slug: string } }
): Promise<Metadata> {
  const post = await getPostBySlug(params.slug);

  return {
    title: `${post.title} | YourSaaS Blog`,
    description: post.excerpt,
    openGraph: {
      title: post.title,
      description: post.excerpt,
      type: 'article',
      publishedTime: post.publishedAt,
      modifiedTime: post.updatedAt,
      authors: [post.author.name],
      images: [{ url: post.featuredImage, width: 1200, height: 630 }],
    },
    alternates: {
      canonical: `https://yoursaas.com/blog/${params.slug}/`,
    },
  };
}

export default async function BlogPost(
  { params }: { params: { slug: string } }
) {
  const post = await getPostBySlug(params.slug);

  // Structured data for article
  const jsonLd = {
    '@context': 'https://schema.org',
    '@type': 'Article',
    headline: post.title,
    description: post.excerpt,
    image: post.featuredImage,
    datePublished: post.publishedAt,
    dateModified: post.updatedAt,
    author: {
      '@type': 'Person',
      name: post.author.name,
      url: post.author.profileUrl,
    },
    publisher: {
      '@type': 'Organization',
      name: 'YourSaaS',
      logo: { '@type': 'ImageObject', url: 'https://yoursaas.com/logo.png' }
    }
  };

  return (
    <>
      <script
        type="application/ld+json"
        dangerouslySetInnerHTML={{ __html: JSON.stringify(jsonLd) }}
      />
      <article>
        <h1>{post.title}</h1>
        <div dangerouslySetInnerHTML={{ __html: post.contentHtml }} />
      </article>
    </>
  );
}
```

```typescript
// app/pricing/page.tsx - ISR for pricing (revalidates every hour)
export const revalidate = 3600; // Revalidate every 3600 seconds (1 hour)

export default async function PricingPage() {
  const plans = await fetchPricingPlans();
  const faqs = await fetchPricingFAQs();

  const jsonLd = {
    '@context': 'https://schema.org',
    '@type': 'WebPage',
    name: 'Pricing',
    description: 'Transparent pricing plans for teams of all sizes',
    mainEntity: {
      '@type': 'ItemList',
      itemListElement: plans.map((plan, index) => ({
        '@type': 'Offer',
        position: index + 1,
        name: plan.name,
        price: plan.price,
        priceCurrency: 'USD',
        description: plan.description,
      }))
    }
  };

  return (
    <>
      <script
        type="application/ld+json"
        dangerouslySetInnerHTML={{ __html: JSON.stringify(jsonLd) }}
      />
      <div>{/* Pricing page content */}</div>
    </>
  );
}
```

### Dynamic Rendering as a Fallback

For SaaS apps that cannot fully adopt SSR, dynamic rendering serves pre-rendered HTML to bots while serving the CSR version to users:

```javascript
// Express.js middleware for dynamic rendering
const puppeteer = require('puppeteer');

const BOT_USER_AGENTS = [
  'googlebot', 'bingbot', 'yandex', 'baiduspider',
  'facebookexternalhit', 'twitterbot', 'linkedinbot',
  'slackbot', 'whatsapp', 'telegrambot',
];

function isBot(userAgent) {
  const ua = (userAgent || '').toLowerCase();
  return BOT_USER_AGENTS.some(bot => ua.includes(bot));
}

async function dynamicRenderMiddleware(req, res, next) {
  if (!isBot(req.headers['user-agent'])) {
    return next(); // Serve normal CSR app to humans
  }

  try {
    const browser = await puppeteer.launch({
      headless: true,
      args: ['--no-sandbox']
    });
    const page = await browser.newPage();

    // Set a reasonable timeout
    await page.goto(`${req.protocol}://${req.hostname}${req.originalUrl}`, {
      waitUntil: 'networkidle0',
      timeout: 10000,
    });

    // Wait for content to render
    await page.waitForSelector('[data-rendered="true"]', { timeout: 5000 });

    const html = await page.content();
    await browser.close();

    res.set('X-Rendered-By', 'dynamic-renderer');
    res.send(html);
  } catch (error) {
    console.error('Dynamic rendering failed:', error);
    next(); // Fall back to CSR
  }
}

app.use(dynamicRenderMiddleware);
```

> **Important:** Google has stated that dynamic rendering is a workaround, not a long-term solution. SSG/SSR/ISR are strongly preferred.

---

## 11. Edge SEO Techniques

### What is Edge SEO?

Edge SEO involves implementing SEO changes at the CDN/edge layer (Cloudflare Workers, Vercel Edge Functions, AWS CloudFront Functions) instead of modifying application code. This is powerful for SaaS companies where engineering sprints are constrained.

### Cloudflare Workers for SEO

```javascript
// Cloudflare Worker: Inject SEO tags, manage redirects, and modify headers

addEventListener('fetch', event => {
  event.respondWith(handleRequest(event.request));
});

async function handleRequest(request) {
  const url = new URL(request.url);
  const response = await fetch(request);

  // ------------------------------------------
  // 1. Redirect Management at the Edge
  // ------------------------------------------
  const redirectMap = {
    '/old-feature-page': '/features/analytics/',
    '/legacy-pricing': '/pricing/',
    '/blog/old-slug': '/blog/new-slug/',
    '/webinar': '/resources/webinars/',
  };

  if (redirectMap[url.pathname]) {
    return Response.redirect(
      `${url.origin}${redirectMap[url.pathname]}`,
      301
    );
  }

  // ------------------------------------------
  // 2. Inject Hreflang Tags at the Edge
  // ------------------------------------------
  const locales = ['en', 'de', 'fr', 'ja', 'es'];
  const supportedPaths = ['/pricing/', '/features/', '/blog/'];

  if (supportedPaths.some(p => url.pathname.startsWith(p))) {
    const rewriter = new HTMLRewriter()
      .on('head', {
        element(element) {
          locales.forEach(locale => {
            const prefix = locale === 'en' ? '' : `/${locale}`;
            element.append(
              `<link rel="alternate" hreflang="${locale}" ` +
              `href="${url.origin}${prefix}${url.pathname}" />`,
              { html: true }
            );
          });
          element.append(
            `<link rel="alternate" hreflang="x-default" ` +
            `href="${url.origin}${url.pathname}" />`,
            { html: true }
          );
        }
      });

    return rewriter.transform(response);
  }

  // ------------------------------------------
  // 3. Add Security and Performance Headers
  // ------------------------------------------
  const modifiedResponse = new Response(response.body, response);
  modifiedResponse.headers.set(
    'Strict-Transport-Security',
    'max-age=63072000; includeSubDomains; preload'
  );
  modifiedResponse.headers.set('X-Content-Type-Options', 'nosniff');
  modifiedResponse.headers.set('X-Frame-Options', 'SAMEORIGIN');

  // ------------------------------------------
  // 4. Inject Structured Data at the Edge
  // ------------------------------------------
  if (url.pathname === '/') {
    const orgSchema = JSON.stringify({
      '@context': 'https://schema.org',
      '@type': 'SoftwareApplication',
      'name': 'YourSaaS',
      'applicationCategory': 'BusinessApplication',
      'operatingSystem': 'Web',
      'offers': {
        '@type': 'Offer',
        'price': '0',
        'priceCurrency': 'USD'
      }
    });

    const schemaRewriter = new HTMLRewriter()
      .on('head', {
        element(element) {
          element.append(
            `<script type="application/ld+json">${orgSchema}</script>`,
            { html: true }
          );
        }
      });

    return schemaRewriter.transform(modifiedResponse);
  }

  return modifiedResponse;
}
```

### Vercel Edge Middleware for SEO

```typescript
// middleware.ts (Vercel Edge Middleware)
import { NextRequest, NextResponse } from 'next/server';

export function middleware(request: NextRequest) {
  const url = request.nextUrl;

  // Enforce trailing slash
  if (!url.pathname.endsWith('/') && !url.pathname.includes('.')) {
    url.pathname += '/';
    return NextResponse.redirect(url, 308);
  }

  // Enforce lowercase URLs
  if (url.pathname !== url.pathname.toLowerCase()) {
    url.pathname = url.pathname.toLowerCase();
    return NextResponse.redirect(url, 308);
  }

  // Remove default locale from URL path (e.g., /en/pricing -> /pricing)
  if (url.pathname.startsWith('/en/')) {
    url.pathname = url.pathname.replace('/en/', '/');
    return NextResponse.redirect(url, 308);
  }

  // A/B test handling: serve different content to bots vs users
  const userAgent = request.headers.get('user-agent') || '';
  const isBot = /googlebot|bingbot|yandex/i.test(userAgent);

  if (isBot) {
    // Always serve the control variant to search engines
    const response = NextResponse.next();
    response.headers.set('X-Robots-Tag', 'index, follow');
    return response;
  }

  return NextResponse.next();
}

export const config = {
  matcher: [
    '/((?!api|_next/static|_next/image|favicon.ico).*)',
  ],
};
```

### Edge SEO Use Cases for SaaS

| Use Case | Implementation | Benefit |
|----------|---------------|---------|
| Redirect management | Edge redirect map | No app deployment needed |
| Hreflang injection | HTMLRewriter / Edge Middleware | Decoupled from CMS |
| Schema markup injection | Edge worker | Centralized structured data |
| Meta tag overrides | HTML transformation | Quick SEO fixes |
| Bot-specific rendering | User-agent detection | A/B test protection |
| Link attribute injection | HTMLRewriter | Add nofollow to UGC links |
| HTTP header management | Edge response headers | Security + SEO headers |
| URL normalization | Edge redirect rules | Trailing slash, lowercase |

---

## 12. CDN Configuration for SEO

### CDN Architecture for SaaS SEO

A properly configured CDN ensures fast global delivery while maintaining correct SEO signals.

```
User Request --> CDN Edge (Cloudflare/Fastly/AWS CloudFront)
                    |
                    |--> Cache HIT  --> Serve cached response (fast)
                    |
                    |--> Cache MISS --> Origin Server
                                           |
                                           |--> Generate Response
                                           |--> Cache at Edge
                                           |--> Return to User
```

### Cloudflare Configuration for SaaS SEO

```javascript
// Cloudflare Page Rules / Cache Rules (conceptual configuration)

const cacheRules = [
  // Marketing pages: cache for 1 hour, revalidate
  {
    match: '*.yoursaas.com/features/*',
    settings: {
      cacheLevel: 'standard',
      edgeCacheTtl: 3600,        // 1 hour at edge
      browserCacheTtl: 300,      // 5 minutes in browser
      cacheDeception: 'aggressive',
    }
  },

  // Blog content: cache for 4 hours
  {
    match: '*.yoursaas.com/blog/*',
    settings: {
      cacheLevel: 'standard',
      edgeCacheTtl: 14400,       // 4 hours at edge
      browserCacheTtl: 1800,     // 30 minutes in browser
    }
  },

  // Static assets: cache for 1 year (immutable)
  {
    match: '*.yoursaas.com/assets/*',
    settings: {
      cacheLevel: 'aggressive',
      edgeCacheTtl: 31536000,    // 1 year at edge
      browserCacheTtl: 31536000, // 1 year in browser
    }
  },

  // API endpoints: no cache
  {
    match: '*.yoursaas.com/api/*',
    settings: {
      cacheLevel: 'bypass',
    }
  },

  // Sitemap: cache for 1 hour
  {
    match: '*.yoursaas.com/sitemaps/*',
    settings: {
      cacheLevel: 'standard',
      edgeCacheTtl: 3600,
      browserCacheTtl: 3600,
    }
  },
];
```

### Cache Headers for SEO

```nginx
# Nginx: Cache header configuration for SaaS

# HTML pages: short cache, revalidate
location ~* \.html$ {
    add_header Cache-Control "public, max-age=300, stale-while-revalidate=86400";
    add_header Vary "Accept-Encoding, Accept-Language";
}

# Static assets with content hash: immutable long cache
location ~* \.(js|css)$ {
    add_header Cache-Control "public, max-age=31536000, immutable";
}

# Images: long cache with revalidation
location ~* \.(png|jpg|jpeg|webp|avif|gif|svg|ico)$ {
    add_header Cache-Control "public, max-age=2592000, stale-while-revalidate=86400";
}

# Fonts: long cache
location ~* \.(woff2|woff|ttf|eot)$ {
    add_header Cache-Control "public, max-age=31536000, immutable";
    add_header Access-Control-Allow-Origin "*";
}

# XML sitemaps: moderate cache
location ~* sitemap.*\.xml$ {
    add_header Cache-Control "public, max-age=3600";
    add_header Content-Type "application/xml";
}

# robots.txt: moderate cache
location = /robots.txt {
    add_header Cache-Control "public, max-age=86400";
    add_header Content-Type "text/plain";
}
```

### Multi-CDN and Failover for SEO

```yaml
# Multi-CDN configuration to prevent downtime
# (downtime directly harms crawl rate and rankings)

# Primary CDN: Cloudflare
primary:
  provider: cloudflare
  zones:
    - yoursaas.com
    - cdn.yoursaas.com
  health_check:
    url: /health
    interval: 30s
    threshold: 3

# Failover CDN: AWS CloudFront
failover:
  provider: cloudfront
  distribution_id: E1234567890ABC
  origins:
    - domain: origin.yoursaas.com
      protocol: https
  health_check:
    url: /health
    interval: 30s
    threshold: 3

# DNS failover (Route 53 or similar)
dns:
  record: yoursaas.com
  type: CNAME
  primary: cdn.cloudflare.com
  failover: d12345.cloudfront.net
  health_based_routing: true
  failover_ttl: 60
```

### CDN SEO Checklist

| Requirement | Configuration | Why It Matters |
|-------------|--------------|----------------|
| Consistent URLs | CDN must not create duplicate URLs | Prevents index dilution |
| Proper status codes | CDN passes origin status codes accurately | 404s and 301s must reach Googlebot |
| Cache invalidation | Purge cache when content updates | Ensures Googlebot sees fresh content |
| Bot handling | Do not block or challenge Googlebot | Blocking bots = deindexing |
| Compression | Enable Brotli + gzip at edge | Reduces TTFB and LCP |
| HTTP/2 or HTTP/3 | Enable at CDN level | Multiplexed connections improve load |
| Origin shield | Add caching layer between CDN and origin | Reduces origin load during crawl spikes |
| Vary header | Correctly set Vary: Accept-Encoding | Prevents serving wrong encoding |
| Custom error pages | Serve proper 404/500 pages through CDN | Maintains UX and crawl signals |
| SSL at edge | Terminate SSL at CDN, not origin | Reduces TTFB significantly |

### Monitoring CDN Impact on SEO

```javascript
// Monitor CDN cache hit rates for SEO-critical pages
// Check via Cloudflare API or similar

async function monitorCachePerformance() {
  const criticalPages = [
    '/',
    '/pricing/',
    '/features/',
    '/blog/',
    '/integrations/',
  ];

  for (const page of criticalPages) {
    const response = await fetch(`https://yoursaas.com${page}`, {
      method: 'HEAD',
    });

    const cacheStatus = response.headers.get('cf-cache-status');
    const age = response.headers.get('age');
    const ttfb = response.headers.get('server-timing');

    console.log({
      page,
      cacheStatus,     // HIT, MISS, EXPIRED, DYNAMIC
      age: `${age}s`,
      ttfb,
    });

    // Alert if critical pages are not cached
    if (cacheStatus !== 'HIT') {
      console.warn(
        `WARNING: ${page} returned cache status ${cacheStatus}. ` +
        `Expected HIT for SEO-critical pages.`
      );
    }
  }
}

// Run every 15 minutes
setInterval(monitorCachePerformance, 15 * 60 * 1000);
```

---

## Quick Reference: Technical SEO Audit Checklist for SaaS

### Priority 1: Critical (Fix Immediately)
- [ ] All marketing pages return HTTP 200
- [ ] HTTPS enforced site-wide with valid certificates
- [ ] No mixed content warnings
- [ ] robots.txt does not block critical pages
- [ ] XML sitemap submitted and error-free
- [ ] Canonical tags on every indexable page
- [ ] App/dashboard pages blocked from indexing
- [ ] Server response time < 500ms (TTFB)

### Priority 2: High (Fix Within Sprint)
- [ ] Core Web Vitals passing (LCP < 2.5s, INP < 200ms, CLS < 0.1)
- [ ] No redirect chains longer than 2 hops
- [ ] No soft 404 pages (200 status with thin/error content)
- [ ] URL structure is clean, lowercase, consistent trailing slash
- [ ] Internal linking covers all important pages
- [ ] Structured data implemented and validated
- [ ] Image optimization (WebP/AVIF, proper sizing, lazy loading)

### Priority 3: Medium (Ongoing Optimization)
- [ ] Hreflang implementation for international pages
- [ ] Log file analysis running monthly
- [ ] Crawl budget monitored and optimized
- [ ] CDN cache hit rate > 90% for static content
- [ ] Edge SEO rules for redirect management
- [ ] Performance budget enforced in CI/CD
- [ ] Sitemap segmented by content type
- [ ] AI crawler access controlled via robots.txt

### Priority 4: Advanced (Competitive Advantage)
- [ ] Indexing API for time-sensitive content
- [ ] Dynamic rendering fallback for legacy CSR pages
- [ ] Multi-CDN failover for uptime
- [ ] Automated technical SEO monitoring and alerting
- [ ] Log file analysis pipeline with anomaly detection
- [ ] Edge-based A/B test SEO protection

---

> **Note:** Technical SEO is not a one-time project. It requires ongoing monitoring, especially for SaaS websites that ship features frequently. Integrate technical SEO checks into your CI/CD pipeline and conduct quarterly audits using log file analysis, Search Console data, and crawl tools.
