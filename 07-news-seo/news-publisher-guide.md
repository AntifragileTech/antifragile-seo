# News Publisher SEO Guide

> Google News requirements, Top Stories optimization, and Google Discover.


---

# Google News Publisher Requirements & Policies

A practical guide to getting your publication into Google News and staying compliant with current policies. Updated for the post-March 2025 era of auto-generated publication pages.

---

## 1. How Google News Discovery Works Now

### The Shift to Automatic Discovery (March 2025)

Google completed a major transition in late March 2025. Key changes:

- **No more manual applications.** Publishers can no longer set up new Google News publications in Publisher Center. Google's systems automatically discover and evaluate news content.
- **Auto-generated publication pages.** All publication pages in Google News are now generated automatically by Google's algorithms.
- **RSS feeds and web locations ignored.** Google News no longer uses RSS feeds or web location URLs previously submitted through Publisher Center.
- **Favicon and site name used automatically.** Google News pulls your site favicon as the publisher logo and your site name as the publication title. You no longer control these through Publisher Center.
- **Custom sections removed.** Any custom sections created in Publisher Center no longer appear on your Google News landing page.
- **Country restrictions removed.** Publishers can no longer restrict content from appearing in specific countries (except for News Showcase panels).

### What Still Works in Publisher Center

- **News Showcase** configuration and panel management
- **Reader Revenue Manager** settings
- Logo submissions for Showcase and Reader Revenue Manager specifically
- Country-level blocking for News Showcase panels only

### How Content Gets Selected

Google's systems automatically rank eligible content based on:

- Relevance to the user's interests and query
- Prominence and significance of the story
- Authoritativeness of the source
- Freshness and timeliness
- User location and language preferences

---

## 2. Eligibility Requirements

To appear in Google News, Top Stories, or the News tab, your site must meet these requirements.

### Content Requirements

1. **Publish original news content.** The majority of your site's content must be timely, original news articles -- not evergreen how-to guides or listicles.
2. **Publish frequently.** Maintain a regular publishing cadence with new articles throughout the day or week.
3. **Write newsworthy content.** Articles should be timely, specific to a topic, significant to your audience, and backed by data or facts.
4. **Avoid content duplication.** Do not republish or scrape content from other sources. Syndicated content should be clearly attributed and use canonical tags pointing to the original.
5. **Separate news from opinion.** Clearly differentiate news reporting from opinion/editorial content.

### Transparency Requirements

Google places heavy emphasis on publisher and author transparency:

1. **Author bylines on every article.** Each article must display a clear author name.
2. **Author pages.** Bylines should link to dedicated author pages with biographical information, topic expertise, and content history.
3. **Publication dates and times.** Every article must display a clear publication date. If substantially updated, show the updated date -- but never artificially refresh dates without meaningful changes.
4. **About page.** Maintain a detailed About page covering your editorial mission, team, and fact-checking processes.
5. **Contact information.** Provide accessible contact details: email address, physical address, and/or phone number.
6. **Editorial standards.** Publish your editorial standards, correction policies, and ethics guidelines.

### Technical Requirements

1. **Allow Googlebot-News access.** Ensure your robots.txt does not block Googlebot-News from crawling article directories.
2. **Unique permanent URLs.** Each article must have a unique, permanent URL that does not change after publication.
3. **HTML-based links.** Use standard HTML anchor tags for article links on section/category pages. Googlebot-News cannot follow links embedded in JavaScript or images.
4. **HTML content delivery.** Serve article content as HTML. Avoid PDF-only or JavaScript-rendered-only content.
5. **Fast page load times.** Maintain strong Core Web Vitals scores and fast loading on both mobile and desktop.
6. **Mobile-responsive design.** Your site must work well on mobile devices.
7. **Clean URL structure.** Use descriptive, short URLs that indicate the article topic.

---

## 3. Content Policies

Google enforces specific content policies. Violating these can result in removal from news surfaces or permanent ineligibility.

### Prohibited Content

- Sexually explicit material
- Gratuitous graphic violence (journalistic coverage of violent events is acceptable with appropriate context)
- Hate speech targeting individuals or groups
- Promotion of dangerous or illegal activities
- Harassment or bullying content
- Content that exploits minors

