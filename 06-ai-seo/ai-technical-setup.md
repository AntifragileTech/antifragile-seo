# AI SEO Technical Setup

> llms.txt, robots.txt for AI crawlers, schema markup, and site architecture for AI.


---

# llms.txt Setup Guide

## What Is llms.txt?

llms.txt is a plain-text, Markdown-formatted file placed at your site's root (`/llms.txt`). Proposed in September 2024 by Jeremy Howard (Answer.AI), it provides AI models with a curated guide to your site's most important content.

Think of it as robots.txt but *for* LLMs — not blocking crawlers, but guiding them to the pages that matter most.

**Key facts:**

- Official specification: [llmstxt.org](https://llmstxt.org/)
- 844,000+ websites have implemented it (BuiltWith, October 2025)
- Notable adopters include Anthropic, Stripe, Cloudflare, Cursor, and Pinecone
- Unlike robots.txt (which restricts), llms.txt *invites* and *directs*

---

## Format Specification

The llms.txt file follows a strict Markdown structure:

### Required Elements

1. **H1 Title** — must be the first line: `# Your Project Name`
2. **Blockquote summary** — one-sentence description: `> What this site does`

### Optional Elements

3. **Additional paragraphs** — free-form context about the site
4. **H2 sections** — topic groupings: `## Section Name`
5. **File lists** — Markdown links with descriptions under each H2:
   ```
   - [Page Title](URL): One-sentence description of this page
   ```
6. **`## Optional` section** — URLs that AI models can skip when context is limited

### Formatting Rules

- Use standard Markdown only
- Keep descriptions concise (one sentence per link)
- No HTML, no images, no embedded media
- UTF-8 encoding
- Serve with `Content-Type: text/plain` or `text/markdown`

---

## Complete Example (Copy-Paste Ready)

Place this at `https://yourdomain.com/llms.txt`:

```markdown
# Company Name

> One-sentence description of what this company does.

Company Name provides [service] for [audience]. Founded in [year],
we serve [number] customers across [regions/industries].

## Core Pages

- [About](https://yourdomain.com/about): Company overview, team, and mission
- [Products](https://yourdomain.com/products): Complete product catalog with specs
- [Pricing](https://yourdomain.com/pricing): Plans, pricing tiers, and comparison
- [Blog](https://yourdomain.com/blog): Latest articles, guides, and insights
- [Case Studies](https://yourdomain.com/cases): Customer success stories with data

## Documentation

- [Getting Started](https://yourdomain.com/docs/start): Quick start guide for new users
- [API Reference](https://yourdomain.com/docs/api): Complete API documentation
- [FAQ](https://yourdomain.com/faq): Frequently asked questions and answers
- [Tutorials](https://yourdomain.com/docs/tutorials): Step-by-step how-to guides

## Industry Resources

- [Industry Report](https://yourdomain.com/reports/2025): Annual industry analysis
- [Glossary](https://yourdomain.com/glossary): Key terms and definitions
- [Comparison](https://yourdomain.com/compare): How we compare to alternatives

## Optional

- [Changelog](https://yourdomain.com/changelog): Product version history
- [Press Kit](https://yourdomain.com/press): Press releases and media assets
- [Careers](https://yourdomain.com/careers): Open positions and company culture
- [Legal](https://yourdomain.com/legal): Terms of service and privacy policy
```

---

## llms-full.txt Companion File

While `llms.txt` provides a directory of links, `llms-full.txt` contains your **entire documentation concatenated into a single Markdown file**.

### Key Differences

| Aspect | llms.txt | llms-full.txt |
|--------|----------|---------------|
| Content | Links + descriptions | Full page content |
| Size | Under 10,000 tokens | Can be 100K+ tokens |
| Purpose | Directory/index | Complete knowledge base |
| Example | Anthropic: ~8,364 tokens | Anthropic: ~481,349 tokens |

### When to Create llms-full.txt

- Documentation-heavy sites (developer tools, APIs, platforms)
- Sites where full context improves AI responses
- When your content is primarily text-based reference material

Structure: Use the same H1/H2 headings as llms.txt, but include the full page content under each heading instead of just links.

---

## Platform Support Status (Honest Assessment)

### Current Reality

- **No major AI platform has officially confirmed** reading llms.txt for search or citation purposes
- Google's John Mueller has stated no AI system currently uses it
- The spec is a community-driven proposal, not an industry standard (yet)

### Where llms.txt IS Used

- **Cursor** and other coding assistants actively read llms.txt
- **MCP-based agents** (Model Context Protocol tools) use llms.txt for context
- **Custom AI applications** built on top of LLM APIs use it for context loading
- **RAG pipelines** use it to identify which pages to index

### Why Implement It Anyway

- 844K+ sites have adopted it — strong grassroots momentum
- Near-zero implementation cost (one static file)
- Forward-compatible investment for when platforms do adopt it
- Improves discoverability for AI developer tools today
- Signals AI-readiness to search engines and crawlers

---

## Implementation by Framework

### Next.js / React

Place the file in your `/public` directory:

```
public/
  llms.txt
  llms-full.txt    (optional)
  robots.txt
  sitemap.xml
```

The file will be served at `yourdomain.com/llms.txt` automatically.

### WordPress

**Option A — Plugin:**
Install the [LLMagnet plugin](https://wordpress.org/plugins/llmagnet/) which provides a dashboard UI for managing your llms.txt content.

**Option B — Manual:**
Upload `llms.txt` to your WordPress root directory (same level as `wp-config.php`):

```
/var/www/html/
  wp-config.php
  llms.txt          <-- place here
  robots.txt
```

If your server rewrites all requests through WordPress, add this to `.htaccess` before the WordPress block:

```apache
# Serve llms.txt directly
RewriteRule ^llms\.txt$ - [L]
RewriteRule ^llms-full\.txt$ - [L]
```

### Static Sites (Hugo, Jekyll, Eleventy)

Place `llms.txt` in your static/root directory:

```
# Hugo
static/llms.txt

# Jekyll
llms.txt (root of project — Jekyll copies root files to _site/)

# Eleventy
src/llms.txt (or wherever your passthrough copy sources are)
```

For Eleventy, add passthrough copy in `.eleventy.js`:

```javascript
eleventyConfig.addPassthroughCopy("src/llms.txt");
```

### Nginx (Direct Serving)

```nginx
location = /llms.txt {
    root /var/www/html;
    default_type text/plain;
}

location = /llms-full.txt {
    root /var/www/html;
    default_type text/plain;
}
```

### Auto-Generation Tools

| Tool | URL | Notes |
|------|-----|-------|
| llms-txt.io | llms-txt.io | Web-based generator |
| Mintlify | mintlify.com | Auto-generates from docs |
| Fern | buildwithfern.com | API docs with llms.txt |
| GitBook | gitbook.com | Documentation platform |
| Python generator | github.com/Keshav1516/llms.txt-file-generator | Script-based |

---

## Best Practices

### Content Selection

- **List 10-30 of your most important pages** — not every page on your site
- Prioritize pages with high citation potential (data, research, guides)
- Include your strongest E-E-A-T signals (about page, credentials, methodology)
- Add pages you most want AI models to reference when answering user questions

### Organization

- Group pages by topic using H2 sections
- Place highest-priority pages first within each section
- Use the `## Optional` section for lower-priority but still useful pages
- Write clear, specific descriptions (not generic marketing copy)

### Maintenance

- **Update when** new high-value content is published
- **Review quarterly** to remove outdated links and add new ones
- **Keep llms.txt under 10,000 tokens** (roughly 30-40 linked pages)
- **Keep llms-full.txt under 500,000 tokens** if possible

### Description Writing

Good descriptions are specific and factual: `REST API with 47 endpoints, OAuth2 auth`. Bad descriptions are vague marketing: `World-class developer documentation`. Each link description should tell the AI model exactly what it will find on that page.

---

## Verification Checklist

- [ ] File accessible at `https://yourdomain.com/llms.txt` with HTTP 200
- [ ] Content-Type is `text/plain` or `text/markdown`
- [ ] First line is an H1: `# Your Site Name`
- [ ] All linked URLs are valid and return 200
- [ ] File is under 10,000 tokens
- [ ] No sensitive or private URLs included
- [ ] Descriptions are factual and specific
- [ ] File is UTF-8 encoded with no BOM


---

# Robots.txt Setup for GEO

## Why This Is the #1 Highest-Impact GEO Change

Robots.txt is the single most important file for AI discoverability. It takes under 5 minutes to configure and immediately determines whether AI search engines can access your content. If AI bots are blocked, none of your other GEO work matters — your content is invisible to ChatGPT, Perplexity, Claude, and AI Overviews.

Many default configurations and hosting platforms block AI crawlers. A 2025 analysis found that over 25% of top websites block at least one major AI bot. Every blocked bot is a citation opportunity lost.

## AI Bots to Explicitly ALLOW

### Tier 1: Critical (Block Any = Lose Major Citation Channels)

| Bot Name | Platform | Purpose |
|---|---|---|
| `OAI-SearchBot` | ChatGPT Search | Powers real-time search results in ChatGPT |
| `ChatGPT-User` | ChatGPT Browsing | When users ask ChatGPT to browse a URL |
| `GPTBot` | OpenAI General | Training AND search retrieval |
| `Googlebot` | Google Search + AI Overviews | Required for Google indexing and AI Overviews |
| `Google-Extended` | Gemini / AI Overviews | Controls Gemini and AI Overview training specifically |
| `Bingbot` | Bing + Microsoft Copilot | Powers Copilot answers; also feeds ChatGPT search index |
| `PerplexityBot` | Perplexity AI | Powers all Perplexity search results |
| `ClaudeBot` | Anthropic Claude | Powers Claude's web search and retrieval |

### Tier 2: Important (Broader AI Ecosystem)

| Bot Name | Platform | Purpose |
|---|---|---|
| `CCBot` | Common Crawl | Open dataset used in most LLM training corpora |
| `Amazonbot` | Alexa / Amazon AI | Amazon's crawler for Alexa answers and shopping AI |
| `Applebot-Extended` | Apple Intelligence / Siri | Apple's AI features and Siri answers |
| `YouBot` | You.com | AI search engine |
| `DuckAssistBot` | DuckDuckGo AI | DuckDuckGo's AI-assisted answers |
| `Bytespider` | TikTok / ByteDance AI | ByteDance's crawler used for AI features |

## Complete robots.txt Configuration

```txt
# === AI SEARCH BOT ACCESS (GEO) ===
# Explicitly allow all AI search and retrieval bots

User-agent: OAI-SearchBot
Allow: /

User-agent: ChatGPT-User
Allow: /

User-agent: GPTBot
Allow: /
Disallow: /admin
Disallow: /api
Disallow: /dashboard
Disallow: /private
Disallow: /internal
Disallow: /cart
Disallow: /checkout
Disallow: /account

User-agent: PerplexityBot
Allow: /

User-agent: ClaudeBot
Allow: /

User-agent: Google-Extended
Allow: /

User-agent: Amazonbot
Allow: /

User-agent: Applebot-Extended
Allow: /

User-agent: YouBot
Allow: /

User-agent: DuckAssistBot
Allow: /

User-agent: Bytespider
Allow: /

User-agent: CCBot
Allow: /

# === STANDARD SEARCH ENGINES ===
User-agent: Googlebot
Allow: /

User-agent: Bingbot
Allow: /

# === DEFAULT RULE ===
User-agent: *
Disallow: /admin
Disallow: /api/
Disallow: /dashboard
Disallow: /private
Disallow: /internal
Disallow: /cart
Disallow: /checkout
Disallow: /account

# Sitemap reference
Sitemap: https://yourdomain.com/sitemap.xml
```

## Paths to BLOCK for All Bots

Block these paths in every bot-specific and wildcard section:

- `/admin` — Admin panels, CMS backends
- `/api/` — API endpoints (not content)
- `/dashboard` — User dashboards
- `/private` — Internal pages
- `/internal` — Staff-only content
- `/cart` and `/checkout` — E-commerce transaction pages
- `/account` — User account pages
- `/wp-admin` — WordPress admin (if applicable)
- `/staging` — Staging/preview content

## Common Mistakes

### Mistake 1: Blocking GPTBot Thinking It Is Only for Training

GPTBot powers both OpenAI model training AND ChatGPT search retrieval. Blocking it removes your site from ChatGPT search results entirely. If you want to opt out of training only, there is currently no separate bot for that — blocking GPTBot blocks everything.

### Mistake 2: Relying on the Wildcard Rule Only

A `User-agent: * / Disallow:` rule does NOT guarantee AI bots can crawl. Some bots check for their specific user-agent first and default to restricted behavior if not explicitly mentioned. Always add explicit `Allow: /` entries per bot.

### Mistake 3: Conflicting Rules

If you have both `Disallow: /blog` and `Allow: /blog/` for the same user-agent, behavior is undefined across bots. Use the most specific path and avoid contradictions.

### Mistake 4: Forgetting the Sitemap Directive

Always include `Sitemap: https://yourdomain.com/sitemap.xml` at the bottom. AI bots use this to discover content efficiently.

## How to Verify Your Configuration

### Test With curl

```bash
# Fetch your robots.txt
curl -s https://yourdomain.com/robots.txt

# Simulate GPTBot request
curl -A "GPTBot" -s -o /dev/null -w "%{http_code}" https://yourdomain.com/

# Simulate PerplexityBot request
curl -A "PerplexityBot" -s -o /dev/null -w "%{http_code}" https://yourdomain.com/

# Verify content is returned (not blocked)
curl -A "ClaudeBot" -s https://yourdomain.com/ | head -50
```

### Online Validation

- Google Search Console: Robots.txt Tester (Settings > robots.txt)
- technicalSEO.com/tools/robots-txt (free validator)

## WAF/CDN Considerations

### Cloudflare

Cloudflare's Bot Fight Mode and Super Bot Fight Mode can block AI bots even when robots.txt allows them. To fix:

1. Go to Security > Bots
2. Set Bot Fight Mode to OFF, or create WAF custom rules that allow known AI bot IPs
3. Create a WAF rule: `(cf.client.bot) and (http.user_agent contains "GPTBot")` with action ALLOW

### Vercel

Vercel does not block AI bots by default. Ensure your `vercel.json` does not include custom headers or redirects that interfere. Place `robots.txt` in the `/public` directory.

### Netlify

Place `robots.txt` in the site root or `/static` directory. Netlify does not block bots by default, but check `_headers` and `_redirects` files for unintended rules.

### AWS CloudFront / S3

Ensure your CloudFront distribution does not have a WAF rule blocking bot user agents. Check AWS WAF rules for blanket bot-blocking patterns. Serve `robots.txt` from the S3 origin root.

### Nginx / Apache

Check server configs for user-agent-based blocking rules:

```nginx
# BAD: This blocks AI bots
if ($http_user_agent ~* "(GPTBot|ClaudeBot|PerplexityBot)") {
    return 403;
}
```

Remove any such rules or convert them to allowlists.

## Implementation Checklist

- [ ] robots.txt exists at site root and returns HTTP 200
- [ ] All Tier 1 AI bots have explicit `Allow: /` entries
- [ ] All Tier 2 AI bots have explicit `Allow: /` entries
- [ ] Private paths are blocked for all bots
- [ ] Sitemap URL is included at the bottom
- [ ] WAF/CDN is not overriding robots.txt permissions
- [ ] Verified with curl that AI bot user agents get HTTP 200
- [ ] No conflicting Disallow/Allow rules

> **Template**: See `06-templates/robots-txt-template.txt` for a copy-paste-ready file.


---

# Schema Markup Guide for GEO

## Why Schema Markup Matters for AI Citations

Schema markup provides structured, machine-readable context that AI engines use to understand, validate, and cite content. Research from Growth Marshal (February 2026, n=730 queries across multiple AI engines) found:

| Schema Quality | Citation Rate |
|---|---|
| Rich, comprehensive schema | 61.7% |
| No schema at all | 59.8% |
| Generic/minimal schema | 41.6% |

**The critical takeaway: sparse or generic schema HURTS your citation rate.** Half-implemented schema signals low quality. Either implement comprehensive schema or do not add it at all. There is no middle ground.

## Format: JSON-LD (Required)

Always use JSON-LD format. It is the format recommended by Google, parsed most reliably by AI engines, and does not mix with HTML structure. Place JSON-LD in `<script type="application/ld+json">` tags in the `<head>` section.

Do NOT use Microdata or RDFa — they are harder to maintain, more error-prone, and offer no advantage for GEO.

## Organization Schema (Homepage)

Every homepage must have Organization schema with ALL available fields populated.

```json
{
  "@context": "https://schema.org",
  "@type": "Organization",
  "name": "Your Company Name",
  "url": "https://yourdomain.com",
  "logo": {
    "@type": "ImageObject",
    "url": "https://yourdomain.com/logo.png",
    "width": 600,
    "height": 200
  },
  "description": "One-sentence description of what the company does and its domain expertise.",
  "foundingDate": "2020-01-15",
  "founder": {
    "@type": "Person",
    "name": "Founder Name",
    "jobTitle": "CEO & Founder",
    "sameAs": [
      "https://linkedin.com/in/founder",
      "https://twitter.com/founder"
    ]
  },
  "sameAs": [
    "https://twitter.com/company",
    "https://linkedin.com/company/company",
    "https://github.com/company",
    "https://youtube.com/@company",
    "https://facebook.com/company"
  ],
  "knowsAbout": [
    "Primary Topic 1",
    "Primary Topic 2",
    "Primary Topic 3"
  ],
  "contactPoint": {
    "@type": "ContactPoint",
    "contactType": "customer service",
    "email": "support@yourdomain.com",
    "availableLanguage": ["English"]
  },
  "numberOfEmployees": {
    "@type": "QuantitativeValue",
    "minValue": 10,
    "maxValue": 50
  }
}
```

**Required fields**: name, url, logo, description.

**Critical additions for GEO**: foundingDate, founder (as Person with jobTitle and sameAs), ALL social profiles in sameAs, knowsAbout (topical authority signals), contactPoint, numberOfEmployees.

## Article Schema (Blog/Content Pages)

Every blog post and content page needs Article schema. This is the highest-impact schema type for citation rates.

```json
{
  "@context": "https://schema.org",
  "@type": "Article",
  "headline": "Your Article Title — Under 110 Characters",
  "description": "A 150-160 character summary of the article content.",
  "author": {
    "@type": "Person",
    "name": "Author Name",
    "jobTitle": "Senior Engineer at Company",
    "url": "https://yourdomain.com/team/author-name",
    "sameAs": [
      "https://linkedin.com/in/author",
      "https://twitter.com/author",
      "https://github.com/author"
    ]
  },
  "publisher": {
    "@type": "Organization",
    "name": "Your Company Name",
    "logo": {
      "@type": "ImageObject",
      "url": "https://yourdomain.com/logo.png"
    }
  },
  "datePublished": "2026-01-15T08:00:00Z",
  "dateModified": "2026-03-10T14:30:00Z",
  "mainEntityOfPage": {
    "@type": "WebPage",
    "@id": "https://yourdomain.com/blog/article-slug"
  },
  "wordCount": 2450,
  "about": [
    {
      "@type": "Thing",
      "name": "Topic Entity 1",
      "sameAs": "https://en.wikipedia.org/wiki/Topic_Entity_1"
    },
    {
      "@type": "Thing",
      "name": "Topic Entity 2",
      "sameAs": "https://en.wikipedia.org/wiki/Topic_Entity_2"
    }
  ],
  "image": {
    "@type": "ImageObject",
    "url": "https://yourdomain.com/images/article-hero.jpg",
    "width": 1200,
    "height": 630
  }
}
```

**Critical fields for GEO**:
- `author.jobTitle` — Establishes author expertise (E-E-A-T signal)
- `author.sameAs` — Links to verifiable author profiles
- `wordCount` — Signals content depth
- `about` — Links content to known entities (Wikipedia URLs help AI engines resolve entities)
- `dateModified` — Must be dynamically updated, not static
- `mainEntityOfPage` — Clarifies the canonical URL for this content

## FAQPage Schema (FAQ Sections)

FAQPage schema has one of the strongest correlations with AI citations. Pages with FAQPage schema see roughly 41% citation rates compared to 15% for pages without FAQ structures.

```json
{
  "@context": "https://schema.org",
  "@type": "FAQPage",
  "mainEntity": [
    {
      "@type": "Question",
      "name": "What is [topic] and how does it work?",
      "acceptedAnswer": {
        "@type": "Answer",
        "text": "A self-contained answer between 40-60 words that fully addresses the question without requiring additional context. Include one specific data point or fact that makes this answer uniquely valuable."
      }
    },
    {
      "@type": "Question",
      "name": "How much does [product/service] cost?",
      "acceptedAnswer": {
        "@type": "Answer",
        "text": "Pricing starts at $X/month for the basic plan, which includes [key features]. The professional plan at $Y/month adds [additional features]. Enterprise pricing is custom. All plans include a 14-day free trial."
      }
    }
  ]
}
```

**Rules for FAQ answers**:
- Each answer: 40-60 words, fully self-contained
- Answers must match visible page content EXACTLY (no schema-only content)
- Include specific numbers, dates, or facts when possible
- Write answers as if they will be quoted verbatim by an AI engine

## Product / SoftwareApplication Schema

Use `SoftwareApplication` for SaaS/software products, not generic `Product`.

```json
{
  "@context": "https://schema.org",
  "@type": "SoftwareApplication",
  "name": "Product Name",
  "applicationCategory": "BusinessApplication",
  "operatingSystem": "Web",
  "description": "What the product does in one sentence.",
  "offers": {
    "@type": "Offer",
    "price": "29.00",
    "priceCurrency": "USD",
    "priceValidUntil": "2026-12-31"
  },
  "aggregateRating": {
    "@type": "AggregateRating",
    "ratingValue": "4.7",
    "reviewCount": "340",
    "bestRating": "5"
  },
  "featureList": "Feature 1, Feature 2, Feature 3"
}
```

For physical products, use `Product` with `brand`, `sku`, `gtin`, `offers`, and `aggregateRating`.

## HowTo Schema (Tutorials)

Use for step-by-step guides. Key fields: `name`, `description`, `totalTime`, `step` (array of `HowToStep` with `name`, `text`, `url` pointing to anchor). Each step should be concise and self-contained.

## Person Schema (Team/About Pages)

Use on team and about pages. Key fields: `name`, `jobTitle`, `worksFor` (Organization), `sameAs` (LinkedIn, GitHub, Twitter URLs), `knowsAbout` (expertise areas), `alumniOf` (Organization).

## Validation

Before deploying schema, validate with:

1. **Google Rich Results Test**: https://search.google.com/test/rich-results — confirms Google can parse your schema
2. **Schema.org Validator**: https://validator.schema.org/ — checks structural correctness
3. **Manual check**: View page source, search for `application/ld+json`, verify JSON parses without errors

```bash
# Quick CLI validation
curl -s https://yourdomain.com/blog/post | \
  grep -o '<script type="application/ld+json">.*</script>' | \
  sed 's/<[^>]*>//g' | python3 -m json.tool
```

## Common Mistakes

1. **Using generic `Product` for software** — Use `SoftwareApplication` instead
2. **Missing author details** — Always include jobTitle and sameAs links
3. **Static dateModified** — Must update dynamically when content changes
4. **Schema-only content** — Schema answers must match visible page text exactly
5. **Minimal schema** — Adding only name/url is worse than no schema at all
6. **Missing `about` entities** — Link content to known entities with Wikipedia sameAs URLs
7. **No logo ImageObject dimensions** — Always specify width and height

## Implementation Checklist

- [ ] Homepage has comprehensive Organization schema
- [ ] All blog posts have Article schema with full author details
- [ ] FAQ sections have FAQPage schema with 40-60 word answers
- [ ] Product pages use correct type (SoftwareApplication vs Product)
- [ ] All schema validates without errors in Google Rich Results Test
- [ ] dateModified updates dynamically
- [ ] Schema content matches visible page content exactly

> **Templates**: See `06-templates/schema-templates.json` for copy-paste-ready JSON-LD blocks.


---

# AI Crawler Strategy

## The 2026 Crawler Landscape

AI bot traffic has fundamentally shifted since 2024. Data from Cloudflare (May 2024 to May 2025) shows dramatic changes:

| Bot | Share (May 2024) | Share (May 2025) | Trend |
|-----|-----------------|-----------------|-------|
| Bytespider (ByteDance) | 42% | 7% | Collapsed |
| GPTBot (OpenAI) | 5% | 30% | Surged |
| Meta-ExternalAgent | 0% | 19% | New entrant |
| ClaudeBot (Anthropic) | ~10% | ~8% | Stable |
| PerplexityBot | Minimal | Significant | +157,490% raw requests |

AI crawlers now represent a significant and growing share of all web traffic. Managing them is no longer optional — it is a core technical SEO responsibility.

---

## Complete AI Bot User Agent Reference (2026)

### Training Bots (Data Collection for Model Training)

| Bot | Owner | User Agent String | Respects robots.txt |
|-----|-------|-------------------|-------------------|
| GPTBot | OpenAI | `GPTBot` | Yes |
| ClaudeBot | Anthropic | `ClaudeBot` | Yes |
| Google-Extended | Google | `Google-Extended` | Yes |
| CCBot | Common Crawl | `CCBot` | Yes |
| Meta-ExternalAgent | Meta | `Meta-ExternalAgent` | Yes |
| Bytespider | ByteDance | `Bytespider` | Partial |

### Retrieval Bots (Real-Time Search and Citation)

| Bot | Owner | User Agent String | Respects robots.txt |
|-----|-------|-------------------|-------------------|
| OAI-SearchBot | OpenAI | `OAI-SearchBot` | Yes |
| ChatGPT-User | OpenAI | `ChatGPT-User` | Yes |
| Claude-User | Anthropic | `anthropic-ai` | Yes |
| Claude-SearchBot | Anthropic | `Claude-SearchBot` | Yes |
| PerplexityBot | Perplexity | `PerplexityBot` | Yes |
| Perplexity-User | Perplexity | `PerplexityUser` | No |
| Googlebot | Google | `Googlebot` | Yes |
| Bingbot | Microsoft | `bingbot` | Yes |
| Amazonbot | Amazon | `Amazonbot` | Yes |
| Applebot-Extended | Apple | `Applebot-Extended` | Yes |

**Critical note on Perplexity-User:** This bot does NOT reliably respect robots.txt. Blocking it in robots.txt may not prevent crawling. Server-level blocking (WAF/firewall rules) is the only reliable method if you need to block it.

---

## The Split Strategy (Recommended for GEO)

The core principle: **allow retrieval bots, optionally block training bots.**

### Why This Works

- **Retrieval bots** fetch your content when a user asks a question. Allowing them means your content can be cited in AI-generated answers. Blocking them removes you from AI search results.
- **Training bots** collect data to build future model versions. Blocking them does not affect whether current models cite you in real-time answers.

### Decision Matrix

| Goal | Allow Training | Allow Retrieval |
|------|---------------|----------------|
| Maximum citation potential | Yes | Yes |
| Citation + IP protection | No | Yes |
| Full lockdown (not recommended for GEO) | No | No |

**Recommendation for most sites:** Allow ALL bots. The citation benefits of broad access outweigh the IP concerns for most businesses. Only block training bots if you have specific intellectual property concerns.

---

## Split Strategy robots.txt (Copy-Paste Ready)

```
# ==============================================
# AI CRAWLER SPLIT STRATEGY
# Allow retrieval bots (for citation in AI answers)
# Block training-only bots (optional IP protection)
# ==============================================

# --- TRADITIONAL SEARCH (ALWAYS ALLOW) ---
User-agent: Googlebot
Allow: /

User-agent: Bingbot
Allow: /

# --- AI RETRIEVAL BOTS (ALLOW FOR CITATION) ---
User-agent: OAI-SearchBot
Allow: /

User-agent: ChatGPT-User
Allow: /

User-agent: anthropic-ai
Allow: /

User-agent: Claude-SearchBot
Allow: /

User-agent: PerplexityBot
Allow: /

User-agent: Amazonbot
Allow: /

User-agent: Applebot-Extended
Allow: /

# --- AI TRAINING BOTS (BLOCK FOR IP PROTECTION) ---
# Remove these blocks if you want maximum AI exposure
User-agent: GPTBot
Disallow: /

User-agent: ClaudeBot
Disallow: /

User-agent: Google-Extended
Disallow: /

User-agent: CCBot
Disallow: /

User-agent: Meta-ExternalAgent
Disallow: /

User-agent: Bytespider
Disallow: /

# --- DEFAULT (ALLOW EVERYTHING ELSE) ---
User-agent: *
Allow: /

Sitemap: https://yourdomain.com/sitemap.xml
```

### "Allow All" Alternative (Maximum Citation Potential)

If you want maximum AI visibility and do not need to block training:

```
User-agent: *
Allow: /

Sitemap: https://yourdomain.com/sitemap.xml
```

---

## Anthropic's Three-Bot Framework

Anthropic uses three distinct bots, each with a different purpose:

| Bot | User Agent | Purpose | Block Impact |
|-----|-----------|---------|-------------|
| ClaudeBot | `ClaudeBot` | Model training data | No effect on search/citation |
| Claude-User | `anthropic-ai` | Real-time query answers | Removes you from Claude answers |
| Claude-SearchBot | `Claude-SearchBot` | Search index building | Reduces discoverability |

**Recommended approach:** Block `ClaudeBot` only if you have IP concerns. Always allow `anthropic-ai` and `Claude-SearchBot` for citation potential.

---

## Monitoring AI Crawler Activity

### Server Log Analysis

```bash
# Count all AI bot hits
grep -E "GPTBot|ClaudeBot|anthropic-ai|PerplexityBot|ChatGPT-User|OAI-SearchBot|Claude-SearchBot|Bytespider|Meta-ExternalAgent|CCBot" \
  /var/log/nginx/access.log | wc -l

# Break down by bot
grep -oE "GPTBot|ClaudeBot|anthropic-ai|PerplexityBot|ChatGPT-User|OAI-SearchBot|Claude-SearchBot" \
  /var/log/nginx/access.log | sort | uniq -c | sort -rn

# Top pages crawled by a specific bot
grep "GPTBot" /var/log/nginx/access.log | awk '{print $7}' | sort | uniq -c | sort -rn | head -20
```

### Crawl Frequency Baselines

Typical crawl patterns for healthy sites (varies by site size):

| Bot | Small site (<1K pages) | Medium site (1K-50K) | Large site (50K+) |
|-----|----------------------|--------------------|--------------------|
| GPTBot | 50-200/day | 500-5K/day | 10K-100K/day |
| ClaudeBot | 20-100/day | 200-2K/day | 5K-50K/day |
| PerplexityBot | 10-50/day | 100-1K/day | 2K-20K/day |

### Red Flags to Watch For

- **Sudden drop to zero** — bot may have been accidentally blocked
- **Crawl spike (10x+ normal)** — check for crawl traps or infinite URLs
- **Only crawling robots.txt** — bot is checking permissions but not proceeding
- **403/429 responses to bots** — your WAF or rate limiter is blocking them

---

## WAF/CDN Configuration for AI Bots

Ensure your infrastructure does not accidentally block AI crawlers.

### Cloudflare

Cloudflare has a dedicated AI bot management panel:

1. Go to **Security > Bots**
2. Review the **AI Bots** section
3. Set verified AI bots to **Allow** (not Challenge or Block)
4. Check **Firewall Rules** for any rules matching bot user agents
5. Verify **Rate Limiting** rules exclude known AI bot IPs

### Vercel

Add to `vercel.json` to ensure proper headers:

```json
{
  "headers": [
    {
      "source": "/(.*)",
      "headers": [
        {
          "key": "X-Robots-Tag",
          "value": "all"
        }
      ]
    }
  ]
}
```

### Netlify

Create or update `_headers` file in your publish directory:

```
/*
  X-Robots-Tag: all
```

Ensure your `netlify.toml` does not rate-limit bot user agents:

```toml
[[headers]]
  for = "/*"
  [headers.values]
    X-Robots-Tag = "all"
```

### AWS CloudFront + WAF

If using AWS WAF, create a `ByteMatchStatement` rule that matches each AI retrieval bot's user agent string (e.g., `OAI-SearchBot`, `anthropic-ai`, `PerplexityBot`) in the `user-agent` header with action `Allow`. Create one rule per bot or use a regex pattern set to match all retrieval bots in a single rule.

### General Checklist

- [ ] No CAPTCHA challenges served to AI bot user agents
- [ ] No rate limiting applied to verified AI bot IPs
- [ ] No JavaScript-rendering requirements that block crawlers
- [ ] No cookie-consent walls that prevent content access
- [ ] Server returns 200 (not 403 or 503) for AI bot requests
- [ ] robots.txt is accessible and returns 200

---

## Chrome Extensions for Testing

These tools help verify your site's AI-readiness:

| Extension | Purpose |
|-----------|---------|
| AI Bot Friendly Page Analyzer | Checks if pages are accessible to AI crawlers |
| RadarKit AI SEO Extension | Analyzes AI optimization signals on your pages |
| Adobe LLM Optimizer Extension | Tests LLM-readability of your content |

Use these to audit your pages from an AI bot's perspective before and after implementing changes.


---

# Site Architecture for GEO

## Server-Side Rendering (SSR) Requirement

AI crawlers (GPTBot, ClaudeBot, PerplexityBot) typically do NOT execute JavaScript. If your content is rendered client-side via JavaScript frameworks, AI bots see an empty page. Your content must be present in the raw HTML response returned by the server.

### How to Test SSR

```bash
# Check if key content appears in raw HTML (no JS execution)
curl -s https://yourdomain.com/blog/article-slug | grep -i "your key phrase"

# If this returns nothing, your content is client-side only
# AI bots cannot see it

# Full test with AI bot user agent
curl -A "GPTBot" -s https://yourdomain.com/ | grep -c "<article"
```

If `curl` returns empty or only shows a loading spinner div, your content is invisible to AI engines.

### Framework-Specific Fixes

#### Next.js (App Router)

Server Components are SSR by default. Ensure content pages do NOT use `'use client'` at the top level.

```tsx
// app/blog/[slug]/page.tsx — This is SSR by default (correct)
export default async function BlogPost({ params }: { params: { slug: string } }) {
  const post = await getPost(params.slug);
  return (
    <article>
      <h1>{post.title}</h1>
      <div dangerouslySetInnerHTML={{ __html: post.content }} />
    </article>
  );
}

// Generate static pages at build time for best performance
export async function generateStaticParams() {
  const posts = await getAllPosts();
  return posts.map((post) => ({ slug: post.slug }));
}
```

#### Next.js (Pages Router)

Use `getStaticProps` (SSG) or `getServerSideProps` (SSR):

```tsx
export async function getStaticProps({ params }) {
  const post = await getPost(params.slug);
  return { props: { post }, revalidate: 3600 };
}
```

#### Nuxt.js

Enable SSR mode in `nuxt.config.ts`:

```ts
export default defineNuxtConfig({
  ssr: true, // Default, but verify it is not set to false
});
```

#### Gatsby

Gatsby generates static HTML at build time (SSG). Content is SSR-safe by default. Verify with `curl` after build.

#### React SPA (Create React App, Vite)

SPAs are NOT SSR. Options:
1. **Migrate to Next.js or Remix** (recommended)
2. **Add prerendering**: Use `react-snap` or `prerender-spa-plugin` to generate static HTML at build time
3. **Use a prerendering service**: Prerender.io, Rendertron — these serve pre-rendered HTML to bot user agents

#### WordPress

WordPress is server-side rendered by default. Content is always in raw HTML. No changes needed unless using a headless WordPress setup with a JS frontend — in that case, apply the Next.js/Nuxt fixes above.

#### Angular

Use Angular Universal for SSR:

```bash
ng add @angular/ssr
```

#### Vue.js SPA

Migrate to Nuxt.js, or use `@vue/server-renderer` for custom SSR setup.

## Semantic HTML Requirements

AI engines parse HTML structure to understand content hierarchy, relationships, and importance. Proper semantic HTML significantly improves how AI systems interpret and cite your content.

### Required Semantic Elements

| Element | Purpose | GEO Impact |
|---|---|---|
| `<article>` | Wraps self-contained content (blog posts, product descriptions) | Signals this is citable, standalone content |
| `<section>` | Groups thematically related content with a heading | Helps AI parse content into logical topics |
| `<main>` | Identifies the primary page content | Tells AI to focus here, ignore nav/footer |
| `<header>` | Page or section header | Structural clarity |
| `<footer>` | Page or section footer | Structural clarity |
| `<nav>` | Navigation blocks | AI can skip navigation content |
| `<aside>` | Supplementary content (sidebars, related links) | Separates primary from secondary content |

### Heading Hierarchy

```html
<!-- CORRECT: Clean hierarchy -->
<h1>Main Page Title</h1>                  <!-- Exactly ONE per page -->
  <h2>Major Section</h2>
    <h3>Subsection</h3>
    <h3>Another Subsection</h3>
  <h2>Another Major Section</h2>
    <h3>Subsection</h3>
      <h4>Detail</h4>

<!-- WRONG: Skipped levels, multiple H1s -->
<h1>Title</h1>
<h1>Another Title</h1>                    <!-- Never two H1s -->
  <h4>Jumped from H1 to H4</h4>          <!-- Never skip levels -->
```

Rules:
- Exactly ONE `<h1>` per page
- Never skip levels: H1 to H2 to H3 to H4 (no H1 to H3)
- Headings should form a scannable outline of the content

### HTML Tables for Tabular Data

Research indicates that HTML tables provide approximately a 2.5x citation boost over the same data presented as text or CSS grids. AI engines can parse `<table>` structures directly.

```html
<!-- CORRECT: Real HTML table -->
<table>
  <caption>Pricing Comparison</caption>
  <thead>
    <tr>
      <th scope="col">Plan</th>
      <th scope="col">Price</th>
      <th scope="col">Features</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>Starter</td>
      <td>$29/mo</td>
      <td>5 users, 10GB storage</td>
    </tr>
    <tr>
      <td>Pro</td>
      <td>$79/mo</td>
      <td>25 users, 100GB storage</td>
    </tr>
  </tbody>
</table>

<!-- WRONG: CSS grid pretending to be a table -->
<div class="grid grid-cols-3">
  <div>Plan</div><div>Price</div><div>Features</div>
  <div>Starter</div><div>$29/mo</div><div>5 users</div>
</div>
```

Use `<caption>` for table titles, `<th scope="col">` or `<th scope="row">` for headers.

### Lists

Use proper list elements:

```html
<!-- For unordered items -->
<ul>
  <li>Feature one with description</li>
  <li>Feature two with description</li>
</ul>

<!-- For sequential steps or ranked items -->
<ol>
  <li>First step in the process</li>
  <li>Second step in the process</li>
</ol>
```

### Images with Context

```html
<figure>
  <img src="/images/dashboard.png"
       alt="Dashboard showing real-time uptime metrics with 99.9% availability"
       width="1200" height="630" loading="lazy" />
  <figcaption>
    The monitoring dashboard displays real-time uptime metrics,
    response times, and incident history for all configured endpoints.
  </figcaption>
</figure>
```

Always include descriptive `alt` text and `<figcaption>`. AI engines use both to understand image context.

## Page Performance Targets

Slow pages may time out for AI crawlers, resulting in incomplete or no indexing.

| Metric | Target | Why |
|---|---|---|
| LCP (Largest Contentful Paint) | < 2.5s | Main content must load fast for crawlers |
| FID (First Input Delay) | < 100ms | Signals responsive, well-built page |
| CLS (Cumulative Layout Shift) | < 0.1 | Stable layout indicates quality |
| TTFB (Time to First Byte) | < 800ms | Server response speed affects crawl efficiency |

### Key Optimizations

- **Image compression**: Use WebP/AVIF, specify width/height attributes, use `loading="lazy"` for below-fold images
- **Minimal JavaScript**: Defer non-critical JS, remove unused libraries
- **CDN**: Serve static assets from a CDN close to crawlers (most AI bots crawl from US data centers)
- **Caching**: Set proper `Cache-Control` headers for static content

## URL Structure

- Use clean, descriptive URLs: `/blog/geo-optimization-guide` not `/blog?id=123`
- No hash routing for content pages (`/#/page` is invisible to crawlers)
- Use hyphens as word separators, not underscores
- Keep URLs under 100 characters when possible
- Include primary keyword in the URL slug

## Additional Requirements

### HTTPS

Mandatory. All pages must be served over HTTPS. HTTP-only sites receive reduced trust signals from both search engines and AI systems.

### Canonical Tags

Every page must have a canonical tag to prevent duplicate content:

```html
<link rel="canonical" href="https://yourdomain.com/blog/article-slug" />
```

### Internal Linking

- Include 2-5 related internal links per content page
- Build topic clusters: pillar page links to cluster pages and vice versa
- Use descriptive anchor text (not "click here")
- Ensure no orphan pages (every content page reachable within 3 clicks from homepage)

### Mobile Responsiveness

All content must reflow properly on mobile. AI engines may evaluate mobile rendering. Use responsive design and test with mobile viewport sizes.

## Implementation Checklist

- [ ] Content visible in raw `curl` response (no JS required)
- [ ] Semantic HTML elements used throughout (`article`, `section`, `main`, `nav`)
- [ ] Exactly one `<h1>` per page, proper heading hierarchy
- [ ] Tabular data uses real `<table>` elements
- [ ] Images have descriptive `alt` text and `<figcaption>` where appropriate
- [ ] LCP < 2.5s, TTFB < 800ms
- [ ] Clean URL structure, no hash routing
- [ ] HTTPS enabled on all pages
- [ ] Canonical tags on every page
- [ ] 2-5 internal links per content page


---

# Sitemap and Crawling for GEO

## XML Sitemap Requirements

An XML sitemap is a direct signal to AI crawlers about what content exists and how fresh it is. AI search engines use sitemaps to discover and prioritize content for indexing.

### Core Rules

- Include ALL public content pages (blog posts, product pages, landing pages, docs)
- Exclude non-content pages (admin, API endpoints, login, cart, account)
- Maximum 50,000 URLs per sitemap file; use a sitemap index for larger sites
- File must be UTF-8 encoded
- Must be accessible at `/sitemap.xml` and referenced in `robots.txt`

### Sitemap Structure

```xml
<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
  <url>
    <loc>https://yourdomain.com/</loc>
    <lastmod>2026-03-10T14:30:00Z</lastmod>
    <changefreq>weekly</changefreq>
    <priority>1.0</priority>
  </url>
  <url>
    <loc>https://yourdomain.com/blog/geo-optimization-guide</loc>
    <lastmod>2026-03-08T09:15:00Z</lastmod>
    <changefreq>monthly</changefreq>
    <priority>0.8</priority>
  </url>
  <url>
    <loc>https://yourdomain.com/pricing</loc>
    <lastmod>2026-02-20T11:00:00Z</lastmod>
    <changefreq>monthly</changefreq>
    <priority>0.7</priority>
  </url>
</urlset>
```

### Sitemap Index (For Large Sites)

```xml
<?xml version="1.0" encoding="UTF-8"?>
<sitemapindex xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
  <sitemap>
    <loc>https://yourdomain.com/sitemap-pages.xml</loc>
    <lastmod>2026-03-10T14:30:00Z</lastmod>
  </sitemap>
  <sitemap>
    <loc>https://yourdomain.com/sitemap-blog.xml</loc>
    <lastmod>2026-03-08T09:15:00Z</lastmod>
  </sitemap>
  <sitemap>
    <loc>https://yourdomain.com/sitemap-products.xml</loc>
    <lastmod>2026-03-05T16:45:00Z</lastmod>
  </sitemap>
</sitemapindex>
```

### lastmod: The Most Critical Field

`lastmod` must reflect the actual last modification date of the content. Static or fake dates destroy trust.

- Update `lastmod` only when content meaningfully changes
- Use ISO 8601 format: `YYYY-MM-DDTHH:MM:SSZ`
- AI engines use lastmod to prioritize fresh content for re-crawling
- Do NOT set all pages to the same lastmod date

### Priority and Changefreq Guidance

| Page Type | Priority | Changefreq |
|---|---|---|
| Homepage | 1.0 | weekly |
| Core product/service pages | 0.8-0.9 | monthly |
| Blog posts (evergreen) | 0.7-0.8 | monthly |
| Blog posts (news/timely) | 0.6-0.7 | weekly |
| Category/tag pages | 0.4-0.5 | weekly |
| Legal/policy pages | 0.2-0.3 | yearly |

Note: `priority` is relative within YOUR site. It does not affect cross-site ranking.

## Sitemap Generation by Framework

### Next.js

Install and configure `next-sitemap`:

```bash
npm install next-sitemap
```

Create `next-sitemap.config.js` in the project root:

```js
/** @type {import('next-sitemap').IConfig} */
module.exports = {
  siteUrl: process.env.SITE_URL || 'https://yourdomain.com',
  generateRobotsTxt: true,
  changefreq: 'weekly',
  priority: 0.7,
  sitemapSize: 5000,
  exclude: ['/admin/*', '/api/*', '/dashboard/*', '/account/*'],
  transform: async (config, path) => {
    // Custom priority per page type
    let priority = 0.7;
    if (path === '/') priority = 1.0;
    else if (path.startsWith('/blog/')) priority = 0.8;
    else if (path === '/pricing') priority = 0.9;

    return {
      loc: path,
      changefreq: config.changefreq,
      priority,
      lastmod: new Date().toISOString(),
    };
  },
};
```

Add to `package.json` scripts:

```json
{
  "scripts": {
    "postbuild": "next-sitemap"
  }
}
```

### Other Frameworks

| Framework | Approach | Sitemap Location |
|---|---|---|
| WordPress | Yoast SEO or Rank Math (auto-generates, auto-updates lastmod). WP 5.5+ has native `/wp-sitemap.xml` | `/sitemap_index.xml` |
| Hugo | Built-in. Configure `[sitemap]` in `config.toml` with `changefreq`, `priority` | `/sitemap.xml` |
| Jekyll | Add `jekyll-sitemap` gem and plugin to `_config.yml` | `/sitemap.xml` |
| 11ty | Use `@11ty/eleventy-plugin-sitemap` or Nunjucks template iterating `collections.all` | `/sitemap.xml` |
| Static sites | Build-time Node/Python script that walks output directory | `/sitemap.xml` |

## Submitting to Search Engines

### Google Search Console

1. Go to https://search.google.com/search-console
2. Select your property
3. Navigate to Sitemaps (left sidebar)
4. Enter your sitemap URL: `https://yourdomain.com/sitemap.xml`
5. Click Submit
6. Monitor for errors in the "Sitemap" report

Google re-fetches submitted sitemaps periodically. You do not need to re-submit after updates.

### Bing Webmaster Tools

Critical for GEO because Bing's index powers ChatGPT search and Microsoft Copilot.

1. Go to https://www.bing.com/webmasters
2. Add your site and verify ownership
3. Navigate to Sitemaps
4. Submit your sitemap URL
5. Monitor crawl status and errors

### IndexNow API

IndexNow provides instant notification to search engines when content changes. Supported by Bing, Yandex, and other engines. This means faster re-crawling by ChatGPT and Copilot (which use Bing's index).

```bash
# Notify IndexNow of a URL change
curl "https://api.indexnow.org/indexnow?url=https://yourdomain.com/blog/updated-post&key=YOUR_API_KEY"
```

Implementation:
1. Generate an API key (any unique string)
2. Host a key file at `https://yourdomain.com/YOUR_API_KEY.txt` containing the key
3. Send POST or GET requests when content changes

```bash
# Bulk submit multiple URLs
curl -X POST "https://api.indexnow.org/indexnow" \
  -H "Content-Type: application/json" \
  -d '{
    "host": "yourdomain.com",
    "key": "YOUR_API_KEY",
    "urlList": [
      "https://yourdomain.com/blog/post-1",
      "https://yourdomain.com/blog/post-2",
      "https://yourdomain.com/pricing"
    ]
  }'
```

## Crawl Optimization

### Crawl Budget

AI bots have limited crawl budgets per site. Maximize efficiency:

- Remove low-value pages from sitemap (thin content, duplicate pages, paginated archives)
- Ensure fast server response times (TTFB < 800ms)
- Fix broken links and redirect chains
- Avoid soft 404s (pages that return 200 but show "not found" content)

### Noindex and Nofollow Guidance

- **Never noindex content pages** — any page you want AI to cite must be indexable
- Use `noindex` only for: admin pages, search results pages, user-generated thin pages, staging URLs
- Use `nofollow` only on: user-submitted links, paid/sponsored links, login page links
- Do NOT nofollow internal links to your own content

### Pagination

For paginated content (blog archives, product listings):
- Use `rel="next"` and `rel="prev"` link elements
- Include all paginated pages in the sitemap
- Ensure each paginated page has unique content (not just different page numbers)

## Freshness Signals

Research shows that 40-60% of sources cited by AI engines have content that changes monthly or more frequently. AI engines prioritize fresh content.

### Content Refresh Strategy

1. **Update existing content** rather than publishing new posts on the same topic
2. **Add new data points**: refresh statistics, add recent examples, update benchmarks
3. **Update dates visibly**: show "Last Updated: March 2026" prominently on the page
4. **Expand coverage**: add new sections, FAQs, or comparison tables
5. **Refresh schema**: update `dateModified` in Article schema when content changes

### Signaling Freshness

- `lastmod` in sitemap must update when content changes
- Visible "Last Updated" date on every content page (both human and bot readable)
- `dateModified` in Article schema must match the visible date
- IndexNow ping when content is updated
- Consistent publishing cadence signals an active, maintained site

## Monitoring Crawl Activity

### Server Log Analysis

```bash
# Count visits by each AI bot
grep -E "(GPTBot|ClaudeBot|PerplexityBot|OAI-SearchBot|ChatGPT-User)" \
  /var/log/nginx/access.log | awk '{print $14}' | sort | uniq -c | sort -rn

# Check which pages AI bots visit most
grep "GPTBot" /var/log/nginx/access.log | \
  awk '{print $7}' | sort | uniq -c | sort -rn | head -20
```

### Google Search Console

Go to Settings > Crawl Stats to monitor Googlebot crawl patterns, errors, and response times.

### What to Monitor

Track: bot visit frequency, pages crawled per visit, HTTP status codes (should be 200, not 403/503), crawl depth, and new page discovery time. If AI bots are not visiting, check robots.txt permissions, WAF/CDN blocking, server response times, and sitemap submission status.

## Implementation Checklist

- [ ] XML sitemap exists at `/sitemap.xml` with all content pages
- [ ] `lastmod` dates are accurate and dynamic
- [ ] Sitemap referenced in `robots.txt`
- [ ] Sitemap submitted to Google Search Console
- [ ] Sitemap submitted to Bing Webmaster Tools
- [ ] IndexNow configured for content update notifications
- [ ] No content pages have `noindex` tags
- [ ] No internal links have `nofollow` attributes
- [ ] Server logs show AI bot visits with HTTP 200 responses
- [ ] Visible "Last Updated" date on all content pages
- [ ] Content refresh schedule established (at minimum monthly for key pages)
