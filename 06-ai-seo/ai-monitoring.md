# AI SEO Monitoring & Analytics

> KPIs, traffic analytics, audit processes, and tracking AI visibility.


---

# KPIs and Metrics

## Primary KPIs

These five metrics form the core of GEO performance measurement. Track all five monthly at minimum.

---

### 1. Share of Voice (SoV)

**Definition:** The percentage of test queries where your brand is mentioned in AI responses.

**Formula:**

```
SoV = (Queries where brand is mentioned / Total queries tested) x 100
```

**Example:** If you test 30 queries and your brand appears in 12 responses, your SoV is 40%.

| Metric Detail | Value |
|--------------|-------|
| Target | 30%+ for your core category |
| Measurement frequency | Monthly |
| Granularity | Track overall AND per-platform |

**Per-platform tracking matters.** A 30% overall SoV might mask that you are at 50% on Perplexity but 10% on Google AI Overviews. Platform-specific SoV reveals where to focus optimization efforts.

**Track by query category too:**

| Query Category | SoV Target | Why |
|---------------|-----------|-----|
| Branded | 80%+ | AI should know your brand |
| Non-branded | 20%+ | Competitive; lower targets are realistic |
| Industry | 15%+ | Broad queries; harder to appear |

---

### 2. Citation Rate

**Definition:** The percentage of test queries where your brand is cited with a clickable link.

**Formula:**

```
Citation Rate = (Queries with link citation / Total queries tested) x 100
```

**Example:** If you test 30 queries and receive link citations in 5 responses, your Citation Rate is ~17%.

| Metric Detail | Value |
|--------------|-------|
| Target | 15%+ for link citations |
| Measurement frequency | Monthly |
| Granularity | Track by platform and query type |

**Why this is the most valuable metric:** Mentions without links build awareness, but link citations drive actual website traffic. A mention in ChatGPT without a link has zero direct traffic value. A Perplexity citation with a link sends real visitors.

**Citation Rate vs SoV ratio:** If your SoV is 40% but Citation Rate is only 5%, your content is known but not linked. This signals a need for more specific, reference-worthy content (statistics, original data, unique tools) that platforms are compelled to link to.

---

### 3. Citation Position

**Definition:** The average position of your brand when mentioned in AI responses.

**Scoring:**

- 1st mention in the response = Position 1
- 2nd mention = Position 2
- 3rd mention = Position 3
- Not mentioned = excluded from average

**Formula:**

```
Avg Position = Sum of positions across all mentions / Number of queries where mentioned
```

**Example:** Mentioned in 10 queries with positions 1, 1, 2, 3, 1, 2, 4, 1, 2, 3. Average position = 2.0.

| Metric Detail | Value |
|--------------|-------|
| Target | Top 3 average position |
| Measurement frequency | Monthly |
| Note | Lower number is better |

**Why position matters:** AI responses have a strong primacy effect. The first source mentioned gets the most user attention and clicks. Position 1 citations receive an estimated 3-5x more engagement than position 4+ citations.

---

### 4. AI Referral Traffic

**Definition:** Actual website visits originating from AI platforms.

**Measured via:** GA4 or your analytics platform, filtered by referral source.

**AI referral domains to track:**

```
chat.openai.com
perplexity.ai
gemini.google.com
copilot.microsoft.com
claude.ai
you.com
phind.com
labs.google.com
```

| Metric Detail | Value |
|--------------|-------|
| Target | Month-over-month growth |
| Measurement frequency | Weekly check, monthly report |
| Granularity | By source platform and landing page |

**Key sub-metrics:**

- **Total AI referral sessions** -- overall volume
- **AI referral share** -- AI traffic as a percentage of total traffic
- **Top landing pages from AI** -- which content drives AI traffic
- **Conversion rate from AI traffic** -- does AI traffic convert differently than search traffic
- **Month-over-month growth rate** -- trajectory matters more than absolute numbers

---

### 5. Citation Sentiment

**Definition:** How positively your brand is described when mentioned in AI responses.

**Scoring:**

| Rating | Definition | Example |
|--------|-----------|---------|
| Positive | Recommending, praising, highlighting strengths | "X is widely regarded as a leading solution for..." |
| Neutral | Factual mention without strong opinion | "X offers features including..." |
| Negative | Criticism, warnings, highlighting weaknesses | "X has been criticized for..." |

**Formula:**

```
Positive Sentiment Rate = (Positive mentions / Total mentions) x 100
```

| Metric Detail | Value |
|--------------|-------|
| Target | 80%+ positive sentiment |
| Measurement frequency | Monthly |
| Action trigger | Any negative sentiment requires immediate investigation |