### Deceptive Practices (Added February 2025)

- **Concealed sponsorship.** Sponsored content must never be disguised as independent editorial content. All sponsorship, paid partnerships, and advertorial content must be clearly labeled.
- **Artificial freshening.** Updating the publication date on an article without making substantial content changes violates policy.
- **Misleading headlines.** Headlines must accurately represent the article content. Clickbait that misrepresents the story is not allowed.
- **Manipulated media.** Doctored images, videos, or audio presented as authentic news is prohibited.

### Advertising Standards

- Advertising and paid promotional material must not exceed the editorial content on any page.
- Ads must be clearly distinguishable from editorial content.
- Interstitial ads should not block the primary content experience.

### Enforcement

- Google may remove individual articles from news surfaces for policy violations.
- Repeated or severe violations can result in the entire site losing eligibility for all Google news surfaces.

---

## 4. Technical Setup Guide

### Step 1: Implement Article Schema Markup

Add structured data to every article page using one of these schema.org types:

- `NewsArticle` (preferred for news content)
- `Article` (acceptable alternative)
- `BlogPosting` (for blog-style news content)

At minimum, include these properties in your schema:

- `headline` -- the article title
- `datePublished` -- original publication date in ISO 8601 format
- `dateModified` -- last significant update date
- `author` -- author name and URL to author page
- `publisher` -- organization name and logo
- `image` -- at least one high-resolution image (minimum 1200px wide recommended)
- `description` -- article summary

### Step 2: Create a News Sitemap

Build a dedicated news sitemap or extend your existing sitemap with news-specific tags.

**Required XML namespace:**

```
xmlns:news="http://www.google.com/schemas/sitemap-news/0.9"
```

**Required tags for each article entry:**

| Tag | Description |
|-----|-------------|
| `<news:publication>` | Container for publication details |
| `<news:name>` | Publication name (must match how it appears on news.google.com) |
| `<news:language>` | ISO 639 language code (e.g., `en`, `es`, `zh-cn`) |
| `<news:publication_date>` | Original publication date in W3C format (YYYY-MM-DD or full timestamp) |
| `<news:title>` | Article headline only -- no author name, publication name, or date |

**Rules for news sitemaps:**

- Include only articles from the last 2 days
- Maximum 1,000 URLs per sitemap file (use a sitemap index for more)
- Update the sitemap when new articles are published; do not create a new file each time
- Remove articles older than 2 days or strip their `<news:news>` metadata

### Step 3: Submit Through Search Console

1. Verify your site in Google Search Console
2. Submit your news sitemap URL under Sitemaps
3. Monitor the sitemap report for errors or warnings

### Step 4: Verify Crawl Access

- Check your robots.txt to confirm Googlebot-News is not blocked
- Verify no `noindex` meta tags or X-Robots-Tag headers are applied to article pages
- Test with Google's URL Inspection tool in Search Console

---

## 5. Common Reasons Sites Fail to Appear

If your site is not showing up in Google News, check for these issues:

| Issue | Fix |
|-------|-----|
| Missing or incomplete author bylines | Add clear author names and link to author pages |
| No publication dates on articles | Display dates prominently on every article |
| No About or Contact page | Create detailed About and Contact pages |
| Thin or low-quality content | Publish substantive, original reporting |
| Infrequent publishing | Maintain a consistent publishing schedule |
| Blocked by robots.txt | Allow Googlebot-News in your robots.txt |
| No news sitemap submitted | Create and submit a proper news sitemap |
| Artificial date freshening | Only update dates when content is substantially changed |
| Excessive ads relative to content | Reduce ad density; content must dominate the page |
| Sponsored content not labeled | Clearly disclose all sponsored and paid content |
| JavaScript-rendered content only | Serve articles as server-rendered HTML |
| Duplicate or scraped content | Publish original content; use canonical tags for syndication |
| Site not mobile-friendly | Implement responsive design |
| Missing structured data | Add NewsArticle or Article schema markup |

---

## 6. E-E-A-T Signals for News Publishers

