# News Content & Editorial Guidelines

> E-E-A-T for news, editorial standards, and content freshness.


---

# E-E-A-T for News Publishers: A Practical Guide

## What Is E-E-A-T?

E-E-A-T stands for **Experience, Expertise, Authoritativeness, and Trustworthiness**. Google added the second "E" (Experience) to its Search Quality Rater Guidelines in December 2022 to better evaluate whether content creators have first-hand knowledge of their subject matter. **Trustworthiness** sits at the center of the framework -- it is the most important element, and the other three contribute to it.

For news publishers, E-E-A-T is not a direct ranking factor. It is a qualitative framework that Google's human quality raters use to assess search results. However, the signals that demonstrate E-E-A-T strongly correlate with what Google's algorithms reward, especially after the December 2025 core update extended E-E-A-T evaluation consistently across all content categories -- including news and media publishers.

## Why News Publishers Face Higher Scrutiny

Most news content falls under Google's **YMYL (Your Money or Your Life)** classification. The September 2025 Quality Rater Guidelines update expanded YMYL to explicitly include elections, government institutions, civic trust, and public interest reporting. News articles on health, finance, safety, legal matters, and civic topics carry the highest E-E-A-T bar because inaccurate information can directly harm readers.

Google quality raters evaluate YMYL news content by examining the reputation of the publisher, the qualifications of the author, the transparency of sourcing, and the accuracy of claims. A news site publishing health or financial reporting without visible editorial standards, named authors, or source attribution will be rated poorly -- regardless of how well-optimized the page is technically.

---

## Experience: Demonstrating First-Hand Reporting

Experience is what separates journalism from content marketing. Google rewards content that shows the creator has actually been present, witnessed events, or conducted original reporting rather than rewriting wire copy or aggregating other sources.

### How to Signal Experience

- **Use placelines.** Datelines like "WASHINGTON --" or "Reported from Kyiv" signal that a journalist was physically present.
- **Include original photos, video, or documents.** Visual evidence from the field demonstrates the author was there.
- **Describe the reporting process.** On investigative pieces, include a methodology sidebar explaining how the story was researched, how many interviews were conducted, and what documents were reviewed.
- **Write in first-person where appropriate.** Phrases like "In interviews with this newsroom" or "Documents reviewed by [Publication]" convey first-hand access.
- **Publish interviews and direct quotes.** Named sources with direct quotations demonstrate original reporting, not aggregation.

Experience signals matter more in 2026 because AI-generated content cannot replicate on-the-ground reporting. This is a competitive advantage for newsrooms that invest in original journalism.

---

## Expertise: Author Credentials and Qualifications

Expertise means the author has the knowledge or skill to write about the topic competently. For news, this includes both journalistic expertise (reporting, investigation, verification) and subject-matter expertise (a health reporter with a science background, a finance reporter with economics training).

### Building Author Expertise Signals

- **Create detailed author bio pages.** Each bylined writer should have a dedicated page listing their beat, years of experience, education, awards, and notable stories.
- **Link every article to the author's bio page.** The byline should be a clickable link, not plain text.
- **Highlight beat specialization.** A reporter covering cybersecurity for five years carries more weight than a generalist writing one story on the topic.
- **List credentials and certifications.** Relevant degrees, fellowships, professional memberships, and journalism awards demonstrate qualification.
- **Show the author's body of work.** Author pages should display recent and notable articles on their beat, reinforcing depth of coverage.

---

## Authoritativeness: Publisher and Author Reputation

Authoritativeness is about recognition. Is the publisher considered a go-to source on a topic? Are the authors cited by other outlets, invited to speak at events, or referenced by experts?

### Publisher-Level Authority Signals

- **Build topical authority through depth of coverage.** A newsroom that publishes 200 well-sourced articles on climate policy over three years will be recognized as authoritative on that topic. Sporadic coverage does not build authority.
- **Use topic cluster strategies.** Create pillar pages on major beats (e.g., "2026 Election Coverage Hub") and link all related articles back to them.
- **Earn citations from other publishers.** When other credible outlets link to your reporting as a source, Google interprets this as a strong authority signal.
- **Maintain consistent coverage.** Authority is built over time. Covering a beat consistently matters more than publishing one viral story.

### Author-Level Authority Signals