**Why sentiment matters:** A mention with negative sentiment is worse than no mention at all. If AI platforms describe your product as "outdated" or "has reliability issues," that actively harms your brand with every query.

**If negative sentiment appears:**
1. Identify the source -- what content are AI platforms drawing from?
2. Check review sites, forums, and social media for negative narratives
3. Create or update content that addresses the specific criticism
4. Ensure your own site content emphasizes strengths that counter the negative framing

---

## Secondary KPIs

These metrics provide supporting context for the primary KPIs.

### Crawl Frequency

How often AI bots visit your site. Measured via server log analysis.

| Bot | Healthy Frequency | Concern Threshold |
|-----|------------------|-------------------|
| GPTBot | Weekly+ | No visits in 30 days |
| PerplexityBot | Daily to weekly | No visits in 14 days |
| Googlebot | Daily | Significant decrease from baseline |
| Bingbot | Daily | Significant decrease from baseline |
| ClaudeBot | Weekly+ | No visits in 30 days |

### Pages Crawled

Which pages AI bots access most frequently. High crawl volume on a page suggests AI platforms consider it valuable.

Track the top 20 pages by AI bot visits monthly. Compare to your most-cited pages -- they should correlate.

### Content Freshness Score

**Formula:**

```
Freshness Score = (Pages updated in last 90 days / Total indexed pages) x 100
```

| Target | Rationale |
|--------|-----------|
| 60%+ of key pages updated quarterly | AI platforms favor fresh content |
| 100% of core pages updated annually | Stale content loses citations over time |

### Schema Coverage

**Formula:**

```
Schema Coverage = (Pages with comprehensive schema markup / Total key pages) x 100
```

Target: 100% of important pages should have relevant schema (Organization, Article, FAQ, Product, HowTo, etc.).

### Competitor Gap Score

**Formula:**

```
Competitor Gap = Queries where competitor is cited but you are not
```

Track the top 3 competitors. A growing competitor gap means they are creating content that wins citations in your space.

---

## Benchmarks by Maturity

Use these benchmarks to calibrate expectations.

### Share of Voice Benchmarks

| Stage | Timeline | Expected SoV | Notes |
|-------|----------|-------------|-------|
| New to GEO | Month 1 | 5-10% | Baseline measurement; do not expect results yet |
| Early optimization | Months 2-3 | 10-20% | Technical fixes and schema yield quick wins |
| Active GEO | Months 3-6 | 15-25% | Content creation begins to show impact |
| Established | Months 6-12 | 25-40% | Consistent optimization across platforms |
| Authority | 12+ months | 40-60%+ | Dominant in core topic areas |

### Citation Rate Benchmarks

| Stage | Expected Citation Rate |
|-------|----------------------|
| New to GEO | 2-5% |
| After 3 months | 8-15% |
| After 6 months | 15-25% |
| Established authority | 25-40% |

### AI Referral Traffic Benchmarks

AI referral traffic varies enormously by industry and content type. Instead of absolute numbers, track growth rate:

| Growth Rate | Assessment |
|------------|-----------|
| 10-20% month-over-month | Healthy growth |
| 20-50% month-over-month | Strong GEO performance |
| 50%+ month-over-month | Exceptional (often from a single viral citation) |
| Flat or declining | Investigate immediately |

---

## Reporting Cadence

| Cadence | Time | Focus |
|---------|------|-------|
| **Weekly** | 15 min | Quick AI referral traffic check in GA4. Note significant changes. |
| **Monthly** | 2 hours | Full audit (see `manual-audit-process.md`). Calculate all primary KPIs. Compare to previous month. Identify top 3 action items. Share summary with stakeholders. |
| **Quarterly** | Half day | Deep competitor analysis. Review 3-month KPI trends. Strategy review. Update query library. Set goals for next quarter. |
| **Annual** | Full day | Comprehensive review with ROI analysis. Strategy reset based on platform changes and business goals. Set annual KPI targets. |

---

## Red Flags

Watch for these warning signs and respond quickly.

- **Sudden SoV drop (>15%):** Check robots.txt for accidental blocks, verify site uptime, review recent changes.
- **Competitor SoV surge:** Analyze what content they published or changed. Identify gaps to close.
- **Negative sentiment appearing:** Find the source (reviews, forums). Update content to address criticism. Create positive counter-content.
- **Crawl frequency dropping:** Check server logs for errors returned to bots. Verify robots.txt. Test site speed.
- **AI traffic declining despite stable SoV:** You are being mentioned but not linked. Focus on creating link-worthy content (original data, tools, unique resources).
- **Citation Rate dropping while SoV stable:** Content is known but not reference-worthy. Add statistics, quotes, and unique insights.
- **Single platform drop while others stable:** Platform-specific algorithm or policy change. Research that platform's updates.