Google evaluates Experience, Expertise, Authoritativeness, and Trustworthiness for news content:

- **Experience:** Demonstrate firsthand reporting -- on-the-ground coverage, interviews, original data.
- **Expertise:** Author pages should show subject-matter credentials, beat coverage history, and professional background.
- **Authoritativeness:** Build reputation through consistent, accurate reporting. Earn citations and references from other publications.
- **Trustworthiness:** Publish correction policies, disclose conflicts of interest, separate news from opinion, and maintain editorial standards documentation.

---

## 7. Best Practices Checklist

### Content

- [ ] Every article is original, timely news content
- [ ] Headlines accurately reflect article content
- [ ] Articles include data, facts, and source attribution
- [ ] Opinion and editorial content is clearly labeled
- [ ] Sponsored content is explicitly disclosed
- [ ] Content is not duplicated or scraped from other sources
- [ ] Articles are substantive (not thin or auto-generated)

### Transparency

- [ ] Every article has a clear author byline
- [ ] Author names link to dedicated author pages with bios
- [ ] Publication dates and times are displayed on all articles
- [ ] About page exists with editorial mission and team information
- [ ] Contact page provides email, address, or phone number
- [ ] Editorial standards and correction policies are published

### Technical

- [ ] NewsArticle or Article schema markup on all article pages
- [ ] News sitemap created with articles from last 2 days
- [ ] News sitemap submitted in Google Search Console
- [ ] Googlebot-News not blocked in robots.txt
- [ ] No noindex tags on article pages
- [ ] Each article has a unique, permanent URL
- [ ] Article links use standard HTML anchor tags
- [ ] Site passes Core Web Vitals thresholds
- [ ] Site is mobile-responsive
- [ ] Page load times are under 3 seconds

### Ongoing Maintenance

- [ ] Publish new content on a regular, consistent schedule
- [ ] Monitor Search Console for crawl errors and sitemap issues
- [ ] Review and update author pages periodically
- [ ] Never artificially refresh article dates
- [ ] Keep ad-to-content ratio low (content must dominate)
- [ ] Stay current with Google News policy updates via Publisher Center announcements

---

## Sources

