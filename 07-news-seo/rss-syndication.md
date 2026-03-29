# RSS Feeds & Content Syndication

> RSS feed setup, content syndication, and distribution strategies.


---

# RSS/Atom Feeds & Content Syndication for News Sites (2025-2026)

## Comprehensive Technical Reference

---

## Table of Contents

1. [RSS Feed Setup for News Sites](#1-rss-feed-setup-for-news-sites)
2. [Atom Feed Format vs RSS 2.0](#2-atom-feed-format-vs-rss-20)
3. [Full RSS Feed vs Excerpt-Only Feed](#3-full-rss-feed-vs-excerpt-only-feed)
4. [RSS Feed Structure for Google News](#4-rss-feed-structure-for-google-news)
5. [How Google Uses RSS Feeds for Crawling and Indexing](#5-how-google-uses-rss-feeds-for-crawling-and-indexing)
6. [Media RSS (MRSS) for Video and Image Content](#6-media-rss-mrss-for-video-and-image-content)
7. [RSS Feed Auto-Discovery Meta Tags](#7-rss-feed-auto-discovery-meta-tags)
8. [Category-Specific RSS Feeds](#8-category-specific-rss-feeds)
9. [Author-Specific RSS Feeds](#9-author-specific-rss-feeds)
10. [Content Syndication Best Practices](#10-content-syndication-best-practices)
11. [Canonical Tags for Syndicated Content](#11-canonical-tags-for-syndicated-content)
12. [rel=canonical vs noindex for Republished Content](#12-relcanonical-vs-noindex-for-republished-content)
13. [Google's Stance on Content Syndication (2025-2026)](#13-googles-stance-on-content-syndication-2025-2026)
14. [PubSubHubbub / WebSub for Real-Time Feed Updates](#14-pubsubhubbub--websub-for-real-time-feed-updates)
15. [Feed Validation Tools and Testing](#15-feed-validation-tools-and-testing)
16. [Feed Frequency and Update Best Practices](#16-feed-frequency-and-update-best-practices)
17. [How to Handle Paywalled Content in RSS Feeds](#17-how-to-handle-paywalled-content-in-rss-feeds)
18. [Apple News Format and Integration](#18-apple-news-format-and-integration)
19. [Flipboard and Other Aggregator Optimization](#19-flipboard-and-other-aggregator-optimization)
20. [Complete Working RSS Feed XML Code Examples](#20-complete-working-rss-feed-xml-code-examples)

---

## 1. RSS Feed Setup for News Sites

### RSS 2.0 Complete XML Specification

RSS 2.0 (Really Simple Syndication) is an XML-based format frozen at version 2.0.1. The specification is maintained by the RSS Advisory Board at rssboard.org.

### Document Structure

```
rss (root, version="2.0")
  channel (exactly one)
    [channel elements]
    item (zero or more)
      [item elements]
```

### Required Channel Elements

| Element | Description |
|---------|-------------|
| `<title>` | The name of the channel/publication |
| `<link>` | URL to the corresponding HTML website |
| `<description>` | Phrase or sentence describing the channel |

### Optional Channel Elements

| Element | Description |
|---------|-------------|
| `<language>` | Language code (e.g., `en-us`, `fr`) per ISO 639 |
| `<copyright>` | Copyright notice for channel content |
| `<managingEditor>` | Email of the editorial lead |
| `<webMaster>` | Email of the technical lead |
| `<pubDate>` | Publication date of the channel content (RFC 822) |
| `<lastBuildDate>` | Last modification time of the channel (RFC 822) |
| `<category>` | Category classification (optional `domain` attribute) |
| `<generator>` | Program that generated the channel |
| `<docs>` | URL to RSS specification documentation |
| `<cloud>` | Register for update notifications (publish-subscribe) |
| `<ttl>` | Time-to-live: minutes the feed can be cached |
| `<image>` | GIF, JPEG, or PNG image for the channel |
| `<skipHours>` | Hours (0-23) when aggregators can skip fetching |
| `<skipDays>` | Days of the week when aggregators can skip fetching |

### Required Item Elements

At minimum, every `<item>` must contain at least one of `<title>` or `<description>`.

### All Item Elements

| Element | Description |
|---------|-------------|
| `<title>` | Title of the item/article |
| `<link>` | URL of the item/article |
| `<description>` | Synopsis or full content of the item |
| `<author>` | Email address of the author |
| `<category>` | Category (optional `domain` attribute for taxonomy) |
| `<comments>` | URL to comments page for the item |
| `<enclosure>` | Media attachment (requires `url`, `length`, `type`) |
| `<guid>` | Globally unique identifier (optional `isPermaLink` attr) |
| `<pubDate>` | Publication date of item (RFC 822 format) |
| `<source>` | Channel the item came from (requires `url` attribute) |

### Date Format (RFC 822)

```
Mon, 06 Mar 2026 14:30:00 +0000
```

### Namespace Extensions

RSS 2.0 supports namespace extensions. Common namespaces for news feeds:

```xml
xmlns:dc="http://purl.org/dc/elements/1.1/"
xmlns:content="http://purl.org/rss/1.0/modules/content/"
xmlns:atom="http://www.w3.org/2005/Atom"
xmlns:media="http://search.yahoo.com/mrss/"
```

---

## 2. Atom Feed Format vs RSS 2.0

### Comparison Table

| Feature | RSS 2.0 | Atom 1.0 |
|---------|---------|----------|
| **Standard** | RSS Advisory Board | IETF RFC 4287 |
| **Content types** | Text/escaped HTML only | Text, HTML, XHTML, XML, binary |
| **Summary vs content** | Single `<description>` field | Separate `<summary>` and `<content>` |
| **Date format** | RFC 822 | RFC 3339 (ISO 8601) |
| **Namespace support** | Limited | Full XML namespace support |
| **Required ID** | Optional `<guid>` | Required `<id>` (IRI) |
| **Link flexibility** | Single `<link>` per item | Multiple `<link>` with `rel` attributes |
| **Author detail** | Email only | Name, email, URI as structured data |
| **Internationalization** | `xml:lang` on channel | `xml:lang` on any element |
| **Self-reference** | Not supported | `<link rel="self">` built-in |
| **Pagination** | Not supported | `<link rel="next/prev">` supported |
| **Adoption** | CNN, NYT, most CMS defaults | Google, many APIs |

### Recommendation for News Sites

**Use RSS 2.0 as your primary feed** for the following reasons:
- Widest compatibility with feed readers and aggregators
- Required format for Google News Publisher Center (historically)
- Required for Flipboard, Apple News (RSS mode), and most aggregators
- Podcast directories (Apple Podcasts, Spotify) require RSS 2.0

**Also offer Atom 1.0** if your CMS supports it because:
- Better content typing (distinguishes HTML from plain text)
- Built-in pagination for large feeds
- Cleaner specification with fewer ambiguities

**Best practice**: Offer both formats. Most CMS platforms (WordPress, Ghost, etc.) generate both automatically.

---

## 3. Full RSS Feed vs Excerpt-Only Feed

### SEO Implications

| Factor | Full Content Feed | Excerpt-Only Feed |
|--------|-------------------|-------------------|
| **Traffic to site** | Lower (users read in reader) | Higher (forces click-through) |
| **Scraping risk** | High (full content easily stolen) | Low (only excerpt available) |
| **Google indexing** | Feed content may compete with pages | No competition risk |
| **User experience** | Better in feed readers | Requires extra click |
| **Ad revenue** | None from feed readers | Higher from site visits |
| **Google discovery** | Helps Google find content faster | Same discovery benefit |

### Google's Position

Google's John Mueller has confirmed that RSS feeds have no direct ranking benefit. However, RSS feeds function similarly to sitemaps for URL discovery, helping Google find and index new content faster.

### Recommendation for News Sites

**Use excerpt-only feeds (300+ characters) with a link to the full article.** Reasons:

1. **Drives traffic** to your site where you control monetization
2. **Prevents content scraping** from automated bots that harvest full feeds
3. **Satisfies aggregator requirements** (Flipboard requires 300+ character descriptions)
4. **No SEO penalty** -- Google does not rank you higher for full-content feeds
5. **Protects paywalled content** from leaking through RSS

**Exception**: If you use WebSub/PubSubHubbub for real-time indexing, include enough content for Google to understand the article topic.

---

## 4. RSS Feed Structure for Google News

### Critical Update (2024-2025)

**Google News no longer accepts RSS feed submissions through Publisher Center.** Google has transitioned to automatically-generated publication pages. However, RSS feeds still serve an important role:

1. **URL discovery** -- Google Feedfetcher still crawls RSS feeds
2. **WebSub notifications** -- Feeds with WebSub get faster indexing
3. **Third-party aggregators** -- Flipboard, Apple News, etc. still require RSS

### Google News Sitemap (Now Primary Method)

Google News now relies on **News Sitemaps** rather than RSS feeds. The namespace is:

```
http://www.google.com/schemas/sitemap-news/0.9
```

### Required News Sitemap Elements

| Element | Description |
|---------|-------------|
| `<news:news>` | Parent container for news metadata |
| `<news:publication>` | Publication details container |
| `<news:name>` | Publication name (must match Google News exactly) |
| `<news:language>` | ISO 639 language code |
| `<news:publication_date>` | W3C date format (YYYY-MM-DD or full datetime) |
| `<news:title>` | Article title (Google may truncate at ~70 chars) |

### News Sitemap Rules

- Maximum 1,000 URLs per news sitemap file
- Only include articles from the last 2 days
- Remove `<news:news>` metadata from URLs older than 2 days
- Update continuously rather than creating new files per update
- The `<news:keywords>` element is deprecated but still processed

See the code examples section (Section 20) for complete XML.

---

## 5. How Google Uses RSS Feeds for Crawling and Indexing

### Google Feedfetcher

Google operates a dedicated crawler called **Feedfetcher** specifically for RSS and Atom feeds.

**Technical details:**
- **User agent**: `Feedfetcher-Google`
- **Crawl frequency**: No more than once per hour on average; frequently updated sites may be crawled more often
- **robots.txt**: Feedfetcher **ignores robots.txt** because requests originate from explicit user/service actions
- **Scope**: Crawls a single URL provided to it; does not follow links within feeds
- **IP ranges**: Published in `user-triggered-fetchers-google.json`

### Discovery vs. Indexing

RSS feeds serve Google in two distinct ways:

1. **URL Discovery** -- When Google encounters a feed URL, it extracts all `<link>` elements from `<item>` entries and adds them to its crawl queue. This is similar to how sitemaps work but feeds get checked more frequently.

2. **Freshness Signal** -- Google crawls RSS feeds more frequently than XML sitemaps. Google has explicitly stated that sitemaps are downloaded less frequently than RSS feeds. For news sites, this means RSS + WebSub is the fastest path to indexing.

### Feed + WebSub = Fastest Indexing

The combination of RSS feeds with WebSub (PubSubHubbub) is the single fastest way to get new content into Google's index. When you publish:

1. CMS generates/updates RSS feed
2. WebSub hub is pinged
3. Google's subscriber receives notification
4. Feedfetcher immediately crawls the feed
5. New URLs are sent to Google's crawl queue at high priority

### What NOT to Do

- Do not block Feedfetcher via robots.txt (it ignores robots.txt anyway)
- Do not serve different content to Feedfetcher vs. regular users (cloaking)
- Do not include URLs in feeds that are blocked by robots.txt on your site
- Do not include noindex pages in your RSS feed

---

## 6. Media RSS (MRSS) for Video and Image Content

### Overview

Media RSS (MRSS) is an RSS extension (namespace) for syndicating multimedia content. Current version is 1.5.1, maintained by the RSS Advisory Board.

### Namespace Declaration

```xml
xmlns:media="http://search.yahoo.com/mrss/"
```

### Core MRSS Elements

#### media:content

The primary element for media objects.

```xml
<media:content
  url="https://example.com/video.mp4"
  fileSize="12345678"
  type="video/mp4"
  medium="video"
  isDefault="true"
  expression="full"
  bitrate="128"
  framerate="25"
  samplingrate="44100"
  channels="2"
  duration="185"
  height="720"
  width="1280"
  lang="en" />
```

**Attributes:**
| Attribute | Description |
|-----------|-------------|
| `url` | Direct URL to media object (required if no player) |
| `fileSize` | File size in bytes |
| `type` | MIME type (video/mp4, image/jpeg, etc.) |
| `medium` | Type: image, audio, video, document, executable |
| `isDefault` | Boolean -- default object in a group |
| `expression` | full, sample, or nonstop |
| `bitrate` | Kilobits per second |
| `framerate` | Frames per second |
| `duration` | Seconds |
| `height` / `width` | Pixels |
| `lang` | RFC 3066 language code |

#### media:group

Groups multiple media objects representing the same content (e.g., different resolutions):

```xml
<media:group>
  <media:content url="https://example.com/video-hd.mp4" type="video/mp4" width="1920" height="1080" />
  <media:content url="https://example.com/video-sd.mp4" type="video/mp4" width="640" height="360" />
</media:group>
```

#### media:thumbnail

```xml
<media:thumbnail url="https://example.com/thumb.jpg" width="640" height="360" time="00:01:30" />
```

#### Other MRSS Elements

| Element | Purpose |
|---------|---------|
| `<media:title>` | Title of the media (attr: `type="plain\|html"`) |
| `<media:description>` | Description (attr: `type="plain\|html"`) |
| `<media:keywords>` | Comma-separated keywords |
| `<media:category>` | Category (attrs: `scheme`, `label`) |
| `<media:credit>` | Credits (attrs: `role`, `scheme`) |
| `<media:copyright>` | Copyright info (attr: `url`) |
| `<media:rating>` | Rating (attr: `scheme` e.g., `urn:simple` or `urn:v-chip`) |
| `<media:player>` | URL of player page (attrs: `url`, `width`, `height`) |
| `<media:restriction>` | Access restrictions (attrs: `relationship`, `type`) |
| `<media:embed>` | Embed parameters for the player |

### MRSS for News Sites: Practical Use

For news sites, MRSS is primarily used for:
- **Featured images** on articles (via `media:content` with `medium="image"`)
- **Video stories** embedded in articles
- **Photo galleries** using `media:group`
- **Podcast/audio** segments within articles

---

## 7. RSS Feed Auto-Discovery Meta Tags

### Specification

RSS auto-discovery uses the `<link>` element in the HTML `<head>` to enable browsers and feed readers to find feeds automatically.

### Implementation

```html
<!-- RSS 2.0 feed -->
<link rel="alternate"
      type="application/rss+xml"
      title="Site Name - RSS Feed"
      href="https://www.example.com/feed.xml" />

<!-- Atom feed -->
<link rel="alternate"
      type="application/atom+xml"
      title="Site Name - Atom Feed"
      href="https://www.example.com/atom.xml" />
```

### Attribute Requirements

| Attribute | Requirement |
|-----------|-------------|
| `rel` | Must be `"alternate"` (lowercase) |
| `type` | Must be `"application/rss+xml"` for RSS or `"application/atom+xml"` for Atom (lowercase) |
| `title` | Human-readable label; helps users distinguish between multiple feeds |
| `href` | Full absolute URL to the feed (avoid relative paths for compatibility) |

### Multiple Feed Discovery (News Sites)

News sites should declare multiple feeds for different sections:

```html
<head>
  <!-- Main feed -->
  <link rel="alternate" type="application/rss+xml"
        title="Daily Tribune - All Stories"
        href="https://www.dailytribune.com/feed.xml" />

  <!-- Category feeds -->
  <link rel="alternate" type="application/rss+xml"
        title="Daily Tribune - Politics"
        href="https://www.dailytribune.com/politics/feed.xml" />

  <link rel="alternate" type="application/rss+xml"
        title="Daily Tribune - Technology"
        href="https://www.dailytribune.com/technology/feed.xml" />

  <!-- Atom alternative -->
  <link rel="alternate" type="application/atom+xml"
        title="Daily Tribune - Atom Feed"
        href="https://www.dailytribune.com/atom.xml" />
</head>
```

### Best Practices

- Place the primary/main feed first (it is treated as default by most readers)
- Use full absolute URLs, not relative paths
- On category pages, include both the category-specific feed AND the main feed
- On author pages, include the author-specific feed
- Always use lowercase for `rel` and `type` values

---

## 8. Category-Specific RSS Feeds

### URL Structure Patterns

For a news site with sections like Politics, Business, Technology, Sports:

```
Main feed:       /feed.xml
Politics:        /politics/feed.xml
Business:        /business/feed.xml
Technology:      /technology/feed.xml
Sports:          /sports/feed.xml
Opinion:         /opinion/feed.xml
Breaking News:   /breaking/feed.xml
```

### WordPress Default Category Feeds

WordPress generates category feeds automatically:

```
https://example.com/category/politics/feed/
https://example.com/category/business/feed/
https://example.com/category/technology/feed/
```

### Combined Category + Tag Feeds (WordPress)

```
https://example.com/category/politics/tag/election/feed/
```

### Implementation in Custom CMS

Each category feed is a separate RSS 2.0 document filtered to only include items from that category. The `<channel>` metadata should reflect the category:

```xml
<channel>
  <title>Daily Tribune - Politics</title>
  <link>https://www.dailytribune.com/politics</link>
  <description>Latest political news from the Daily Tribune</description>
  <category>Politics</category>
  <language>en-us</language>
  <!-- items filtered to politics category only -->
</channel>
```

### Benefits for News Sites

1. **Aggregator optimization** -- Flipboard recommends creating magazines per section with dedicated RSS feeds
2. **Reader choice** -- Subscribers can follow only topics they care about
3. **Syndication granularity** -- License specific sections to syndication partners
4. **Google discovery** -- More feeds means more entry points for Feedfetcher

---

## 9. Author-Specific RSS Feeds

### URL Structure

```
/author/jane-smith/feed.xml
/author/john-doe/feed.xml
/byline/jane-smith/feed.xml
```

### WordPress Default Author Feeds

```
https://example.com/author/jane-smith/feed/
```

### RSS Feed Structure for Author Feeds

```xml
<channel>
  <title>Daily Tribune - Articles by Jane Smith</title>
  <link>https://www.dailytribune.com/author/jane-smith</link>
  <description>All articles by Jane Smith, Senior Political Correspondent</description>
  <managingEditor>jane.smith@dailytribune.com (Jane Smith)</managingEditor>
  <language>en-us</language>
  <!-- items filtered to this author only -->
</channel>
```

### Auto-Discovery on Author Pages

On each author's profile/archive page, include:

```html
<link rel="alternate" type="application/rss+xml"
      title="Articles by Jane Smith"
      href="https://www.dailytribune.com/author/jane-smith/feed.xml" />
```

### Use Cases

- Readers following a specific journalist or columnist
- Syndication partners who license content from specific authors
- Internal monitoring of author output
- Portfolio feeds for journalists

---

## 10. Content Syndication Best Practices

### What Is Content Syndication?

Content syndication is the practice of republishing your original content on third-party sites to reach a wider audience. For news publishers, this typically involves licensing articles to other news outlets, aggregators, or partner sites.

### Best Practices to Avoid Duplicate Content Issues

#### For the Original Publisher (Content Creator):

1. **Publish first, syndicate later** -- Implement a minimum 30-minute delay before distributing articles to syndication partners. This ensures Google identifies your version as the original.

2. **Maintain a high ratio of original content** -- Keep approximately 70% original content and 30% syndicated material on your site to maintain editorial authority.

3. **Include attribution requirements in contracts** -- Require syndication partners to link back to the original article.

4. **Use canonical link in the RSS feed** -- Include `<atom:link rel="canonical">` pointing to your original URL in each feed item.

5. **Register with Google News** -- Ensure your site is recognized as a source in Google News so Google understands you are the originator.

#### For the Syndication Partner (Republisher):

1. **Apply noindex to syndicated content** -- Google's current recommendation (updated 2023-2024) is to use `<meta name="robots" content="noindex">` on all syndicated articles.

2. **Alternatively, use Googlebot-News specific noindex** -- `<meta name="Googlebot-News" content="noindex">` prevents the article from appearing in Google News while potentially allowing it in web search (use with caution).

3. **Link back to the original** -- Include a visible attribution link to the source article.

4. **Do NOT modify the content substantially** -- If you change the content significantly, canonical signals become unreliable; noindex becomes even more important.

5. **robots.txt approach** -- Optionally block syndicated content directories:
   ```
   User-agent: Googlebot-News
   Disallow: /syndicated/
   ```

---

## 11. Canonical Tags for Syndicated Content

### Google's Updated Position (2023-2025)

**Google no longer recommends using canonical tags for syndicated content.** This is a major shift from earlier guidance.

### Why Canonical Tags Fail for Syndication

1. **Cross-domain canonical is a hint, not a directive** -- Google can and does ignore cross-domain canonical tags.
2. **Content differences** -- Syndicated content often has different headers, footers, ads, and navigation, making it "very different" from the original in Google's assessment.
3. **Authority signals** -- If the syndication partner's site has higher domain authority, Google may prefer that version despite the canonical tag.
4. **Case study evidence** -- Tracking of 3,000+ syndicated news articles showed Google frequently ranked the syndicated version over the original, even with correct canonical tags.

### If You Still Use Canonical Tags

If contractual obligations require canonical tags instead of noindex:

**On the syndication partner's page:**
```html
<link rel="canonical" href="https://originalpublisher.com/article-slug" />
```

**In HTTP headers (for non-HTML content):**
```
Link: <https://originalpublisher.com/article-slug>; rel="canonical"
```

### Key Limitation

Canonical tags cannot be combined with noindex on the same page. If a page has both, Google may ignore the canonical. Use one or the other, not both.

---

## 12. rel=canonical vs noindex for Republished Content

### Direct Comparison

| Factor | rel=canonical | noindex |
|--------|--------------|---------|
| **Google's 2025 recommendation** | NOT recommended for syndication | Recommended |
| **Behavior** | Hint (can be ignored) | Directive (almost always obeyed) |
| **Cross-domain** | Unreliable | Reliable |
| **Effect** | Consolidates signals to canonical URL | Removes page from index entirely |
| **Risk** | Google may index syndicated version anyway | Syndication partner loses search traffic |
| **Content must match** | Should be identical for best results | Works regardless of content differences |
| **Partner willingness** | Easier to negotiate (less impactful to partner) | Harder to negotiate (partner loses SEO value) |

### Decision Framework

**Use noindex when:**
- You are the original publisher and want maximum protection
- The syndication partner agrees to it
- You are starting a new syndication relationship

**Use canonical when:**
- Legacy contracts require it
- The syndication partner refuses noindex
- Content is an exact replica (no modifications)

**Use both approaches (different directives):**
- `<meta name="Googlebot-News" content="noindex">` on the partner site (removes from Google News only)
- `<link rel="canonical" href="original-url">` as a secondary signal for web search

### Implementation on Syndication Partner Sites

**Recommended (noindex):**
```html
<head>
  <meta name="robots" content="noindex, follow">
  <!-- OR specifically for Google News only: -->
  <meta name="Googlebot-News" content="noindex">
</head>
```

**Alternative (canonical):**
```html
<head>
  <link rel="canonical" href="https://originalpublisher.com/the-article" />
</head>
```

---

## 13. Google's Stance on Content Syndication (2025-2026)

### Official Google Positions

1. **No duplicate content penalty** -- Google does not penalize sites for having duplicate content unless it is deceptive or manipulative. However, duplicate content dilutes ranking signals.

2. **Noindex over canonical** -- Google's official documentation was updated to recommend noindex instead of canonical for syndication partners. The rationale is that noindex does exactly what cross-domain canonical attempts to do -- prevent a syndicated page from outranking the original -- but does it more reliably.

3. **De-duplication happens in three stages:**
   - Crawl stage: identifies URL patterns that appear identical
   - Index stage: removes duplicate pages from the index
   - Rank stage: displays only the most relevant version in results

4. **Syndicated content does not pass ranking signals** -- Google has clarified that when syndicated content is properly handled (noindex on partner), the ranking signals remain with the original publisher.

5. **September 2025 Spam Update** -- Google's spam update targeted content created for SEO manipulation, which includes abusive syndication practices (mass republishing solely to capture search traffic).

### AI Search Impact (2025-2026)

A new study by GSQi tracked syndicated content visibility across AI search tools (ChatGPT, Perplexity, Claude, Gemini). Key findings:
- AI search tools sometimes cite the original URL, sometimes the syndicated version
- Canonical tags helped for some publishers but were not foolproof
- AI search tools have their own de-duplication logic independent of Google's

### Practical Recommendations

1. Always publish original content first (30+ minute head start minimum)
2. Require noindex on all syndication partners
3. Use News Sitemaps to signal your content is original
4. Include `<atom:link rel="self">` in your RSS feeds
5. Monitor for unauthorized syndication using tools like Copyscape
6. Maintain a 70/30 ratio of original to syndicated content

---

## 14. PubSubHubbub / WebSub for Real-Time Feed Updates

### Overview

WebSub (formerly PubSubHubbub/PuSH) is a W3C Recommendation (open standard) for real-time publish-subscribe communication. It enables instant notification when feeds are updated, replacing the polling model.

### How It Works

```
Publisher --> Hub --> Subscriber (Google, feed readers)
     |         ^
     |         |
     +-- ping -+
```

1. **Publisher** updates their RSS/Atom feed
2. **Publisher** sends a ping to the WebSub hub
3. **Hub** fetches the updated feed
4. **Hub** pushes the new content to all **Subscribers**

### Implementation

#### Step 1: Declare the Hub in Your Feed

**In RSS 2.0:**
```xml
<channel>
  <atom:link rel="hub" href="https://pubsubhubbub.appspot.com" />
  <atom:link rel="self" href="https://www.example.com/feed.xml" />
  <!-- ... -->
</channel>
```

**In Atom:**
```xml
<feed>
  <link rel="hub" href="https://pubsubhubbub.appspot.com" />
  <link rel="self" href="https://www.example.com/atom.xml" />
  <!-- ... -->
</feed>
```

#### Step 2: Ping the Hub on Publish

Send an HTTP POST to the hub whenever you publish:

```bash
curl -X POST https://pubsubhubbub.appspot.com/ \
  -d "hub.mode=publish" \
  -d "hub.url=https://www.example.com/feed.xml"
```

#### Step 3: Google Subscribes Automatically

Google's Feedfetcher automatically subscribes to feeds that declare a WebSub hub. No manual subscription is needed.

### Available Hubs

| Hub | URL | Notes |
|-----|-----|-------|
| Google Hub | `https://pubsubhubbub.appspot.com` | Most widely used, free |
| Superfeedr | `https://websub.superfeedr.com/` | Commercial, reliable |
| Self-hosted | Various | Use the W3C WebSub spec |

### Why This Matters for News

- RSS feeds with WebSub are the **fastest way** to get content into Google's index
- Google explicitly states that WebSub-enabled feeds are fetched more quickly
- For breaking news, the difference between polling (hourly) and push (seconds) is critical
- WordPress has a WebSub plugin that handles all of this automatically

---

## 15. Feed Validation Tools and Testing

### Primary Validators

| Tool | URL | Capabilities |
|------|-----|-------------|
| **W3C Feed Validator** | https://validator.w3.org/feed/ | Validates RSS 2.0 and Atom 1.0 against specs |
| **RSS Validator** | https://rssvalidator.app/ | XML syntax, W3C compliance, feed preview |
| **Feed Validator** | https://www.feedvalidator.org/ | Community-maintained, validates Atom and RSS |

### What to Validate

1. **XML well-formedness** -- Proper encoding, closed tags, escaped characters
2. **RSS 2.0 compliance** -- Required elements present, correct structure
3. **Date formats** -- RFC 822 for RSS, RFC 3339 for Atom
4. **Character encoding** -- UTF-8 declared and used consistently
5. **Media elements** -- Enclosure URLs accessible, MIME types correct
6. **Namespace declarations** -- All used namespaces properly declared
7. **URL validity** -- All links resolve (no 404s)
8. **Feed size** -- Keep under 1MB for best compatibility

### Testing Checklist for News Site Feeds

- [ ] Main feed validates with W3C validator (zero errors)
- [ ] All category feeds validate
- [ ] Author feeds validate
- [ ] `pubDate` uses correct RFC 822 format with timezone
- [ ] `guid` elements are truly unique and stable
- [ ] `enclosure` media URLs are accessible (not behind auth)
- [ ] Feed auto-discovery `<link>` tags present in HTML `<head>`
- [ ] WebSub hub declaration present in feed
- [ ] Feed is accessible without authentication
- [ ] Feed is not blocked by robots.txt
- [ ] Feed MIME type served as `application/rss+xml` (or `application/xml`)
- [ ] Feed character encoding is UTF-8
- [ ] Items are ordered by date (newest first)
- [ ] Feed contains at least 20 recent items

---

## 16. Feed Frequency and Update Best Practices

### How Often to Update Your Feed

| Site Type | Recommended Update Frequency | Items in Feed |
|-----------|------------------------------|---------------|
| Breaking news site | Real-time (on every publish) | 50-100 items |
| Daily news site | Every publish + hourly regeneration | 30-50 items |
| Weekly publication | On publish | 20-30 items |
| Magazine/monthly | On publish | 15-20 items |

### TTL (Time-to-Live) Settings

The `<ttl>` element tells aggregators how many minutes to cache the feed:

```xml
<ttl>15</ttl>   <!-- Breaking news: check every 15 minutes -->
<ttl>60</ttl>   <!-- Daily news: check every hour -->
<ttl>1440</ttl> <!-- Weekly: check every 24 hours -->
```

### Best Practices

1. **Use WebSub** -- Push updates instead of relying on polling
2. **Keep feed size manageable** -- 50-100 items maximum; large feeds slow down aggregators
3. **Use `<lastBuildDate>`** -- Helps aggregators know if the feed has changed without downloading all items
4. **Stable GUIDs** -- Never change the `<guid>` of an existing item; only update `<pubDate>` if the article content changes
5. **Avoid retroactive changes** -- Do not alter old items unless there is a correction; aggregators may re-display updated items as new
6. **Set proper HTTP caching headers** on the feed URL:
   ```
   Cache-Control: public, max-age=900
   ETag: "abc123"
   Last-Modified: Mon, 06 Mar 2026 14:30:00 GMT
   ```
7. **Support conditional GET** -- Respond to `If-Modified-Since` and `If-None-Match` headers with `304 Not Modified` when feed has not changed

---

## 17. How to Handle Paywalled Content in RSS Feeds

### The Challenge

Paywalled content creates tension: you want Google to index the full article, but you do not want to give away the content for free in the RSS feed.

### Recommended Approach

#### In the RSS Feed: Excerpt Only

```xml
<item>
  <title>Exclusive: Major Policy Change Expected</title>
  <link>https://www.example.com/exclusive-policy-change</link>
  <description>
    Government officials are preparing a significant policy shift
    that could affect millions of citizens. Our sources reveal...
    [Subscribe to read the full article]
  </description>
  <pubDate>Mon, 06 Mar 2026 10:00:00 +0000</pubDate>
  <guid isPermaLink="true">https://www.example.com/exclusive-policy-change</guid>
  <category>Exclusive</category>
</item>
```

#### On the Web Page: Structured Data for Paywalled Content

```json
{
  "@context": "https://schema.org",
  "@type": "NewsArticle",
  "headline": "Exclusive: Major Policy Change Expected",
  "isAccessibleForFree": false,
  "hasPart": {
    "@type": "WebPageElement",
    "isAccessibleForFree": false,
    "cssSelector": ".paywall"
  }
}
```

#### HTML Implementation

```html
<div class="article">
  <p>Government officials are preparing a significant policy shift...</p>
  <div class="paywall">
    <p>The full details of the policy include...</p>
    <!-- Paywalled content here -->
  </div>
</div>
```

### Key Rules

1. **Googlebot must be able to access the full paywalled content** for indexing (use flexible sampling or first-click-free equivalent)
2. **The structured data tells Google this is paywalled, not cloaking** -- without it, showing full content to Googlebot but not users violates Google's spam policies
3. **RSS feed should only contain the free excerpt** -- never leak paywalled content through feeds
4. **Use `.class` selectors only** in the `cssSelector` property (not IDs or complex selectors)
5. Multiple paywalled sections can use an array in `hasPart`

---

## 18. Apple News Format and Integration

### Two Integration Methods

| Method | RSS Feed | Apple News Format (ANF) |
|--------|----------|------------------------|
| **Content quality** | Basic formatting | Rich, magazine-quality layout |
| **Analytics** | No access to Apple News analytics | Full analytics dashboard |
| **Advertising** | No ad support | Publishers keep 100% of ad revenue |
| **Monetization** | Limited | Full monetization options |
| **Availability** | All regions | US, UK, Canada, Australia |
| **Effort** | Low (just provide RSS) | Higher (requires ANF templates) |

### RSS-Based Integration (Basic)

If you are outside supported ANF regions or want a simple setup:

1. Provide a standard RSS 2.0 feed URL to Apple News
2. Content will be auto-formatted using Apple's default templates
3. You will NOT get analytics or ad support

### Apple News Format (Recommended)

ANF is a JSON-based document format. Key resources:
- Apple News Format specification: https://developer.apple.com/apple-news/resources/
- News Publisher tool for submitting content
- News Partner Program for subscription publications (15% commission rate from day one)

### RSS Feed Requirements for Apple News

If using RSS-based integration:
- Valid RSS 2.0
- Full article content in `<description>` or `<content:encoded>`
- High-resolution images (minimum 500px wide)
- Clean HTML in content (no JavaScript, iframes, or complex CSS)
- Correct `<pubDate>` timestamps
- Unique `<guid>` per article

---

## 19. Flipboard and Other Aggregator Optimization

### Flipboard RSS Requirements

**Required Channel Elements:**
- `<title>` -- Feed name
- `<link>` -- Feed URL
- `<description>` -- Brief summary
- `<language>` -- ISO 639 code (e.g., "en", "en-US")

**Required Item Elements:**
- `<title>` -- Article headline (proper HTML character encoding)
- `<link>` -- Article URL (must match feed domain)
- `<description>` -- Excerpt of 300+ characters minimum
- `<pubDate>` -- ISO 8601 or RFC 822 format with timezone
- `<guid>` -- Unique identifier (can be the article URL)
- `<dc:creator>` -- Author attribution (Dublin Core namespace)
- `<enclosure>` -- Image or video media element

**Image Specifications:**
- Minimum 500 pixels on shortest dimension
- High-resolution preferred
- Each article should have a distinct/unique image
- No reusing the same image across multiple articles

**Video Requirements:**
- Mobile-friendly MP4 format preferred

**Feed Rules:**
- At least 20 most recent items
- Ordered by date (newest first)
- Content older than 90 days will not display
- Compliant with W3C RSS 2.0 specification
- No password protection
- Avoid URL redirects
- Do not block AWS IP ranges (Flipboard crawls from AWS)

### Flipboard Publisher Strategy

1. Create a Flipboard Publisher Account
2. Create separate magazines for each news section
3. Assign section-specific RSS feeds to each magazine
4. Combine automated RSS feeds with hand-curated content
5. Aim for the RED Bolt (Reader Enhanced Display) by using mobile-optimized web designs

### Other Aggregators

| Aggregator | Feed Format | Key Requirements |
|------------|-------------|-----------------|
| **Flipboard** | RSS 2.0 | 300+ char descriptions, images 500px+, dc:creator |
| **Apple News** | RSS 2.0 / ANF | Full content preferred for RSS mode |
| **Google News** | News Sitemap | No longer accepts RSS; uses sitemaps |
| **Microsoft Start** | RSS 2.0 | Standard RSS with images |
| **SmartNews** | RSS 2.0 | Standard RSS, fast-loading pages |
| **Feedly** | RSS 2.0 / Atom | Standard feeds, WebSub for real-time |
| **NewsBreak** | RSS 2.0 | Publisher application required |

---

## 20. Complete Working RSS Feed XML Code Examples

All code examples are provided in separate files for easy copy-paste use. See:

- `rss-feed-news-site.xml` -- Complete RSS 2.0 feed for a news site
- `rss-feed-with-mrss.xml` -- RSS feed with Media RSS extensions
- `atom-feed-news-site.xml` -- Atom 1.0 feed for a news site
- `news-sitemap.xml` -- Google News sitemap
- `rss-category-feed.xml` -- Category-specific RSS feed
- `rss-author-feed.xml` -- Author-specific RSS feed

---

## Sources

- [RSS 2.0 Specification - RSS Advisory Board](https://www.rssboard.org/rss-specification)
- [Media RSS Specification - RSS Advisory Board](https://www.rssboard.org/media-rss)
- [RSS Autodiscovery - RSS Advisory Board](https://www.rssboard.org/rss-autodiscovery)
- [Google News Publisher Center - Technical Feed Requirements](https://support.google.com/news/publisher-center/answer/9545420)
- [Google Search Central - Create a News Sitemap](https://developers.google.com/search/docs/crawling-indexing/sitemaps/news-sitemap)
- [Google Search Central - Feedfetcher](https://developers.google.com/search/docs/crawling-indexing/feedfetcher)
- [Google Search Central - Paywalled Content Structured Data](https://developers.google.com/search/docs/appearance/structured-data/paywalled-content)
- [Google Search Central - Consolidate Duplicate URLs](https://developers.google.com/search/docs/crawling-indexing/consolidate-duplicate-urls)
- [Google Search Blog - Using RSS/Atom Feeds to Discover New URLs](https://developers.google.com/search/blog/2009/10/using-rssatom-feeds-to-discover-new)
- [Google No Longer Recommends Canonical Tags for Syndicated Content](https://searchengineland.com/google-no-longer-recommends-canonical-tags-for-syndicated-content-406491)
- [Why Noindexing Syndicated Content Is The Way - GSQi Case Study](https://www.gsqi.com/marketing-blog/news-syndication-seo-case-study/)
- [SEO Best Practices for Syndicated Content - Barry Adams](https://www.seoforgooglenews.com/p/syndicated-content-seo)
- [AI Search and Syndicated Content - GSQi](https://www.gsqi.com/marketing-blog/ai-search-and-syndicated-content/)
- [WebSub - W3C Recommendation](https://en.wikipedia.org/wiki/WebSub)
- [W3C Feed Validation Service](https://validator.w3.org/feed/)
- [Flipboard RSS Guidelines](https://about.flipboard.com/rss-guidelines/)
- [Apple News Resources - Apple Developer](https://developer.apple.com/apple-news/resources/)
- [Atom vs RSS 2.0 - RSS Feed Validator](https://rssvalidator.app/atom-vs-rss)
- [Google News Transitions to Auto-Generated Pages](https://support.google.com/news/publisher-center/answer/15898024)
- [Handling Legitimate Cross-Domain Content Duplication - Google](https://developers.google.com/search/blog/2009/12/handling-legitimate-cross-domain)