**Response protocol:** Detect (weekly/monthly check) -> Diagnose within 48 hours -> Act within 1 week for critical issues -> Verify at next audit -> Document the incident and fix.

> **Process reference:** See `manual-audit-process.md` for the full audit procedure.
> **Template reference:** See `06-templates/audit-spreadsheet.md` for the tracking spreadsheet.


---

# AI Traffic Analytics & Citation Monitoring

## GA4 Custom Channel Setup

GA4 has **no built-in AI channel**. All AI referral traffic lands in the generic "Referral" bucket unless you create a custom channel.

### Steps to Create an AI Traffic Channel

1. **Admin** > **Data Display** > **Channel Groups**
2. Click **Create new channel group** (or edit Default)
3. Add channel named **"AI Traffic"**
4. Set source condition to regex match:

```
(chatgpt\.com|chat\.openai\.com|claude\.ai|gemini\.google\.com|perplexity\.ai|copilot\.microsoft\.com|deepseek\.com|meta\.ai|grok\.com)
```

5. **CRITICAL**: Drag the AI Traffic channel **ABOVE** "Referral" in the channel list. GA4 evaluates channels top-down and uses the first match.
6. Save and verify in Realtime reports.

### Alert Configuration

- Set custom alerts for AI traffic spikes (>50% week-over-week change)
- Monitor per-platform referral shifts monthly
- Track landing page performance segmented by AI channel

---

## ChatGPT UTM Tracking (June 2025+)

Starting June 2025, ChatGPT appends `utm_source=chatgpt.com` to outbound citation links. This enables direct attribution in GA4.

### Platform-Specific Referrer Behavior

| Platform | Referrer Behavior | Attribution Reliability |
|----------|-------------------|------------------------|
| ChatGPT | Appends `utm_source=chatgpt.com` | High (since June 2025) |
| Perplexity | Passes referrer data | Inconsistent |
| Google Gemini/AI Overviews | Often uses in-app browsers | Low — complicates attribution |
| Claude | Standard referrer from claude.ai | Moderate |
| Copilot | Referrer from copilot.microsoft.com | Moderate |

**Dark Traffic Reality**: Real AI influence is likely **2-3x** what analytics reports. Users copy answers, dictate information verbally, or visit sites directly after seeing AI recommendations — none of which shows as AI referral traffic.

---

## Bing AI Performance Dashboard (February 2026)

Bing Webmaster Tools launched a dedicated **AI Performance** report in February 2026.

### Available Metrics

| Metric | Description |
|--------|-------------|
| Total Citations | Number of times your pages were cited by Bing AI |
| Average Cited Pages | Mean number of unique URLs cited per period |
| Grounding Queries | Queries that triggered citations to your content |
| Page-Level Data | Citation counts broken down by individual URL |
| Visibility Trends | Citation frequency tracked over time |

### Setup

1. Navigate to **Bing Webmaster Tools**
2. Select your verified property
3. Go to **AI Performance** in the left navigation
4. Review citation data (updates daily)

**Limitation**: Tracks citation frequency only. Click-through rate (CTR) from AI citations is not yet available.

---

## Google Search Console

### AI Mode Data (June 2025)

Google began including AI Mode data in the **Performance** report in June 2025. However, this data is grouped with standard "Web" results — there is **no separate filter** for AI-sourced traffic.

### AI-Powered Configuration (February 2026)

GSC introduced natural language report setup: describe the report you want in plain English and GSC generates it.

### The Missing Feature

There is currently **no way to separate AI Overview traffic from organic search traffic**. This remains the number one requested feature from SEOs. Google has acknowledged the request but provided no timeline.

---

## Server-Side AI Bot Tracking

### Bot User Agent Strings

| Bot | User Agent Contains | Purpose |
|-----|---------------------|---------|
| OpenAI (ChatGPT) | `OAI-SearchBot` | Real-time search |
| OpenAI (Training) | `GPTBot` | Model training |
| Google (Gemini) | `Google-Extended` | Training/grounding |
| Anthropic (Claude) | `ClaudeBot` | Training |
| Perplexity | `PerplexityBot` | Real-time search |
| Microsoft (Copilot) | `bingbot` (shared) | Search + AI |
| Apple | `Applebot-Extended` | AI features |
| ByteDance | `Bytespider` | Training |
| Meta | `Meta-ExternalAgent` | Training |
| Common Crawl | `CCBot` | Open dataset |

### Log Analysis Commands

