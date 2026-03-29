# GEO Audit & Implementation Prompt

> **How to use**: Copy everything below the line into Claude Code on any project where the `AI-SEO/` folder has been added. Replace `[YOUR_DOMAIN]` with your actual domain.

---

## THE PROMPT (copy from here)

```
I have a GEO (Generative Engine Optimization) reference guide at `AI-SEO/` in this project. This guide contains research-backed strategies for getting my site cited by AI chatbots (ChatGPT, Gemini, Perplexity, Copilot, Claude).

My domain is: [YOUR_DOMAIN]

Run a full GEO audit of this project in 3 phases. Do NOT skip any phase. Wait for my approval between phases.

---

## PHASE 1: DISCOVERY & GAP ANALYSIS

First, read `AI-SEO/CLAUDE-CODE-INSTRUCTIONS.md` to understand the guide structure.

Then run a comprehensive gap analysis by checking EVERY item below against my actual project. Use parallel agents where possible to speed this up.

### 1A: Technical Gaps (check all of these)

**robots.txt**
- Read `AI-SEO/geo-citation-guide/02-technical/robots-txt-setup.md`
- Find my project's robots.txt (check public/, static/, root, or build output)
- Compare against the template in `AI-SEO/geo-citation-guide/06-templates/robots-txt-template.txt`
- List EVERY AI bot that is missing or blocked: GPTBot, ChatGPT-User, OAI-SearchBot, Google-Extended, GoogleOther, PerplexityBot, ClaudeBot, anthropic-ai, Applebot-Extended, Bytespider, cohere-ai, Diffbot, FacebookBot, ImagesiftBot, Omgilibot, YouBot
- Check: Is there a Crawl-delay set? Are any AI bots in Disallow rules?

**Schema Markup**
- Read `AI-SEO/geo-citation-guide/02-technical/schema-markup-guide.md`
- Search my entire project for `application/ld+json` blocks
- Check: Do I have Organization schema? Article schema? FAQPage schema? BreadcrumbList? Person (author)?
- For each schema found: Are ALL recommended properties filled (not just required ones)?
- Compare against templates in `AI-SEO/geo-citation-guide/06-templates/schema-templates.json`
- Flag any pages with thin or missing schema

**llms.txt**
- Read `AI-SEO/geo-citation-guide/02-technical/llms-txt-setup.md`
- Check: Does llms.txt exist at the site root / public folder?
- If it exists: Does it follow the Markdown format? Does it list 10-30 key pages with descriptions?
- If missing: Flag as HIGH priority gap

**Sitemap & Crawling**
- Read `AI-SEO/geo-citation-guide/02-technical/sitemap-and-crawling.md`
- Find sitemap.xml in my project
- Check: Does it exist? Is it auto-generated or manual? Does it include all important pages?
- Check: Is IndexNow implemented for Bing/Copilot?
- Check: Are there any noindex/nofollow tags blocking important pages?

**Site Architecture**
- Read `AI-SEO/geo-citation-guide/02-technical/site-architecture.md`
- Check: Is the site SSR or CSR? (SSR strongly preferred for AI crawling)
- Check: Is HTTPS enforced?
- Check: Are semantic HTML tags used (article, section, nav, header, main, footer)?
- Check: Are heading hierarchies correct (single H1, logical H2-H4)?
- Check: Page load performance — any obvious blockers?

**AI Crawler Strategy**
- Read `AI-SEO/geo-citation-guide/02-technical/ai-crawler-strategy.md`
- Assess: Which AI bots are currently allowed vs blocked?
- Recommend: Split strategy (allow retrieval bots, decide on training bots)

### 1B: Content Gaps (check all of these)

**Answer-First Structure**
- Read `AI-SEO/geo-citation-guide/03-content-strategy/answer-first-writing.md`
- Sample my top 5-10 content pages
- Check: Do they lead with answers in the first 40-60 words of each section?
- Check: Are there HTML tables for comparisons/data? (2.5x citation boost)
- Check: Are there FAQ sections with FAQPage schema?
- Check: Do headings use question-format or contain target query terms?

**Content Formats**
- Read `AI-SEO/geo-citation-guide/03-content-strategy/content-formats-ranked.md`
- Inventory: What content types exist? (listicles, how-to, comparison, FAQ, glossary)
- Flag: Missing high-citation formats (listicles = 50% of top citations)
- Check: Content length — are pillar pages 2,000+ words? (3x more citations)

**Original Research & Statistics**
- Read `AI-SEO/geo-citation-guide/03-content-strategy/original-research.md`
- Check: Does any content contain proprietary data, surveys, benchmarks, or original statistics?
- Flag if missing: +22-41% visibility boost from statistics

**Entity & Authority**
- Read `AI-SEO/geo-citation-guide/03-content-strategy/entity-and-authority.md`
- Check: Are author bios visible with credentials?
- Check: Are dates (published/updated) visible?
- Check: Does the site have Organization schema with sameAs links to social profiles?

**Multimodal Content**
- Read `AI-SEO/geo-citation-guide/03-content-strategy/multimodal-optimization.md`
- Check: Do images have descriptive alt text (not just "image1.png")?
- Check: Are there videos with transcripts? Podcasts with transcripts?

**RAG Optimization**
- Read `AI-SEO/geo-citation-guide/03-content-strategy/rag-content-optimization.md`
- Check: Are paragraphs modular and self-contained (~250 tokens)?
- Check: Can individual sections stand alone when extracted out of context?

### 1C: Platform-Specific Gaps

- Read all files in `AI-SEO/geo-citation-guide/04-platform-specific/`
- Check ChatGPT-specific requirements (Bing index, SearchGPT readiness)
- Check Google Gemini/AIO requirements (E-E-A-T signals, Knowledge Graph)
- Check Perplexity requirements (direct citations, source attribution)
- Check Copilot requirements (Bing Webmaster, IndexNow)
- Check Claude requirements (clean HTML, structured data)

### 1D: Monitoring Gaps

- Read `AI-SEO/geo-citation-guide/05-monitoring/ai-traffic-analytics.md`
- Check: Is GA4 or any analytics tracking AI referral traffic?
- Check: Are there regex filters for AI sources (chatgpt.com, perplexity.ai, etc.)?

---

### DELIVERABLE FOR PHASE 1:

Present a **GEO Gap Report** as a table with these columns:

| # | Category | Gap | Severity | Reference File | Current State | Recommended Action |

Severity levels:
- CRITICAL = Blocking AI crawlers or missing fundamental requirements
- HIGH = Significantly reducing citation probability
- MEDIUM = Optimization opportunity with proven impact
- LOW = Nice-to-have improvement

Sort by severity (CRITICAL first), then by implementation effort (quick wins first).

After presenting the gap report, ask me: "Which gaps should I plan implementation for? (all / critical+high only / let me pick)"

---

## PHASE 2: IMPLEMENTATION PLAN

Based on my selected gaps from Phase 1, create a detailed implementation plan.

For each gap to fix:
1. **What**: Exact changes needed
2. **Where**: Specific file paths in my project
3. **How**: Step-by-step implementation approach
4. **Template/Reference**: Which AI-SEO guide file to pull templates from
5. **Dependencies**: What must be done first
6. **Estimated complexity**: Simple (1-2 edits) / Medium (multiple files) / Complex (architectural)

Group the plan into:
- **Quick Wins** (can fix in under 5 minutes each)
- **Core Implementation** (main body of work)
- **Advanced Optimization** (do after core is solid)

Present the plan and ask: "Should I proceed with implementation? (all at once / phase by phase / let me pick)"

---

## PHASE 3: EXECUTION

Implement the approved changes following the plan from Phase 2.

Rules for execution:
- Work through Quick Wins first, then Core, then Advanced
- After each change, briefly confirm what was done
- For schema markup: validate JSON-LD is syntactically valid before adding
- For robots.txt: preserve any existing rules, only ADD AI bot allowances
- For content changes: show me before/after for approval before applying
- For llms.txt: generate based on actual site pages, not placeholders
- Use templates from `AI-SEO/geo-citation-guide/06-templates/` as starting points
- Run the pre-publish checklist from `AI-SEO/geo-citation-guide/07-checklists/pre-publish-checklist.md` on any content changes
- After all changes: run the technical audit checklist from `AI-SEO/geo-citation-guide/07-checklists/technical-audit-checklist.md` to verify

At the end, provide a summary:
- Total gaps found → Total gaps fixed
- Remaining items that need manual action (e.g., claiming external profiles, submitting to search consoles)
- Recommended next review date (monthly cadence per guide)
```

---

## QUICK VARIANTS

### Audit Only (no implementation)
If you only want the gap report without implementation, add this line at the top:
```
Run PHASE 1 only. Do not implement anything — just give me the gap report.
```

### Specific Focus Areas
If you only care about certain areas, add:
```
Focus only on: [robots.txt / schema / content / llms.txt / monitoring]
Skip all other checks.
```

### Re-audit After Changes
After implementation, use this shorter prompt:
```
Re-run the GEO technical audit checklist at AI-SEO/geo-citation-guide/07-checklists/technical-audit-checklist.md against my project. Compare results to the previous gap report and confirm what's been fixed vs what's still outstanding.
```