- **Maintain author profiles on external platforms.** Active LinkedIn profiles, journalism association memberships, and conference speaking engagements all contribute to an author's perceived authority.
- **Use the `sameAs` property in schema markup** to connect author bio pages to their LinkedIn, Twitter/X, Wikipedia, and other professional profiles.
- **Encourage authors to publish bylined analysis or commentary** on recognized platforms beyond your own site.

---

## Trustworthiness: The Foundation of E-E-A-T

Trustworthiness is the element that ties everything together. A publisher can have experienced, expert, authoritative writers -- but if readers and Google cannot verify that the publisher operates transparently and ethically, trust collapses.

### Essential Trust Pages Every News Site Needs

**1. About Page**
- Organization history, mission, and ownership structure
- Funding sources (including any state sponsorship, political affiliations, or corporate ownership)
- Leadership team with names, titles, and photos
- Non-generic contact information (physical address, phone, editorial email)

**2. Editorial Standards and Ethics Policy**
- Fact-checking process and verification standards
- Sourcing requirements (minimum number of sources, anonymous source policy)
- Conflict of interest disclosure requirements
- Clear separation between news reporting and opinion/editorial content
- Policy on AI-assisted content generation and disclosure

**3. Corrections and Retractions Policy**
- A published, easily accessible corrections policy
- Clear process for readers to report errors
- Visible correction notices on updated articles (with timestamps)
- An archive or log of issued corrections
- Retraction procedures for stories that are materially wrong

**4. Contact and Tip Line Information**
- Direct email addresses for editors and reporters (not just a generic contact form)
- Secure tip submission options (encrypted email, SecureDrop)
- Social media accounts for the newsroom

### Source Attribution and Citation Practices

Proper source attribution is both a journalistic standard and a trust signal for search engines.

- **Link to primary sources.** When referencing studies, reports, or government documents, link directly to the original source.
- **Credit other publications.** When building on another outlet's reporting, cite them by name and link to their original story. Use phrases like "as first reported by [Publication]."
- **Attribute all claims.** Every factual claim should be tied to a named source, a document, or a data set. Unattributed assertions undermine trust.
- **Distinguish between types of sources.** Label whether information comes from official statements, anonymous sources, public records, or the publication's own investigation.

---

## Technical Implementation: Schema Markup

Structured data helps Google understand who wrote what, for which publisher, and with what credentials. This is one of the most direct ways to communicate E-E-A-T signals to search engines.

### Article Schema (NewsArticle)

Every news article should include `NewsArticle` schema with these properties:

- `headline` -- the article title
- `datePublished` and `dateModified` -- publication and last-update timestamps
- `author` -- linked to a `Person` or `Organization` entity
- `publisher` -- your publication's `Organization` entity with logo
- `description` -- article summary
- `image` -- primary article image

### Author (Person) Schema

Each author's bio page should include `Person` schema:

- `name` -- full name
- `jobTitle` -- current role (e.g., "Senior Climate Reporter")
- `url` -- canonical URL of the author bio page
- `sameAs` -- array of external profile URLs (LinkedIn, Twitter/X, Wikipedia, ORCID)
- `worksFor` -- linked to the publication's `Organization` entity
- `image` -- professional headshot
- `description` -- brief bio summarizing expertise and beat

### Linking It Together

- Every article's `author` property should reference the author's bio page URL.
- The author bio page should list articles by that author with links back.
- Use consistent name formatting across schema, bylines, and author pages so Google can reliably associate the entity.

---

## Building Topical Authority for News Sites

Topical authority is earned when Google recognizes a publisher as a comprehensive, reliable source on a specific subject area.

### Strategy

1. **Identify core beats.** Choose 3-5 topics where your newsroom has genuine depth and reporting capacity.
2. **Audit existing coverage.** Map your published articles to topic clusters. Identify gaps where you have thin coverage.
3. **Create topic hub pages.** Build landing pages for each major beat that link to all related coverage, organized chronologically or by subtopic.
4. **Publish consistently.** Sporadic bursts of coverage do not build authority. A steady cadence of well-sourced articles does.
5. **Internal link strategically.** Every new article on a beat should link to 2-3 related prior stories and to the topic hub page.
6. **Update evergreen explainers.** Maintain reference articles (e.g., "What Is the Federal Reserve?") that stay current and serve as anchor content for the topic cluster.

---

## Common E-E-A-T Failures in News Publishing