```bash
# Count AI bot visits in the last 24 hours
grep -E "GPTBot|OAI-SearchBot|ClaudeBot|PerplexityBot|Google-Extended" \
  /var/log/nginx/access.log | wc -l

# Break down by bot
grep -oE "GPTBot|OAI-SearchBot|ClaudeBot|PerplexityBot|Google-Extended" \
  /var/log/nginx/access.log | sort | uniq -c | sort -rn

# Find most-crawled pages by AI bots
grep -E "GPTBot|OAI-SearchBot|ClaudeBot|PerplexityBot" \
  /var/log/nginx/access.log | awk '{print $7}' | sort | uniq -c | sort -rn | head -20

# Check for crawl errors (4xx/5xx responses to AI bots)
grep -E "GPTBot|OAI-SearchBot|ClaudeBot|PerplexityBot" \
  /var/log/nginx/access.log | grep -E '" [45][0-9]{2} '
```

### What to Monitor

- **Crawl frequency**: How often each bot visits and whether it is increasing
- **Pages visited**: Which content AI bots prioritize
- **Crawl errors**: 403s or 5xxs that block AI indexing
- **Response times**: Slow pages may be deprioritized by AI crawlers

---

## Dedicated GEO Monitoring Tools

The GEO monitoring market has seen significant investment: **$31M+ in VC funding** with **20+ platforms** operating as of early 2026.

### Commercial Platforms

| Tool | Price | Key Feature |
|------|-------|-------------|
| Otterly.AI | From $29/mo | Keyword-based AI visibility tracking across 5 platforms |
| Profound | Enterprise | G2 Winter 2026 AEO Leader, Conversation Explorer feature |
| BrightEdge AI Hyper Cube | Enterprise | Launched March 2026, full AI search analytics suite |
| Sight AI | Varies | Cross-platform brand monitoring in AI responses |
| Peec AI | Varies | Citation analysis and competitor comparison |
| Ahrefs Brand Radar | Part of Ahrefs | Brand mention tracking across AI platforms |
| Averi.ai | Varies | AI citation tracking dashboard with alerts |
| Siftly.ai | Varies | Brand citation rate analysis and benchmarking |
| Citability.ai | Varies | Citation economy tools and scoring |
| LLMrefs | Free | Open reference tracking for LLM citations |

### Open-Source Tools

| Tool | Repository | Description |
|------|-----------|-------------|
| GetCito | `github.com/ai-search-guru/getcito` | First open-source AEO/GEO tool |
| Gego | `github.com/AI2HU/gego` | Open-source GEO tracker |
| LLM Brand Tracker | `github.com/sarahkb125/llm-brand-tracker` | Python-based brand tracking |
| Optim AEO Analyzer | `github.com/chikodilee/aeo-site` | Site-level AEO analysis |

---

## Key AI Traffic Statistics

These benchmarks help contextualize your own AI traffic data.

### Traffic Volume

| Metric | Value | Source Period |
|--------|-------|-------------|
| AI referral traffic YoY growth | **527%** | Jan-May 2025 |
| AI share of total web traffic (10 industries) | **1.08%** | 2025 |
| IT & tech industry AI traffic share | **2.8%** (highest) | 2025 |
| ChatGPT share of all AI referral traffic | **87.4%** | 2025 |

### Conversion Performance

| Metric | Value |
|--------|-------|
| AI visitor conversion vs. organic | **4.4x higher** |
| Copilot subscription conversion vs. direct | **17x higher** |
| Retail AI referral conversion lift (2025 holiday) | **31% higher** |

### Implications for Measurement

- If your analytics shows 1% AI traffic, true AI-influenced traffic is likely **2-3%**
- ChatGPT dominates referral volume, but Perplexity and Copilot users convert at higher rates
- AI traffic is low volume but high intent — treat it as a premium channel
- Track conversion rate by AI platform, not just aggregate AI traffic

---

## Recommended Monitoring Stack

**Minimum viable setup** (free):
1. GA4 custom AI channel (referral attribution)
2. Server log analysis (bot crawl monitoring)
3. Bing Webmaster Tools AI Performance (citation tracking)
4. Google Search Console (organic + AI blended data)

**Advanced setup** (paid):
- Add one dedicated GEO platform (Otterly.AI for SMBs, Profound/BrightEdge for enterprise)
- Supplement with open-source tools for specific gap analysis
- Set up automated weekly reports comparing AI vs. organic performance

**Review cadence**: Weekly for traffic trends, monthly for citation analysis, quarterly for platform mix shifts.


---

# Manual Audit Process

A structured, repeatable audit is the most reliable way to measure GEO performance. This document provides the complete step-by-step process.

**Total time:** ~2 hours per monthly audit.

---

## Preparation (15 minutes)

### 1. Gather Materials

- Open your query library (see `06-templates/audit-spreadsheet.md` for the template)
- Open your tracking spreadsheet from the previous month (for comparison)
- Prepare a screenshot tool for capturing notable citations

### 2. Set Up Clean Browser Sessions