- [Google News Policies - Publisher Center Help](https://support.google.com/news/publisher-center/answer/6204050?hl=en)
- [Google News Transition to Auto-Generated Pages](https://support.google.com/news/publisher-center/answer/15898024?hl=en)
- [News Content Across Google](https://support.google.com/news/publisher-center/answer/9607025?hl=en)
- [Best Practices for Article Pages](https://support.google.com/news/publisher-center/answer/9607104?hl=en)
- [Technical Guidelines - Publisher Center](https://support.google.com/news/publisher-center/answer/9606708?hl=en)
- [Create a News Sitemap - Google Search Central](https://developers.google.com/search/docs/crawling-indexing/sitemaps/news-sitemap)
- [Article Schema Markup - Google Search Central](https://developers.google.com/search/docs/appearance/structured-data/article)
- [Publisher Center Announcements](https://support.google.com/news/publisher-center/announcements/10146168?hl=en)


---

# Top Stories, Web Stories & Rich Results for News Sites

This guide explains how news publishers can appear in Google Top Stories, create Web Stories, implement structured data for rich results, and avoid common markup errors.

---

## Google Top Stories Carousel

The Top Stories carousel is a SERP feature that displays timely news articles above standard organic results. Google uses machine learning to select, rank, and curate articles from a range of publishers.

### Key Facts

- AMP is **no longer required** for Top Stories (removed June 2021 with the Page Experience update).
- Any site can appear -- you do not need to be registered with Google News.
- Top Stories results are **not personalized**; all users in a country see the same results.
- Google selects articles based on relevance, timeliness, authority, and page experience.

### Requirements to Appear

1. **Article structured data** -- `NewsArticle` or `Article` schema with `headline`, `author`, `datePublished`, `dateModified`, and `image`.
2. **High-quality images** -- minimum 1200x675px (16:9), or 800,000 total pixels. Use `.jpg`, `.png`, or `.gif`.
3. **Core Web Vitals** -- strong LCP, INP, and CLS scores signal good page experience.
4. **Timely publication** -- publish breaking and trending content quickly.
5. **Optimized headlines** -- clear H1 and H2 tags that match the search intent.
6. **Google News content policies** -- content must comply with Google News policies on transparency, quality, and originality.

### Image Specifications

| Context | Minimum Size | Aspect Ratios |
|---------|-------------|---------------|
| Non-AMP articles | 696px wide | 16:9, 4:3, or 1:1 |
| Recommended | 1200x675px+ | 16:9 preferred |
| Publisher logo | 600x60px or 160x50px | Rectangle |

Reference multiple images of varying sizes in structured data so Google can pick the best fit.

---

## Google News Tab vs Top Stories vs Discover

| Feature | Top Stories | News Tab | Discover |
|---------|------------|----------|----------|
| Location | Main SERP | "News" tab | Google app feed |
| Personalized | No | No | Yes |
| Content type | Breaking/trending news | Broader news articles | Articles, videos, topics of interest |
| Timeliness | Very time-sensitive | Time-sensitive | Evergreen and timely |
| Eligibility | Any site with article schema | Any site with article schema | Must meet Discover policies |

---

## Web Stories (Formerly AMP Stories)

Web Stories are visual, tappable, full-screen content experiences that appear in Google Search, Discover, and Images. Create them with the official **WordPress plugin**, **MakeStories**, **Canva**, or by coding with the `amp-story` component.

### Optimization Best Practices

- Keep titles under 70 characters; use video as primary media.
- Limit text to roughly 280 characters per page.
- Include metadata: title, publisher name, publisher logo, and poster image (min 640x853px, 3:4).
- Ensure stories are indexable and include `Article` structured data.

---

## Article Structured Data

Article schema is the foundation for news rich results. Use `NewsArticle` for news content and `Article` or `BlogPosting` for general articles.

### Minimal NewsArticle Example (JSON-LD)

```json
{
  "@context": "https://schema.org",
  "@type": "NewsArticle",
  "headline": "City Council Approves New Transit Plan",
  "image": [
    "https://example.com/photos/transit-1x1.jpg",
    "https://example.com/photos/transit-4x3.jpg",
    "https://example.com/photos/transit-16x9.jpg"
  ],
  "datePublished": "2026-03-06T08:00:00+00:00",
  "dateModified": "2026-03-06T10:30:00+00:00",
  "author": {
    "@type": "Person",
    "name": "Jane Reporter",
    "url": "https://example.com/authors/jane-reporter"
  },
  "publisher": {
    "@type": "Organization",
    "name": "Example News",
    "logo": {
      "@type": "ImageObject",
      "url": "https://example.com/logo.png"
    }
  },
  "description": "The city council voted 7-2 to approve a $2B transit expansion plan."
}
```

Key recommended properties: `headline` (max 110 chars), `image` (array of multiple sizes), `datePublished`/`dateModified` (ISO 8601), `author` (with `name` and `url`), `publisher` (with `name` and `logo`), `description`, `mainEntityOfPage`.

---

## LiveBlogPosting for the LIVE Badge

The `LiveBlogPosting` schema enables a red "LIVE" badge in Google Top Stories. No special approval or whitelisting is needed.

### Implementation

```json
{
  "@context": "https://schema.org",
  "@type": "LiveBlogPosting",
  "headline": "Election Night Results -- Live Updates",
  "datePublished": "2026-03-06T19:00:00+00:00",
  "dateModified": "2026-03-06T23:45:00+00:00",
  "coverageStartTime": "2026-03-06T19:00:00+00:00",
  "coverageEndTime": "2026-03-07T03:00:00+00:00",
  "author": {
    "@type": "Person",
    "name": "News Desk"
  },
  "liveBlogUpdate": [
    {
      "@type": "BlogPosting",
      "headline": "First results from District 5",
      "datePublished": "2026-03-06T20:15:00+00:00",
      "articleBody": "With 30% of precincts reporting, the incumbent leads by 4 points."
    },
    {
      "@type": "BlogPosting",
      "headline": "Polls close in three more districts",
      "datePublished": "2026-03-06T21:00:00+00:00",
      "articleBody": "Polls have now closed in Districts 7, 8, and 12."
    }
  ]
}
```

### Critical Details

- Align `dateModified` in the parent `LiveBlogPosting` with the latest `liveBlogUpdate` timestamp.
- Each `BlogPosting` entry must include `articleBody`.
- Keep updating the markup as new entries are added -- Google recrawls to detect changes.
- Only about 3.5% of Top Stories results display the LIVE badge, so competition is limited.

---

## VideoObject for News Video

Use `VideoObject` when a video is the primary content of the page.

```json
{
  "@context": "https://schema.org",
  "@type": "VideoObject",
  "name": "Mayor Announces New Policy",
  "description": "Full press conference on the new housing policy.",
  "thumbnailUrl": "https://example.com/thumbs/mayor-press.jpg",
  "uploadDate": "2026-03-06T14:00:00+00:00",
  "duration": "PT12M30S",
  "contentUrl": "https://example.com/video/mayor-press.mp4",
  "embedUrl": "https://example.com/embed/mayor-press"
}
```

**Important**: Google only indexes a page as a video result if the video is the main content. Embedded supplementary videos will be ignored for video rich results even with valid markup.

---

## Event Structured Data

For news coverage of upcoming events (conferences, hearings, rallies), `Event` schema produces rich results with date, time, and location.

```json
{
  "@context": "https://schema.org",
  "@type": "Event",
  "name": "City Budget Public Hearing",
  "startDate": "2026-04-15T18:00:00-05:00",
  "endDate": "2026-04-15T21:00:00-05:00",
  "location": {
    "@type": "Place",
    "name": "City Hall Chambers",
    "address": {
      "@type": "PostalAddress",
      "streetAddress": "100 Main Street",
      "addressLocality": "Springfield",
      "addressRegion": "IL"
    }
  },
  "description": "Public hearing on the proposed 2027 city budget."
}
```

Events must have a `name`, `startDate`, and `location` to be eligible for rich results. Only future events with public access qualify.

---

## Fact Check (ClaimReview) -- Deprecated

Google retired the ClaimReview rich result in 2025. Fact-check snippets no longer appear in search results.

- You **do not need to remove** existing ClaimReview markup; unused structured data causes no harm.
- The Fact Check Markup Tool and Fact Check Explorer remain available for third-party use but no longer trigger Google rich results.
- Consider alternative trust signals: author bios, editorial policies, and transparent sourcing.

---

## FAQ and HowTo Rich Results -- Deprecated

Google restricted FAQ rich results to authoritative government and health sites in August 2023, then effectively discontinued them entirely. HowTo rich results were fully removed by late 2023.

- Existing markup can remain in place without causing issues.
- Do not invest effort in adding new FAQ or HowTo schema for the purpose of rich results.
- FAQ content still has value for users and may help with AI-generated answers.

---

## Testing Structured Data

### Tools

| Tool | Purpose | URL |
|------|---------|-----|
| Rich Results Test | Checks if markup qualifies for Google rich results | https://search.google.com/test/rich-results |
| Schema Markup Validator | Validates against schema.org spec (not Google-specific) | https://validator.schema.org/ |
| Google Search Console | Reports structured data errors across your site | https://search.google.com/search-console |

### Workflow

1. Write your JSON-LD markup.
2. Paste the URL or code snippet into the **Rich Results Test** to confirm eligibility.
3. Use the **Schema Markup Validator** to check for spec-level issues the Rich Results Test may not flag.
4. Deploy to production.
5. Monitor **Search Console > Enhancements** for errors and warnings across all pages.

---

## Common Structured Data Errors and Fixes

### 1. Missing Required Properties

**Problem**: Schema is missing `author`, `datePublished`, or `image`.
**Fix**: Check the Google documentation for required and recommended properties per type.

### 2. Incorrect Date Format

**Problem**: Dates like `March 6, 2026` instead of ISO 8601.
**Fix**: Always use `YYYY-MM-DDThh:mm:ss+00:00` format.

```
Bad:  "datePublished": "March 6, 2026"
Good: "datePublished": "2026-03-06T08:00:00+00:00"
```

### 3. Markup for Hidden Content

**Problem**: Structured data references content not visible on the page.
**Fix**: Ensure all marked-up content is visible to users, or remove the markup.

### 4. Mismatched Timestamps in LiveBlogPosting

**Problem**: The parent `dateModified` does not match the latest `liveBlogUpdate` entry.
**Fix**: Update the parent `dateModified` every time you add a new live blog entry.

### 5. Image Too Small

**Problem**: Image referenced in structured data is below minimum size requirements.
**Fix**: Use images at least 1200px wide. Include multiple sizes in the `image` array.

### 6. Invalid JSON Syntax

**Problem**: Trailing commas, missing brackets, or unescaped quotes.
**Fix**: Validate JSON syntax before deploying. Use a linter or the Rich Results Test.

---

## Quick Reference Checklist

- [ ] `NewsArticle` schema on every article page with all recommended properties
- [ ] Images at 1200px+ wide, in 16:9 ratio, referenced in schema and og:image
- [ ] ISO 8601 dates for `datePublished` and `dateModified`
- [ ] Author markup with `name` and `url`
- [ ] Publisher markup with `name` and `logo`
- [ ] Core Web Vitals passing (LCP, INP, CLS)
- [ ] LiveBlogPosting schema on live coverage pages
- [ ] VideoObject schema on video-primary pages
- [ ] Event schema on event coverage pages
- [ ] Validate all markup with Rich Results Test before deployment
- [ ] Monitor Search Console Enhancements tab weekly


---

# Google Discover Optimization for News Sites

## What Is Google Discover

Google Discover is a personalized content feed available on mobile devices through the Google app and Chrome browser. Unlike traditional search, Discover surfaces content to users without a query. It uses machine learning to analyze browsing history, search activity, location data, and app usage to predict what a user wants to read next.

Discover appears below the search bar on Android home screens and within the Google app on iOS. It is strictly a mobile surface -- there is no desktop equivalent.

For news publishers, Discover represents a significant traffic channel with click-through rates averaging around 10%, far exceeding the roughly 2% CTR typical of standard search results. However, this traffic is inherently volatile and should be treated as supplemental to query-driven search traffic.

## How Discover Selects Content

Discover operates on a multi-stage pipeline that differs fundamentally from search ranking:

1. **Interest Matching.** Google builds a user interest profile from search behavior, location context, app usage, and content interactions. It then matches this profile against a dynamic index of eligible content mapped to named entities and topic clusters.

2. **Freshness Windowing.** Content is grouped into time windows, with newer content given default priority. A separate classification exists for strong evergreen content that can resurface over weeks or months.

3. **Entity Recognition.** Discover maps content to entities -- defined concepts such as people, organizations, events, and places. Content that clearly relates to recognized entities with established user interest gets priority.

4. **Quality Filtering.** Google applies E-E-A-T signals (Experience, Expertise, Authoritativeness, Trustworthiness) to filter content. Clickbait, misleading headlines, and low-quality pages are suppressed.

5. **Personalization Layer.** Final ranking is personalized per user. Two users with different interest profiles will see entirely different Discover feeds, even on the same topic.

Content is automatically eligible for Discover if it is indexed by Google and meets Discover content policies. No special tags or structured data are required for eligibility, though optimization significantly affects visibility.

## Image Requirements

Images are the single most important technical requirement for Discover visibility. Content without qualifying images will not generate a Discover card.

**Minimum specifications:**

- Width: at least 1200 pixels
- Resolution: at least 300K (high quality)
- Aspect ratio: 16:9 recommended for optimal card display
- Format: JPEG, PNG, or WebP

**The max-image-preview meta tag:**

Add this to every page's `<head>` section:

```html
<meta name="robots" content="max-image-preview:large">
```

This tag tells Google it is permitted to display a large image preview in Discover. Without it, your content will only generate small thumbnail cards, which receive dramatically lower engagement. Pages with large image cards see approximately 45% higher CTR compared to small thumbnail presentations.

**Image selection hierarchy:**

Google selects Discover thumbnails using multiple signals: the `og:image` meta tag, Schema.org `image` markup, and images within the page content. Ensure your primary image is specified in both Open Graph tags and structured data for consistent thumbnail selection.

**What to avoid:**

- Site logos as primary images (they lack editorial value)
- Stock photos that do not relate to the article content
- Images smaller than 1200px wide
- Decorative or generic header images

## Content Types That Perform Well

Based on analysis of high-performing Discover content, these categories consistently generate traffic:

**News and current events.** Breaking stories, investigative pieces, and in-depth reporting on trending topics. Timeliness matters, but depth determines sustained visibility.

**Evergreen explainers.** How-to guides, comprehensive topic overviews, and reference content. Discover surfaces these to users with matching interest profiles regardless of publication date.

**Visual storytelling.** Photo essays, infographics, and articles with strong visual components. The visual-first nature of the Discover feed rewards content with compelling imagery.

**Expert analysis and opinion.** Commentary from recognized authorities on specific topics. Author entity recognition plays a role here.

**Local and regional news.** The February 2026 update significantly increased the weight given to locally relevant content from websites based in the user's country.

**Content that underperforms:** Thin aggregation, rewritten press releases, listicles without original insight, and content with sensational or misleading headlines.

## The February 2026 Discover Core Update

On February 5, 2026, Google released the first core update ever scoped exclusively to Discover. The rollout completed on February 27, taking approximately 22 days. It initially targeted English-language users in the US, with global expansion planned for subsequent months.

**Key changes:**

- **Separate ranking system.** Discover content is now ranked independently from search results using a distinct algorithm tuned for interest-based consumption. Publishers can no longer assume that strong search rankings translate to Discover visibility.
- **Anti-clickbait enforcement.** Sites relying on sensational headlines experienced traffic drops of 30-60%. The update rewards substantive, original content over engagement-bait.
- **Local relevance boost.** Content from websites based in the user's country receives preferential treatment, benefiting regional and national publishers.
- **Entity authority over domain authority.** The update reduced the number of top-visible domains by 8.1%, favoring sites with demonstrated expertise on specific topics rather than broad domain authority.
- **AI content moderation.** Stronger filtering of AI-generated content that lacks original reporting or unique perspective.

**What this means for publishers:** Each channel -- search and Discover -- now requires its own optimization strategy, content approach, and performance tracking.

## Discover vs Google News

These are distinct surfaces with different algorithms, content preferences, and user behaviors:

| Dimension | Google Discover | Google News |
|-----------|----------------|-------------|
| User intent | Passive browsing | Active news seeking |
| Content freshness | Supports evergreen and timely content | Prioritizes breaking and recent news |
| Content scope | All topics including lifestyle, tech, sports | Primarily hard news and journalism |
| Ranking signals | User interest matching, engagement, entity relevance | Source authority, factual accuracy, freshness |
| Visual format | Large image cards, highly visual | Headlines and snippets, text-focused |
| Publisher requirements | Any indexed site meeting content policies | Publisher Center registration recommended |
| Traffic pattern | Unpredictable spikes and drops | More consistent for established news brands |
| Algorithm | Separate Discover-specific ranking (post-Feb 2026) | News-specific ranking system |

Optimizing for one does not guarantee visibility in the other. Most news publishers should maintain strategies for both surfaces.

## The Follow Feature

Users can follow specific publishers and creators in Discover. When a user follows your site, your new content appears in their dedicated "Following" tab, providing a more reliable content delivery channel compared to the algorithmic main feed.

**How it works:**

- Users tap the Follow button on your content cards in Discover
- Followed site updates appear in the "Following" tab in Chrome and the Google app
- Following signals feed back into the broader Discover algorithm, reinforcing topic interests
- The feature supports websites, YouTube channels, and social content creators

**For publishers:** Building a Follow audience provides a degree of insulation against algorithmic volatility. Encourage engagement with your Discover content to increase Follow adoption organically. There is no direct mechanism to prompt users to Follow from your website.

## Web and App Activity

Google Discover requires Web and App Activity to be enabled in the user's Google account. If a user disables this setting, Discover stops functioning entirely.

Discover uses this activity data to build and continuously update user interest profiles. Changes in user behavior -- such as reduced searching for a topic -- cause Discover to adapt the feed accordingly, potentially reducing traffic to content in that topic area.

This means Discover traffic for any given topic is influenced by aggregate user interest trends, not just your content quality. A decline in Discover traffic may reflect shifting user interests rather than a content quality problem.

## Tracking Discover Performance

### Google Search Console

Search Console is the primary and most accurate tool for Discover tracking. The Discover performance report shows:

- **Impressions:** How often your content appeared in Discover feeds
- **Clicks:** How many users tapped through to your content
- **CTR:** Click-through rate for your Discover appearances

Data is available for the last 16 months, grouped by page, country, Discover appearance type, and date. The report only appears if your site reaches a minimum threshold of Discover impressions.

Access the report at: Search Console > Performance > Discover

Data updates daily with up to a two-day processing delay.

### Google Analytics 4

GA4 does not recognize Google Discover as a separate traffic source. Discover visits are typically classified under Direct, Unassigned, or Referral traffic, making accurate attribution difficult. For reliable Discover metrics, rely on Search Console rather than GA4.

### Key metrics to monitor

- Traffic spikes and their correlation with specific content or topics
- CTR trends (declining CTR may indicate image or headline issues)
- Content lifespan in Discover (how long articles continue generating impressions)
- Geographic distribution of Discover traffic

## Entity-Based Optimization

The Discover algorithm relies heavily on entity recognition. To optimize for this:

**Build topical authority.** Publish consistently within defined topic areas rather than covering unrelated subjects sporadically. Google's systems identify expertise on a topic-by-topic basis.

**Use clear entity references.** Mention people, organizations, events, and places by their full, recognized names. Avoid ambiguous references that make entity mapping difficult.

**Structured data.** Implement Article, NewsArticle, or BlogPosting schema markup with complete author, publisher, and datePublished properties. This helps Google map your content to the correct entities.

**Author entities.** Establish author pages with biographical information, credentials, and links to published work. Author entity recognition contributes to E-E-A-T assessment.

**Consistent publishing cadence.** Sporadic coverage of trending topics no longer earns sustained Discover traffic after the February 2026 update. Regular publishing within your areas of expertise signals ongoing authority.

## Mobile Optimization Requirements

Since Discover is exclusively a mobile surface, mobile performance is non-negotiable:

- **Core Web Vitals.** Meet or exceed good thresholds for LCP, INP, and CLS. Slow-loading pages reduce Discover engagement signals.
- **Mobile-friendly design.** Responsive layouts that render correctly on all screen sizes. Use Google's mobile-friendly test to verify.
- **Page speed.** Target sub-2.5-second load times on mobile networks. Compress images, minimize render-blocking resources, and implement lazy loading for below-fold content.
- **No intrusive interstitials.** Full-screen popups and aggressive ad placements on mobile pages harm both user experience and Discover eligibility.
- **AMP (optional).** AMP is no longer required for Discover visibility but remains an option for publishers who want guaranteed fast mobile delivery.

## Content Policies

Google Discover enforces content policies that can result in reduced visibility or removal:

- Content must comply with Google Search Essentials (formerly Webmaster Guidelines)
- Sexually explicit, violent, or dangerous content is excluded
- Deceptive practices including cloaking and misleading redirects result in removal
- Content that contradicts established scientific or medical consensus may be suppressed
- Hate speech, harassment, and content promoting harm are prohibited
- Manipulated media and fabricated claims face enforcement

Sites that repeatedly violate these policies risk losing Discover eligibility entirely.

## Practical Implementation Checklist

1. Add `<meta name="robots" content="max-image-preview:large">` to all article pages
2. Ensure every article has at least one image at 1200px wide or larger
3. Implement `og:image` tags and Article/NewsArticle structured data
4. Set up and monitor the Discover performance report in Search Console
5. Audit headlines for clickbait patterns and replace with substantive, accurate titles
6. Establish consistent publishing schedules within your core topic areas
7. Verify mobile page speed and Core Web Vitals scores
8. Build author entity pages with credentials and expertise signals
9. Review content against Discover content policies
10. Treat Discover optimization as a separate workstream from search SEO