- **Anonymous or unattributed content.** Articles without bylines or with generic "Staff Reporter" attribution weaken all E-E-A-T signals.
- **No About or Editorial Standards page.** Google's Quality Rater Guidelines specifically cite the absence of editorial policies as a red flag.
- **Mixing news and opinion without labels.** Failing to clearly distinguish reporting from commentary erodes trust.
- **No correction history.** A site that never issues corrections appears either careless or dishonest.
- **Thin author pages.** A bio page with just a name and no credentials, photo, or article history provides no expertise signal.
- **Rewriting without attribution.** Aggregating other outlets' reporting without credit signals low authoritativeness and poor editorial standards.
- **Missing or outdated schema markup.** Without structured data, Google has to infer authorship and publisher relationships rather than reading them directly.

---

## E-E-A-T Checklist for News Publishers

### Experience
- [ ] Articles include placelines or location indicators where relevant
- [ ] Original photos, video, or documents accompany field reporting
- [ ] Investigative pieces include methodology or "How We Reported This" sections
- [ ] Content reflects first-hand access (interviews, on-scene observation, document review)

### Expertise
- [ ] Every bylined author has a dedicated bio page
- [ ] Author bios include beat, experience, education, and awards
- [ ] Bylines link directly to author bio pages
- [ ] Author pages display a list of recent articles by that author

### Authoritativeness
- [ ] Core beats have topic hub/pillar pages
- [ ] Articles within a beat are internally linked to related coverage
- [ ] Publication earns inbound links from other credible outlets
- [ ] Authors maintain external professional profiles (LinkedIn, industry associations)

### Trustworthiness
- [ ] About page includes ownership, funding, mission, and leadership
- [ ] Editorial Standards page is published and accessible from site navigation
- [ ] Corrections and Retractions policy is published and linked from articles
- [ ] Corrections are applied transparently with timestamps on updated articles
- [ ] Contact information includes specific editorial contacts, not just a generic form
- [ ] News and opinion content are clearly labeled and visually distinguished
- [ ] AI-generated or AI-assisted content is disclosed

### Technical (Schema and Markup)
- [ ] All articles use `NewsArticle` structured data
- [ ] Article schema includes `author`, `datePublished`, `dateModified`, and `publisher`
- [ ] Author bio pages use `Person` schema with `sameAs` links to external profiles
- [ ] Publisher `Organization` schema includes name, logo, and URL
- [ ] Schema is validated using Google Rich Results Test

### Source Attribution
- [ ] All factual claims are attributed to named or described sources
- [ ] Links to primary source documents are included where available
- [ ] Other publications' reporting is credited by name with a link
- [ ] Types of sources (official, anonymous, documentary) are distinguished


---

# Content & Editorial Guidelines for News SEO

## A Practical Reference for News Publishers

---

## Table of Contents