Open fresh incognito/private windows for each platform:

| Platform | URL | Login Required? |
|----------|-----|----------------|
| ChatGPT | chat.openai.com | Yes (free account OK) |
| Perplexity | perplexity.ai | No (but logged in gives better results) |
| Google | google.com | No (use incognito) |
| Microsoft Copilot | copilot.microsoft.com | No |
| Claude | claude.ai | Yes |

**Important:** Log out of business accounts, clear cookies, and use incognito mode. Personalization skews results.

### 3. Set a Timer

Do not spend more than 2 hours total. Discipline matters -- an imperfect audit completed consistently beats a perfect audit done sporadically.

---

## Step 1: Run Branded Queries (30 minutes)

Test 10 or more branded queries across all platforms.

### Example Branded Queries

Adapt these to your brand:

1. "What is [Brand]?"
2. "[Brand] review"
3. "[Brand] reviews [current year]"
4. "Is [Brand] good?"
5. "Is [Brand] legit?"
6. "[Brand] vs [Competitor A]"
7. "[Brand] vs [Competitor B]"
8. "[Brand] pricing"
9. "[Brand] alternatives"
10. "Does [Brand] offer [key feature]?"

### What to Record for Each Query

For each query on each platform, record in your spreadsheet:

| Field | How to Record |
|-------|--------------|
| Mentioned | Yes / No |
| Cited with link | Yes / No (copy the URL if yes) |
| Position | 1st, 2nd, 3rd mention, or N/A |
| Sentiment | Positive / Neutral / Negative |
| Quote snippet | First 10-15 words of how you're described |
| Competitors mentioned | List competitor names that appear |

### Key Questions to Answer

After running all branded queries:

- Which platforms know about your brand? Which ones do not?
- Is the information about your brand accurate?
- Are competitors appearing in your branded queries?
- Is sentiment consistently positive, or are there negative descriptions?

**Action trigger:** If a platform does not know your brand at all, prioritize getting indexed by that platform's crawler (check robots.txt, submit sitemap).

---

## Step 2: Run Non-Branded Queries (45 minutes)

Test 15 or more non-branded queries. These are your highest-value queries because they represent potential customers who do not yet know your brand.

### Example Non-Branded Queries

Organize by intent:

**Informational (How/What):**
1. "What is the best [product/service category]?"
2. "How to [solve problem your product solves]"
3. "How does [technology/approach] work?"
4. "[Topic] guide for beginners"
5. "[Topic] best practices [current year]"

**Comparison/Evaluation:**
6. "Best [product category] for [use case]"
7. "Top [number] [product category] tools"
8. "[Category] comparison [current year]"
9. "Most affordable [product category]"
10. "[Category] for small businesses"

**Problem-Specific:**
11. "How to fix [common problem]"
12. "Why is [common issue] happening"
13. "[Problem] solutions for [audience]"
14. "Best way to [achieve outcome]"
15. "[Task] without [common limitation]"

### What to Record

Use the same tracking fields as branded queries, plus:

| Additional Field | How to Record |
|-----------------|--------------|
| Your position vs competitors | "We are 2nd, [Competitor] is 1st" |
| Total sources cited | How many brands/sites appear total |
| Content format cited | Blog post, tool page, comparison page, etc. |

### Key Questions to Answer

- For what percentage of non-branded queries do you appear?
- Which competitors consistently appear where you do not?
- What content formats are being cited (lists, guides, comparisons, data)?
- Are there entire topic areas where you have zero visibility?

**Action trigger:** Any non-branded query where 2 or more competitors appear but you do not is a high-priority content gap.

---

## Step 3: Run Industry Queries (15 minutes)

Test 5 or more broad industry and topic authority queries.

### Example Industry Queries

1. "[Industry] trends [current year]"
2. "[Industry] statistics"
3. "Top [industry] companies"
4. "[Industry] market size"
5. "Future of [industry/topic]"
6. "Who are the leaders in [category]?"
7. "[Industry] research reports"

### What to Record

| Field | How to Record |
|-------|--------------|
| Mentioned as authority | Yes / No |
| Context of mention | "Listed as top company" or "Cited for data" |
| Category associated with | What topic/category are you connected to |

### Key Questions to Answer

- Do AI platforms consider you an authority in your space?
- Are you associated with the right categories and topics?
- Which competitors are positioned as industry leaders?

---

## Step 4: Calculate Metrics (15 minutes)

Using your completed spreadsheet, calculate the following metrics.

### Share of Voice (SoV)

```
SoV = (Queries where mentioned / Total queries tested) x 100
```

Calculate overall and per-platform:

| Platform | Queries Tested | Mentioned In | SoV |
|----------|---------------|-------------|-----|
| ChatGPT | 30 | 9 | 30% |
| Perplexity | 30 | 12 | 40% |
| Google AI | 30 | 6 | 20% |
| Copilot | 30 | 8 | 27% |
| Claude | 30 | 7 | 23% |
| **Overall** | **150** | **42** | **28%** |

### Citation Rate (Link Citations)

```
Citation Rate = (Queries with link citation / Total queries tested) x 100
```

This is the most actionable metric because link citations drive actual traffic.

### Average Citation Position

```
Avg Position = Sum of all positions / Number of queries where mentioned
```

Lower is better. Position 1 means you are mentioned first.

### Competitor Comparison

For each competitor, calculate their SoV and Citation Rate using the same queries. Compare side by side:

| Brand | SoV | Citation Rate | Avg Position |
|-------|-----|--------------|-------------|
| Your Brand | 28% | 14% | 2.3 |
| Competitor A | 42% | 22% | 1.8 |
| Competitor B | 35% | 18% | 2.1 |
| Competitor C | 15% | 8% | 3.1 |

---

## Step 5: Identify Gaps (15 minutes)

Review your data and categorize gaps.

### Query Gaps

List every query where competitors appear but you do not. Prioritize by:

1. **High-volume queries** -- queries your audience likely asks often
2. **Competitive density** -- queries where multiple competitors appear (indicates high importance)
3. **Commercial intent** -- queries closer to purchase decisions

### Platform Gaps

Identify platforms where your SoV is significantly lower than average. Common causes:

- **ChatGPT low:** Content may not be crawled by GPTBot; check robots.txt
- **Perplexity low:** Weak backlink profile or low domain authority signals
- **Google AI low:** Traditional SEO issues; Google AI Overviews lean on organic ranking signals
- **Copilot low:** Bing indexation issues; verify Bing Webmaster Tools setup

### Content Format Gaps

Note what formats competitors use that you do not:

- Comparison pages ("X vs Y")
- Data/statistics pages with original research
- Definitive guides (3,000+ word comprehensive resources)
- Tool/calculator pages
- FAQ pages with structured data

### Topic Gaps

Identify topic areas where you have no content at all but competitors are cited.

---

## Step 6: Create Action Items (15 minutes)

Convert gaps into a prioritized action list using this framework:

| Priority | Criteria | Timeline |
|----------|---------|----------|
| P0 - Critical | Negative sentiment, inaccurate brand info | Fix within 1 week |
| P1 - High | High-value query gaps, technical blocks | Address within 2 weeks |
| P2 - Medium | Content format gaps, secondary queries | Address within 1 month |
| P3 - Low | Nice-to-have improvements, minor gaps | Next quarter |

For each action item, record: **What** (content to create/update), **Why** (which gap it addresses), **Target queries** (which test queries it should improve), **Success criteria** (expected metric improvement), **Owner**, and **Deadline**.

---

## Tips for Consistent Auditing

- **Same queries every month.** Keep the core query library stable for trend tracking. Add new queries as you create new content, but never remove old ones.
- **Same person runs audits.** Assign one person as the audit owner for consistency.
- **Same process every time.** Follow this document step by step without skipping.
- **Document everything.** Take screenshots of notable citations. Save full AI response text for important queries. Note platform UI changes.
- **Schedule it.** Set a recurring calendar block. Send results to stakeholders within 48 hours.
- **Evolve the query library.** Add queries when you publish new content, when customers ask new questions, and when competitors win queries you miss. Review the library quarterly.
- **Track month-over-month trends.** Compare every audit to the previous month. Which queries improved and why? Which declined and what changed? Double down on what is working.

> **Template reference:** See `06-templates/audit-spreadsheet.md` for the complete tracking spreadsheet.
> **Metrics reference:** See `kpis-and-metrics.md` for detailed KPI definitions and benchmarks.


---

# Tracking and Audit Framework

## Why Monitoring Matters

GEO is not a set-and-forget optimization. AI citation landscapes are volatile and require ongoing attention.

**Key realities:**

- **40-60% of AI-cited sources change month to month.** The models reweight sources based on freshness, authority signals, and competitive content updates. A page cited today may be replaced next month.
- **What works today may not work next month.** AI platforms update their retrieval systems, ranking logic, and source preferences regularly. Google AI Overviews, Perplexity, and ChatGPT all evolve independently.
- **Regular monitoring catches drops early.** A 2-week delay in detecting a citation drop means 2 weeks of lost visibility. Monthly audits are the minimum viable cadence.
- **The competitive landscape shifts constantly.** Competitors are also optimizing for AI visibility. New entrants can displace established citations quickly if their content is fresher or more structured.

**Bottom line:** Treat GEO monitoring like SEO rank tracking -- it requires consistent, structured measurement to maintain and grow visibility.