1. [Google News Content Policies](#1-google-news-content-policies)
2. [Original Reporting and SEO Value](#2-original-reporting-and-seo-value)
3. [AI-Generated Content Policy](#3-ai-generated-content-policy)
4. [Syndicated Content Handling](#4-syndicated-content-handling)
5. [Paywalled Content Markup](#5-paywalled-content-markup)
6. [Headline Optimization](#6-headline-optimization)
7. [Article Length and Depth](#7-article-length-and-depth)
8. [Evergreen vs Breaking News Strategies](#8-evergreen-vs-breaking-news-strategies)
9. [Content Freshness Signals](#9-content-freshness-signals)
10. [Image and Multimedia Requirements](#10-image-and-multimedia-requirements)
11. [Video Content for News SEO](#11-video-content-for-news-seo)
12. [Byline and Dateline Requirements](#12-byline-and-dateline-requirements)
13. [Updating Articles vs Publishing New Ones](#13-updating-articles-vs-publishing-new-ones)

---

## 1. Google News Content Policies

Google enforces specific policies that determine whether content appears on Google News, Top Stories, and Discover.

**Core eligibility requirements:**

- Content must follow Google Search's general content policies and spam policies.
- Advertising and paid promotional material must not exceed editorial content on the page.
- Sponsored content must be clearly disclosed; disguising paid content as independent editorial is prohibited.
- Headlines and snippets must not mislead users about the article's actual content.
- Publishers must provide transparency about authorship, editorial staff, and contact information.

**Enforcement:** Google may remove individual articles or delist entire sites from news surfaces for repeated or severe violations. Fix violations and wait for recrawling -- there is no formal appeals process.

**Publisher Center (2025):** Google transitioned to automatically generated publication pages and no longer uses RSS feeds or web locations submitted through Publisher Center.

---

## 2. Original Reporting and SEO Value

Google explicitly rewards original reporting through multiple ranking systems.

- The **Topic Authority** system evaluates a publication's coverage history, the influence of its original reporting, and its reputation on specific topics or locations.
- Google may apply a **"Highly Cited" label** to articles frequently referenced by other outlets.
- Being first to break a story earns ranking advantages in Top Stories.
- **Prominence** -- a stated Google News ranking factor -- weighs depth of coverage, citation frequency, and original reporting.

**Practical implications:** Invest in unique sourcing, data, or local context rather than rewriting wire copy. Build topical authority by covering a beat consistently -- this compounds SEO value over time.

---

## 3. AI-Generated Content Policy

Google does not penalize AI-generated content by default, but it must meet the same quality standards as human-written content.

- Content quality matters, not production method. AI-assisted content can rank if it demonstrates E-E-A-T.
- Mass-produced AI content created to manipulate rankings is classified as spam.
- Human editorial review before publication is essential for news content.
- Bylines should reflect actual editorial responsibility. If a human editor substantially shaped the content, a human byline is appropriate.
- Avoid publishing AI articles at scale without meaningful human input -- this triggers spam detection.
- Google does not mandate AI disclosure, but your editorial policy may require it.

**AI Overviews:** Publishers can opt out of AI Overviews and AI Mode via robots directives without any ranking penalty in standard search.

---

## 4. Syndicated Content Handling

Google no longer recommends `rel=canonical` for syndicated content. Syndicated articles often differ enough in layout and structure that Google ignores the canonical hint and ranks the syndicated version.

**Preferred approach -- noindex on syndicated copies:**

```html
<!-- Blocks from Google News only -->
<meta name="googlebot-news" content="noindex">

<!-- Blocks from all Google search -->
<meta name="robots" content="noindex">
```

**Practical considerations:**

- Negotiate noindex requirements in syndication contracts before signing -- most partners resist this after the fact.
- Always include a visible attribution link to the original article.
- Publish your version first and allow a 15-30 minute delay before partners go live.

---

## 5. Paywalled Content Markup

Google supports structured data that lets publishers gate content without violating cloaking policies.

**Required structured data:**

```json
{
  "@context": "https://schema.org",
  "@type": "NewsArticle",
  "isAccessibleForFree": false,
  "hasPart": {
    "@type": "WebPageElement",
    "isAccessibleForFree": false,
    "cssSelector": ".paywall-content"
  }
}
```

**Implementation details:**

- Set `isAccessibleForFree` to `false` at the article level.
- Use `hasPart` with `cssSelector` to identify paywalled sections. Only use `.class` selectors.
- For multiple sections, pass an array: `[".paywall-section-1", ".paywall-section-2"]`.
- Full article text must be in the HTML source for Googlebot, with the paywall enforced via JS/CSS for users.
- Validate with Google's Rich Results Test.

---

## 6. Headline Optimization

Headlines are the most influential on-page factor for Google News ranking. The keywords in the headline are the primary keywords Google associates with the article.

**Length:** Optimal range is 70-110 characters. Stay under 130 characters to avoid truncation.

**Keyword placement:** Place the primary keyword within the first 60 characters. It must read naturally.

**What works:** Specific names, numbers, concrete details, clear statements of the news event, authority figures and institutional names.

**What to avoid:** Clickbait, question-format headlines (underperform in Top Stories), withholding key information, ALL CAPS, excessive punctuation.

**Tip:** Use a separate `<title>` tag for search engines if your CMS supports it, allowing you to include keywords that may not fit your editorial headline style.

---

## 7. Article Length and Depth

There is no fixed word count that guarantees ranking. Google evaluates topical comprehensiveness, not length.

**Benchmarks by type:**

- **Breaking news:** 300-600 words. Speed matters more than depth.
- **Standard coverage:** 800-1,200 words. Covers who, what, when, where, why, and context.
- **In-depth features:** 1,500-3,000 words. For competitive, evergreen, or investigative topics.

**Depth vs length:** An 800-word article fully covering a narrow topic outranks a 2,000-word article that meanders. Depth means addressing subtopics and providing context, not padding with filler.

**Structural signals:** Use H2/H3 subheadings, data and source quotes, embedded media, and internal links to related coverage.

---

## 8. Evergreen vs Breaking News Strategies

**Breaking news:** Speed is dominant. Publish fast and update as details emerge. Target Top Stories and the News tab. Use live blog format for developing stories. Ranking window is hours to days.

**Evergreen content:** Target standard web search for long-term rankings. Invest in comprehensive coverage, internal linking, and structured data. Update periodically to maintain freshness signals.

**Combining both:** Publishers with strong evergreen rankings on a topic see their breaking news on that topic rank higher in Top Stories. Topical authority from sustained coverage feeds into news visibility.

---

## 9. Content Freshness Signals

Freshness weight varies by query type:

- **Breaking queries:** Freshness is critical; articles from hours ago outrank better content from yesterday.
- **Recent queries:** Content from the past few days or weeks is favored.
- **Recurring queries:** The latest data point wins (scores, prices, standings).
- **Evergreen queries:** Comprehensiveness and authority matter more than recency.

**Signals Google uses:** Published date in visible dateline, structured data, and sitemap `<lastmod>`; ratio of changed content on the page; new incoming links; mention volume across the web.

**Warning:** Updating dates without making substantive content changes does not work and can result in ranking demotions.

---

## 10. Image and Multimedia Requirements

Images directly impact visibility in Google News, Top Stories, and Discover.

**Sizing:** Minimum for Google News crawling is 60x90 pixels. For Top Stories and Discover, use at least 1,200px wide. Ideal Discover ratios: 1,200x900 (4:3) or 1,200x675 (16:9).

**Technical:** Supported formats include JPEG, PNG, WebP, AVIF, GIF, BMP, SVG. Host images on the same domain or a known CDN subdomain. Use descriptive `alt` text (80-125 characters). Prefer original photography over stock images.

**Structured data:** Include the `image` property in `NewsArticle` schema with the full URL to the lead image.

---

## 11. Video Content for News SEO

Video earns placement in Google's video carousel, video tab, and Discover when marked up correctly.

**Required VideoObject properties:**

```json
{
  "@type": "VideoObject",
  "name": "Video title",
  "description": "Video description",
  "thumbnailUrl": "https://example.com/thumb.jpg",
  "uploadDate": "2026-03-06T08:00:00+00:00",
  "contentUrl": "https://example.com/video.mp4"
}
```

**Recommended additions:** `duration` (ISO 8601), `BroadcastEvent` for livestreams, `Clip` for key segments, `SeekToAction` for key moments.

**Rules:** Video must be the primary page content. It must play without login or app download. Each video needs its own page with unique markup.

---

## 12. Byline and Dateline Requirements

Bylines and dates are trust signals used in E-E-A-T evaluation.

**Bylines:** Use real, verifiable names -- not "Staff Reporter" or "Admin." Link to an author page with bio (2-3 sentences), headshot, and other articles. Include `Person` schema in the article's `author` property.

**Datelines:** Display a clearly labeled date between headline and body. Use explicit labels ("Published:" or "Updated:"). Match visible dates to `datePublished` and `dateModified` in structured data.

**Avoid:** Dates hidden in metadata but not on the page, ambiguous formats, and conflicting dates.

---

## 13. Updating Articles vs Publishing New Ones

**Update the existing article when:**

- Same-day developments on an ongoing story.
- Correcting errors or adding minor clarifications.
- Refreshing data in evergreen content.
- The original ranks well and has backlinks worth preserving.

**Publish a new article when:**

- A story over one day old has a major new development.
- The new information fundamentally changes the narrative.
- You are targeting a different keyword cluster or angle.

**Update best practices:** Show both "Originally published" and "Last updated" dates. Update `dateModified` in structured data. Make substantive changes -- new paragraphs, data, or sources. Add an "Update" note at the top explaining what changed.

**New article best practices:** Link back to original coverage. Use internal linking across all related articles. Consider a timeline or full-coverage landing page.

---

## Editorial Checklist

Before publishing any news article:

- [ ] Headline contains primary keyword in first 60 characters, under 110 total
- [ ] Byline uses a real author name linked to an author page
- [ ] Dateline is visible, labeled, and matches structured data
- [ ] Lead image is at least 1,200px wide with descriptive alt text
- [ ] NewsArticle structured data includes all required properties
- [ ] Paywalled sections (if any) use `isAccessibleForFree` and `cssSelector`
- [ ] Syndicated versions use `noindex`, not canonical tags
- [ ] Content provides original reporting or unique value
- [ ] Depth matches topic -- concise for breaking news, comprehensive for analysis
- [ ] Video (if any) includes VideoObject structured data
- [ ] Internal links connect to related coverage