---

## Manual Audit Process Overview

A structured manual audit is the foundation of GEO monitoring, even when using paid tools.

### What to Test

Run test queries across all 5 major AI platforms monthly:

| Platform | URL | Notes |
|----------|-----|-------|
| ChatGPT (with browsing) | chat.openai.com | Enable web browsing mode |
| Perplexity | perplexity.ai | Most transparent citations |
| Google AI Overviews | google.com | Appears above organic results |
| Microsoft Copilot | copilot.microsoft.com | Bing-powered results |
| Claude | claude.ai | When web search is enabled |

### What to Track for Each Query

For every test query, record:

1. **Mentioned?** -- Is your brand/site referenced at all?
2. **Cited with link?** -- Is a clickable URL provided?
3. **Position** -- Where in the response (1st mention, 2nd, 3rd, etc.)?
4. **Competitors** -- Which competitors appear in the same response?
5. **Sentiment** -- How is your brand described (positive, neutral, negative)?

### Build a Query Library

Maintain a library of 30+ test queries across three categories:

| Category | Count | Examples |
|----------|-------|---------|
| Branded queries | 10+ | "[Brand] review", "is [Brand] good", "[Brand] vs [Competitor]" |
| Non-branded queries | 15+ | "best [product category]", "how to [solve problem]", "[topic] guide" |
| Industry queries | 5+ | "[industry] trends 2025", "top [industry] companies", "[topic] statistics" |

### Session Hygiene

- Use incognito/private browsing for every test session
- Log out of all accounts before testing
- Clear cookies between platforms
- Use a consistent device and location (or note variations)

> **Template reference:** See `06-templates/audit-spreadsheet.md` for the full tracking spreadsheet structure.

---

## Monitoring Tools by Budget

### FREE Tier

| Tool | What It Tracks | Setup Effort |
|------|---------------|--------------|
| Manual testing | Direct AI platform citations | 2 hours/month |
| Google Search Console | AI Overview appearances, click data | 15 min setup |
| Bing Webmaster Tools | Copilot-related impressions | 15 min setup |
| Server log analysis | AI bot crawl behavior | 30-60 min setup |

**Recommendation:** Every site should use all four free methods regardless of budget.

### Budget Tier ($50-200/month)

| Tool | Capability | Price Range |
|------|-----------|-------------|
| Semrush | AI visibility tracking, position monitoring | $130-250/mo |
| Ahrefs | Backlink analysis, content gap detection | $99-199/mo |
| BrightEdge (basic) | AI search visibility reports | Custom pricing |

### Professional Tier ($200-500/month)

| Tool | Capability | Price Range |
|------|-----------|-------------|
| Otterly.ai | Dedicated AI search monitoring | $200-400/mo |
| HubSpot AI tracking | AI search analytics integration | Included in Marketing Hub |
| Specialized GEO tools | Citation tracking, sentiment analysis | $200-500/mo |

### Enterprise Tier ($500+/month)

| Tool | Capability | Price Range |
|------|-----------|-------------|
| BrightEdge (full) | Comprehensive AI + traditional search | $500+/mo |
| seoClarity | Enterprise AI visibility suite | $500+/mo |
| Conductor | AI search intelligence platform | Custom pricing |

---

## Setting Up Analytics for AI Traffic

### GA4 Configuration

**Step 1: Identify AI referral sources.** Create a custom segment to isolate traffic from AI platforms.

Track these referral domains:

```
chat.openai.com
perplexity.ai
gemini.google.com
copilot.microsoft.com
claude.ai
you.com
phind.com
```

**Step 2: Create a custom channel group.** In GA4, go to Admin > Data Display > Channel Groups. Create a new group called "AI Search" and add rules for each AI referral domain.

**Step 3: Build a dedicated report.** Create a custom Explore report that shows:

- AI referral traffic by source (which AI platform sends most traffic)
- Landing pages from AI traffic (which content gets cited)
- User behavior from AI traffic (bounce rate, pages/session, conversions)
- Month-over-month AI traffic trends

**Step 4: Configure alerts.** Set up custom alerts for:

- AI referral traffic drops more than 25% week-over-week
- AI referral traffic increases more than 50% (identify what's working)
- New AI referral sources appearing

---

## Server Log Analysis

Server logs reveal how AI bots interact with your site before citations happen.

### AI Bot User Agent Strings

| Bot | User Agent Contains | Owner |
|-----|-------------------|-------|
| GPTBot | `GPTBot` | OpenAI (ChatGPT) |
| ChatGPT-User | `ChatGPT-User` | OpenAI (live browsing) |
| Google-Extended | `Google-Extended` | Google (AI training) |
| Googlebot | `Googlebot` | Google (includes AI Overviews) |
| Bingbot | `bingbot` | Microsoft (Copilot) |
| PerplexityBot | `PerplexityBot` | Perplexity |
| ClaudeBot | `ClaudeBot` | Anthropic |
| Bytespider | `Bytespider` | ByteDance |
| Applebot | `Applebot` | Apple (Siri, Apple Intelligence) |
| cohere-ai | `cohere-ai` | Cohere |

### What to Monitor in Logs

1. **Crawl frequency** -- How often does each bot visit? Declining visits may signal a block or disinterest.
2. **Pages visited** -- Which pages do AI bots access most? These are your strongest citation candidates.
3. **Crawl errors** -- Any 403, 404, or 500 responses to AI bots indicate problems.
4. **Response times** -- Slow responses may cause bots to deprioritize your site.
5. **robots.txt compliance** -- Verify bots are respecting (and not being blocked by) your robots.txt rules.

### Log Analysis Command Examples

```bash
# Count GPTBot visits in the last 30 days
grep "GPTBot" /var/log/nginx/access.log | wc -l

# See which pages GPTBot visits most
grep "GPTBot" /var/log/nginx/access.log | awk '{print $7}' | sort | uniq -c | sort -rn | head -20

# Check for crawl errors returned to AI bots
grep -E "(GPTBot|PerplexityBot|ClaudeBot)" /var/log/nginx/access.log | grep -E " (403|404|500) "

# Track crawl frequency by day
grep "GPTBot" /var/log/nginx/access.log | awk '{print $4}' | cut -d: -f1 | sort | uniq -c
```

### Red Flags in Log Analysis

- AI bot visits dropping to zero -- check robots.txt for accidental blocks
- High error rates for bot requests -- fix broken pages or server issues
- Bots only hitting homepage -- improve internal linking and sitemap coverage
- Sudden spike in crawling -- usually positive; verify with citation checks

> **Next step:** See `manual-audit-process.md` for the detailed step-by-step audit procedure.
> **Template reference:** See `06-templates/audit-spreadsheet.md` for the tracking spreadsheet.

---

## Brand Mention Authority Framework

AI models weight unlinked brand mentions across platforms significantly higher than traditional backlinks. Brand mentions correlate approximately **3x more strongly with AI visibility than backlinks** — making off-site brand presence a distinct ranking signal from link building.

### Platform Weights for AI Visibility Score

| Platform | Weight | Correlation | Why It Matters |
|----------|--------|-------------|----------------|
| YouTube | 25% | ~0.737 (highest) | Indexed by Gemini, Perplexity, ChatGPT. Transcripts carry extra weight — AI models process conversational language naturally |
| Reddit | 25% | High | Licensed by Google ($60M/year, 2024). ~10-15% of Google searches append "Reddit." Authentic recommendations drive AI trust signals |
| Wikipedia | 20% | High | Foundation for entity recognition. Wikidata completeness matters for machine-readable facts used in knowledge graphs |
| LinkedIn | 15% | Moderate | Professional authority signals. Company page optimization, thought leadership posts, third-party professional mentions |
| Other (Quora, Stack Overflow, GitHub, HN, podcasts, news) | 15% | Varies | Supplementary signals. Stack Overflow and GitHub are critical for developer-facing brands |

### Brand Authority Score Formula

```
Brand Score = (YouTube × 0.25) + (Reddit × 0.25) + (Wikipedia × 0.20) + (LinkedIn × 0.15) + (Other × 0.15)
```

### Score Interpretation

| Score | Rating | Meaning |
|-------|--------|---------|
| 85-100 | Dominant | Strong presence across all major platforms |
| 70-84 | Strong | Well-established with minor gaps |
| 50-69 | Moderate | Present on key platforms but inconsistent |
| 30-49 | Weak | Limited to 1-2 platforms |
| 0-29 | Minimal | Virtually invisible to AI systems |

### Platform-Specific Assessment Criteria

**YouTube:** Official channel exists, third-party video mentions, subscriber count, content recency, search presence for "[brand] review"
**Reddit:** Subreddit or community discussions exist, sentiment analysis (positive/negative/neutral), frequency of organic recommendations
**Wikipedia:** Article exists (verify via API, not web search — web search produces false negatives), Wikidata entity completeness, citation quality
**LinkedIn:** Company page completeness, employee thought leadership activity, third-party professional mentions
**Other:** G2/Capterra reviews, Quora answers mentioning brand, GitHub stars/forks, podcast appearances, news coverage

### Key Insight

This is NOT about creating promotional content on these platforms. AI models detect and discount promotional mentions. Focus on earning authentic mentions through product quality, thought leadership, and community participation. The goal is to appear in organic, third-party discussions.
