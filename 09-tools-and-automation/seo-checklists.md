# SEO Checklists

> Launch, audit, monthly, and quarterly checklists.


---

# SEO Checklist Library for SaaS

A comprehensive collection of actionable SEO checklists for SaaS companies, covering everything from website launches to ongoing maintenance and optimization.

**Priority Levels:**
- 🔴 Critical: Must complete before proceeding
- 🟡 High: Important for success
- 🟢 Medium: Recommended best practice
- ⚪ Low: Nice to have

**Owner Assignments:**
- **DEV**: Development Team
- **SEO**: SEO Specialist/Manager
- **CONTENT**: Content Team
- **MARKETING**: Marketing Team
- **DESIGN**: Design Team
- **PRODUCT**: Product Team

---

## 1. New Website Launch Checklist

### Phase 1: Pre-Launch Technical SEO (2-4 weeks before launch)

#### Crawlability & Indexing
- [ ] 🔴 **[DEV]** Create and submit XML sitemap to Google Search Console
- [ ] 🔴 **[DEV]** Configure robots.txt file properly (no blocking of important resources)
- [ ] 🔴 **[DEV]** Remove noindex tags from production-ready pages
- [ ] 🔴 **[DEV]** Set up proper redirect strategy (301 redirects for old URLs if applicable)
- [ ] 🟡 **[SEO]** Verify all pages are accessible within 3 clicks from homepage
- [ ] 🟡 **[DEV]** Ensure proper internal linking structure
- [ ] 🟡 **[DEV]** Fix broken links and 404 errors
- [ ] 🟢 **[SEO]** Create HTML sitemap for users
- [ ] 🟢 **[DEV]** Implement breadcrumb navigation

#### Site Architecture
- [ ] 🔴 **[SEO]** Finalize URL structure (clean, descriptive, keyword-rich)
- [ ] 🔴 **[DEV]** Ensure all URLs are lowercase and hyphen-separated
- [ ] 🟡 **[DEV]** Implement canonical tags site-wide
- [ ] 🟡 **[SEO]** Plan subdomain vs subdirectory strategy for blog/resources
- [ ] 🟢 **[DEV]** Set up proper URL parameter handling
- [ ] 🟢 **[DEV]** Configure trailing slash consistency

#### Page Speed & Performance
- [ ] 🔴 **[DEV]** Achieve Core Web Vitals passing scores (LCP < 2.5s, FID < 100ms, CLS < 0.1)
- [ ] 🔴 **[DEV]** Enable GZIP/Brotli compression
- [ ] 🔴 **[DEV]** Optimize and compress all images (WebP format where possible)
- [ ] 🟡 **[DEV]** Implement lazy loading for images
- [ ] 🟡 **[DEV]** Minify CSS, JavaScript, and HTML
- [ ] 🟡 **[DEV]** Set up CDN for static assets
- [ ] 🟡 **[DEV]** Enable browser caching
- [ ] 🟢 **[DEV]** Reduce third-party scripts and optimize loading
- [ ] 🟢 **[DEV]** Implement critical CSS inline
- [ ] 🟢 **[DEV]** Defer non-critical JavaScript

#### Mobile Optimization
- [ ] 🔴 **[DEV]** Ensure fully responsive design across all devices
- [ ] 🔴 **[DEV]** Pass Google Mobile-Friendly Test
- [ ] 🟡 **[DEV]** Ensure tap targets are appropriately sized (48x48px minimum)
- [ ] 🟡 **[DESIGN]** Verify mobile navigation is intuitive
- [ ] 🟡 **[DEV]** Test all forms on mobile devices
- [ ] 🟢 **[DEV]** Optimize font sizes for mobile readability

#### Security & Technical
- [ ] 🔴 **[DEV]** Install and configure SSL certificate (HTTPS)
- [ ] 🔴 **[DEV]** Set up HSTS (HTTP Strict Transport Security)
- [ ] 🔴 **[DEV]** Implement 301 redirects from HTTP to HTTPS
- [ ] 🟡 **[DEV]** Configure security headers (X-Frame-Options, X-XSS-Protection, etc.)
- [ ] 🟢 **[DEV]** Set up automated security monitoring

#### Structured Data
- [ ] 🟡 **[DEV]** Implement Organization schema
- [ ] 🟡 **[DEV]** Add WebSite schema with sitelinks search box
- [ ] 🟡 **[DEV]** Implement Breadcrumb schema
- [ ] 🟢 **[DEV]** Add Article schema for blog posts
- [ ] 🟢 **[DEV]** Implement Product schema for pricing pages (if applicable)
- [ ] 🟢 **[DEV]** Add FAQ schema where relevant
- [ ] 🟢 **[SEO]** Validate all schema markup using Schema.org validator

### Phase 2: Content Readiness (1-2 weeks before launch)

#### On-Page Optimization
- [ ] 🔴 **[CONTENT]** Write unique, compelling title tags for all pages (50-60 characters)
- [ ] 🔴 **[CONTENT]** Create unique meta descriptions for all pages (150-160 characters)
- [ ] 🔴 **[CONTENT]** Ensure H1 tags are present and optimized on all pages
- [ ] 🟡 **[CONTENT]** Implement proper heading hierarchy (H1-H6)
- [ ] 🟡 **[CONTENT]** Add descriptive alt text to all images
- [ ] 🟡 **[CONTENT]** Optimize primary content for target keywords
- [ ] 🟢 **[CONTENT]** Create compelling Open Graph tags for social sharing
- [ ] 🟢 **[CONTENT]** Add Twitter Card markup
- [ ] 🟢 **[CONTENT]** Implement author markup for blog content

#### Content Quality
- [ ] 🔴 **[CONTENT]** Ensure all pages have unique, valuable content (300+ words minimum)
- [ ] 🔴 **[CONTENT]** Remove duplicate content issues
- [ ] 🟡 **[CONTENT]** Create compelling CTAs on all key pages
- [ ] 🟡 **[CONTENT]** Proofread all content for grammar and spelling
- [ ] 🟡 **[CONTENT]** Ensure brand voice consistency across site
- [ ] 🟢 **[CONTENT]** Add relevant internal links to related content
- [ ] 🟢 **[CONTENT]** Create cornerstone content for main topics

#### Essential Pages
- [ ] 🔴 **[CONTENT]** Homepage optimized and complete
- [ ] 🔴 **[CONTENT]** Product/Features pages optimized
- [ ] 🔴 **[CONTENT]** Pricing page optimized
- [ ] 🟡 **[CONTENT]** About page complete
- [ ] 🟡 **[CONTENT]** Contact page functional
- [ ] 🟡 **[CONTENT]** Privacy Policy page published
- [ ] 🟡 **[CONTENT]** Terms of Service page published
- [ ] 🟢 **[CONTENT]** Custom 404 page with helpful navigation
- [ ] 🟢 **[CONTENT]** Resources/Blog section ready

### Phase 3: Analytics Setup (1 week before launch)

#### Google Analytics 4
- [ ] 🔴 **[MARKETING]** Create GA4 property
- [ ] 🔴 **[DEV]** Install GA4 tracking code on all pages
- [ ] 🔴 **[MARKETING]** Configure goals and conversions
- [ ] 🟡 **[MARKETING]** Set up custom events (form submissions, button clicks, etc.)
- [ ] 🟡 **[MARKETING]** Create custom reports and dashboards
- [ ] 🟡 **[MARKETING]** Set up audience segments
- [ ] 🟢 **[MARKETING]** Configure ecommerce tracking (if applicable)
- [ ] 🟢 **[MARKETING]** Enable enhanced measurement
- [ ] 🟢 **[DEV]** Test all tracking implementations

#### Google Search Console
- [ ] 🔴 **[SEO]** Verify website ownership in GSC
- [ ] 🔴 **[SEO]** Submit XML sitemap
- [ ] 🟡 **[SEO]** Set preferred domain (www vs non-www)
- [ ] 🟡 **[SEO]** Configure international targeting (if applicable)
- [ ] 🟢 **[SEO]** Set up email alerts for critical issues

#### Additional Tracking Tools
- [ ] 🟡 **[MARKETING]** Set up Hotjar or similar heatmap tool
- [ ] 🟡 **[MARKETING]** Install conversion tracking pixels (LinkedIn, Facebook, etc.)
- [ ] 🟢 **[SEO]** Configure rank tracking tool
- [ ] 🟢 **[MARKETING]** Set up attribution tracking
- [ ] 🟢 **[DEV]** Implement Tag Manager for easier tracking management

#### Data & Privacy
- [ ] 🔴 **[DEV]** Implement GDPR-compliant cookie consent
- [ ] 🟡 **[MARKETING]** Configure IP anonymization in GA4
- [ ] 🟡 **[MARKETING]** Set up data retention policies
- [ ] 🟢 **[MARKETING]** Create privacy-compliant tracking documentation

### Phase 4: Post-Launch Monitoring (First 30 days)

#### Week 1: Immediate Checks
- [ ] 🔴 **[SEO]** Verify all pages are indexable
- [ ] 🔴 **[SEO]** Check Google Search Console for critical errors
- [ ] 🔴 **[DEV]** Monitor site uptime and performance
- [ ] 🟡 **[SEO]** Request indexing for key pages via GSC
- [ ] 🟡 **[SEO]** Monitor Core Web Vitals in real-world data
- [ ] 🟡 **[MARKETING]** Verify analytics tracking is working
- [ ] 🟢 **[SEO]** Check for unexpected 404 errors
- [ ] 🟢 **[DEV]** Monitor server response times

#### Week 2-4: Ongoing Monitoring
- [ ] 🟡 **[SEO]** Track indexing progress in GSC
- [ ] 🟡 **[SEO]** Monitor crawl stats and coverage issues
- [ ] 🟡 **[SEO]** Review mobile usability reports
- [ ] 🟡 **[MARKETING]** Analyze initial traffic patterns
- [ ] 🟢 **[SEO]** Begin monitoring keyword rankings
- [ ] 🟢 **[SEO]** Review search query data
- [ ] 🟢 **[MARKETING]** Track conversion rates
- [ ] 🟢 **[SEO]** Monitor backlink acquisition

#### Launch Announcement
- [ ] 🟡 **[MARKETING]** Submit to relevant directories
- [ ] 🟡 **[MARKETING]** Announce on social media
- [ ] 🟡 **[MARKETING]** Email existing subscribers/customers
- [ ] 🟢 **[MARKETING]** Reach out to industry publications
- [ ] 🟢 **[MARKETING]** Post on Product Hunt (if appropriate)
- [ ] 🟢 **[MARKETING]** Update company profiles on all platforms

---

## 2. Content Publishing Checklist

### Phase 1: Pre-Publish Optimization

#### Keyword Research & Planning
- [ ] 🔴 **[SEO]** Identify primary target keyword
- [ ] 🟡 **[SEO]** Research 3-5 secondary keywords
- [ ] 🟡 **[SEO]** Analyze search intent for target keywords
- [ ] 🟡 **[SEO]** Review competitor content for the topic
- [ ] 🟢 **[SEO]** Identify related long-tail keywords
- [ ] 🟢 **[SEO]** Check keyword difficulty and search volume

#### Content Creation
- [ ] 🔴 **[CONTENT]** Write comprehensive, high-quality content (1,500+ words for blog posts)
- [ ] 🔴 **[CONTENT]** Address user search intent completely
- [ ] 🟡 **[CONTENT]** Include original insights or data
- [ ] 🟡 **[CONTENT]** Add relevant examples or case studies
- [ ] 🟡 **[CONTENT]** Include actionable takeaways
- [ ] 🟢 **[CONTENT]** Add expert quotes or interviews
- [ ] 🟢 **[CONTENT]** Create custom visuals or infographics

#### Content Structure
- [ ] 🔴 **[CONTENT]** Create clear, logical heading hierarchy (H2, H3, H4)
- [ ] 🟡 **[CONTENT]** Write compelling introduction with hook
- [ ] 🟡 **[CONTENT]** Use short paragraphs (3-4 sentences max)
- [ ] 🟡 **[CONTENT]** Add bullet points and numbered lists for scannability
- [ ] 🟡 **[CONTENT]** Include relevant images or screenshots
- [ ] 🟢 **[CONTENT]** Add table of contents for long articles
- [ ] 🟢 **[CONTENT]** Create strong conclusion with CTA

### Phase 2: On-Page Elements

#### Title & Meta Tags
- [ ] 🔴 **[SEO]** Write compelling title tag with primary keyword (50-60 characters)
- [ ] 🔴 **[SEO]** Place primary keyword near beginning of title
- [ ] 🔴 **[SEO]** Create unique meta description (150-160 characters)
- [ ] 🟡 **[SEO]** Include call-to-action in meta description
- [ ] 🟡 **[SEO]** Optimize URL slug (short, descriptive, keyword-rich)
- [ ] 🟢 **[SEO]** Add keyword in H1 tag naturally
- [ ] 🟢 **[SEO]** Include variations of target keyword in H2 tags

#### Content Optimization
- [ ] 🔴 **[SEO]** Use primary keyword naturally in first 100 words
- [ ] 🟡 **[SEO]** Include primary keyword 3-5 times throughout content
- [ ] 🟡 **[SEO]** Use LSI keywords and semantic variations
- [ ] 🟡 **[SEO]** Add 3-5 relevant internal links
- [ ] 🟡 **[SEO]** Include 1-3 authoritative external links
- [ ] 🟢 **[SEO]** Bold or emphasize important keywords naturally
- [ ] 🟢 **[SEO]** Ensure keyword density is natural (1-2%)

#### Images & Media
- [ ] 🔴 **[DESIGN]** Optimize all images for web (compressed, appropriate size)
- [ ] 🔴 **[CONTENT]** Add descriptive alt text to all images
- [ ] 🟡 **[DESIGN]** Use WebP format for better compression
- [ ] 🟡 **[CONTENT]** Include primary keyword in featured image alt text
- [ ] 🟡 **[DESIGN]** Create custom featured image for social sharing
- [ ] 🟢 **[DEV]** Implement lazy loading for images
- [ ] 🟢 **[CONTENT]** Add image captions where appropriate
- [ ] 🟢 **[DESIGN]** Ensure images are responsive

#### Schema Markup
- [ ] 🟡 **[DEV]** Add Article schema markup
- [ ] 🟡 **[DEV]** Include author information
- [ ] 🟡 **[DEV]** Add publish and modified dates
- [ ] 🟢 **[DEV]** Implement FAQ schema if applicable
- [ ] 🟢 **[DEV]** Add HowTo schema for tutorial content
- [ ] 🟢 **[SEO]** Validate schema using Rich Results Test

#### Social Sharing
- [ ] 🟡 **[CONTENT]** Set custom Open Graph title
- [ ] 🟡 **[CONTENT]** Write compelling Open Graph description
- [ ] 🟡 **[DESIGN]** Create custom Open Graph image (1200x630px)
- [ ] 🟢 **[CONTENT]** Add Twitter Card markup
- [ ] 🟢 **[CONTENT]** Set custom Twitter title and description
- [ ] 🟢 **[DESIGN]** Create Twitter-optimized image (if different from OG)

#### User Engagement
- [ ] 🟡 **[CONTENT]** Add clear, compelling CTA
- [ ] 🟡 **[CONTENT]** Include lead magnet or content upgrade (if applicable)
- [ ] 🟢 **[CONTENT]** Add related posts section
- [ ] 🟢 **[CONTENT]** Enable comments (if appropriate)
- [ ] 🟢 **[CONTENT]** Add social sharing buttons
- [ ] 🟢 **[CONTENT]** Include estimated reading time

### Phase 3: Pre-Publish Quality Check

#### Technical Review
- [ ] 🔴 **[SEO]** Preview how title/description appear in search results
- [ ] 🔴 **[DEV]** Test all links (internal and external)
- [ ] 🔴 **[CONTENT]** Proofread for grammar and spelling errors
- [ ] 🟡 **[DEV]** Check mobile responsiveness
- [ ] 🟡 **[DEV]** Test page load speed
- [ ] 🟡 **[SEO]** Verify canonical tag is correct
- [ ] 🟢 **[CONTENT]** Read content aloud for flow
- [ ] 🟢 **[CONTENT]** Check for brand voice consistency

#### SEO Review
- [ ] 🟡 **[SEO]** Run content through SEO tool (Surfer, Clearscope, etc.)
- [ ] 🟡 **[SEO]** Check readability score (aim for 60+ Flesch Reading Ease)
- [ ] 🟡 **[SEO]** Verify no duplicate content issues
- [ ] 🟢 **[SEO]** Ensure content is better than top 10 competitors
- [ ] 🟢 **[SEO]** Check for cannibalization with existing content

#### Compliance Check
- [ ] 🟡 **[CONTENT]** Verify all claims are accurate and sourced
- [ ] 🟡 **[CONTENT]** Ensure proper attribution for quotes/data
- [ ] 🟢 **[CONTENT]** Check copyright permissions for images
- [ ] 🟢 **[CONTENT]** Review for legal compliance (disclaimers, etc.)

### Phase 4: Post-Publish Promotion

#### Immediate Actions (Day 1)
- [ ] 🔴 **[SEO]** Request indexing via Google Search Console
- [ ] 🟡 **[MARKETING]** Share on all company social media channels
- [ ] 🟡 **[MARKETING]** Post in LinkedIn (company + personal profiles)
- [ ] 🟡 **[MARKETING]** Share on Twitter with relevant hashtags
- [ ] 🟡 **[MARKETING]** Email to subscriber list
- [ ] 🟢 **[MARKETING]** Share in relevant Slack/Discord communities
- [ ] 🟢 **[MARKETING]** Post to company Facebook page

#### Week 1 Promotion
- [ ] 🟡 **[MARKETING]** Reach out to mentioned brands/people for shares
- [ ] 🟡 **[MARKETING]** Submit to relevant content aggregators (Reddit, forums)
- [ ] 🟡 **[MARKETING]** Share in LinkedIn groups
- [ ] 🟢 **[MARKETING]** Reach out to industry influencers
- [ ] 🟢 **[MARKETING]** Comment on related blog posts with link
- [ ] 🟢 **[MARKETING]** Answer related questions on Quora with link

#### Ongoing Promotion (Weeks 2-4)
- [ ] 🟡 **[MARKETING]** Create social media quote graphics
- [ ] 🟡 **[MARKETING]** Repurpose content into other formats (video, infographic, etc.)
- [ ] 🟢 **[MARKETING]** Submit to niche directories/resource lists
- [ ] 🟢 **[MARKETING]** Reach out for guest posting opportunities
- [ ] 🟢 **[MARKETING]** Add to email drip campaigns
- [ ] 🟢 **[MARKETING]** Run paid promotion (if budget allows)

#### Internal Promotion
- [ ] 🟡 **[CONTENT]** Add links from relevant existing content
- [ ] 🟡 **[CONTENT]** Feature in resource pages or hubs
- [ ] 🟢 **[CONTENT]** Add to email signatures
- [ ] 🟢 **[MARKETING]** Include in newsletters
- [ ] 🟢 **[CONTENT]** Create internal knowledge base entry

### Phase 5: Performance Tracking

#### Week 1 Metrics
- [ ] 🟡 **[SEO]** Check indexing status in GSC
- [ ] 🟡 **[MARKETING]** Monitor social engagement (shares, comments, likes)
- [ ] 🟡 **[MARKETING]** Track initial traffic in GA4
- [ ] 🟢 **[MARKETING]** Monitor email open and click rates
- [ ] 🟢 **[SEO]** Check for initial backlinks

#### Monthly Metrics
- [ ] 🟡 **[SEO]** Track keyword rankings (primary and secondary)
- [ ] 🟡 **[MARKETING]** Analyze organic traffic growth
- [ ] 🟡 **[MARKETING]** Review conversion rates
- [ ] 🟡 **[MARKETING]** Monitor engagement metrics (time on page, bounce rate)
- [ ] 🟢 **[SEO]** Check impressions and CTR in GSC
- [ ] 🟢 **[SEO]** Monitor backlink acquisition
- [ ] 🟢 **[MARKETING]** Analyze traffic sources

#### Quarterly Review
- [ ] 🟡 **[SEO]** Assess if content is ranking for target keywords
- [ ] 🟡 **[CONTENT]** Identify opportunities for content updates
- [ ] 🟢 **[SEO]** Check for content decay (declining rankings)
- [ ] 🟢 **[CONTENT]** Plan content refresh if needed
- [ ] 🟢 **[MARKETING]** Analyze ROI of content piece

---

## 3. Technical SEO Audit Checklist

### Crawlability & Indexability

#### Crawl Access
- [ ] 🔴 **[DEV]** Verify robots.txt is not blocking important pages
- [ ] 🔴 **[DEV]** Check for noindex tags on pages that should be indexed
- [ ] 🔴 **[SEO]** Verify XML sitemap is accessible and valid
- [ ] 🟡 **[SEO]** Ensure sitemap is submitted to GSC
- [ ] 🟡 **[DEV]** Check for proper sitemap index structure (if multiple sitemaps)
- [ ] 🟡 **[SEO]** Verify all important pages are in sitemap
- [ ] 🟢 **[DEV]** Check robots.txt for any unnecessary restrictions
- [ ] 🟢 **[SEO]** Review crawl budget allocation

#### Indexation Status
- [ ] 🔴 **[SEO]** Review indexed pages count in GSC
- [ ] 🔴 **[SEO]** Identify and fix "Discovered - currently not indexed" pages
- [ ] 🟡 **[SEO]** Review "Crawled - currently not indexed" pages
- [ ] 🟡 **[SEO]** Check for unexpected pages in search results (site: search)
- [ ] 🟡 **[DEV]** Implement proper noindex for non-valuable pages (thank you pages, etc.)
- [ ] 🟢 **[SEO]** Review coverage report in GSC for errors
- [ ] 🟢 **[SEO]** Check for soft 404 errors

#### URL Structure
- [ ] 🟡 **[DEV]** Ensure canonical tags are properly implemented
- [ ] 🟡 **[DEV]** Check for canonical chain issues
- [ ] 🟡 **[DEV]** Identify and fix duplicate content issues
- [ ] 🟡 **[SEO]** Review URL parameters handling
- [ ] 🟢 **[DEV]** Ensure clean URL structure (no unnecessary parameters)
- [ ] 🟢 **[DEV]** Check for URL case sensitivity issues

#### Site Architecture
- [ ] 🟡 **[SEO]** Verify maximum click depth is 3 or less
- [ ] 🟡 **[SEO]** Check for orphan pages (no internal links)
- [ ] 🟡 **[SEO]** Review internal linking structure
- [ ] 🟢 **[SEV]** Ensure logical information hierarchy
- [ ] 🟢 **[SEO]** Implement breadcrumb navigation

### Site Speed & Performance

#### Core Web Vitals
- [ ] 🔴 **[DEV]** Achieve LCP < 2.5 seconds (Largest Contentful Paint)
- [ ] 🔴 **[DEV]** Achieve FID < 100ms (First Input Delay) or INP < 200ms
- [ ] 🔴 **[DEV]** Achieve CLS < 0.1 (Cumulative Layout Shift)
- [ ] 🟡 **[DEV]** Monitor field data in GSC and PageSpeed Insights
- [ ] 🟡 **[DEV]** Test all page types (homepage, category, product, blog)
- [ ] 🟢 **[DEV]** Monitor CWV trends over time

#### Page Speed Optimization
- [ ] 🔴 **[DEV]** Optimize server response time (TTFB < 200ms)
- [ ] 🟡 **[DEV]** Enable compression (GZIP/Brotli)
- [ ] 🟡 **[DEV]** Minify CSS, JavaScript, and HTML
- [ ] 🟡 **[DEV]** Optimize critical rendering path
- [ ] 🟡 **[DEV]** Eliminate render-blocking resources
- [ ] 🟢 **[DEV]** Implement resource hints (preconnect, prefetch, preload)
- [ ] 🟢 **[DEV]** Optimize CSS delivery

#### Image Optimization
- [ ] 🔴 **[DEV]** Compress all images
- [ ] 🟡 **[DEV]** Serve images in next-gen formats (WebP, AVIF)
- [ ] 🟡 **[DEV]** Implement responsive images with srcset
- [ ] 🟡 **[DEV]** Enable lazy loading for off-screen images
- [ ] 🟡 **[DEV]** Optimize image dimensions
- [ ] 🟢 **[DEV]** Use CDN for image delivery
- [ ] 🟢 **[DEV]** Implement adaptive image serving

#### JavaScript & CSS
- [ ] 🟡 **[DEV]** Defer non-critical JavaScript
- [ ] 🟡 **[DEV]** Remove unused JavaScript
- [ ] 🟡 **[DEV]** Remove unused CSS
- [ ] 🟡 **[DEV]** Code split for better caching
- [ ] 🟢 **[DEV]** Minimize third-party scripts
- [ ] 🟢 **[DEV]** Optimize third-party script loading

#### Caching & CDN
- [ ] 🟡 **[DEV]** Enable browser caching with proper cache headers
- [ ] 🟡 **[DEV]** Implement CDN for static assets
- [ ] 🟢 **[DEV]** Set up edge caching where possible
- [ ] 🟢 **[DEV]** Optimize cache hit ratio

### Mobile Optimization

#### Mobile Usability
- [ ] 🔴 **[DEV]** Pass Google Mobile-Friendly Test
- [ ] 🔴 **[DEV]** Ensure fully responsive design
- [ ] 🟡 **[DEV]** Fix mobile usability issues in GSC
- [ ] 🟡 **[DESIGN]** Ensure text is readable without zooming
- [ ] 🟡 **[DESIGN]** Verify tap targets are adequately sized (48x48px)
- [ ] 🟡 **[DEV]** Avoid horizontal scrolling
- [ ] 🟢 **[DESIGN]** Optimize mobile navigation
- [ ] 🟢 **[DEV]** Test on multiple devices and screen sizes

#### Mobile Performance
- [ ] 🔴 **[DEV]** Optimize mobile Core Web Vitals
- [ ] 🟡 **[DEV]** Minimize mobile page weight
- [ ] 🟡 **[DEV]** Optimize for slow 3G/4G connections
- [ ] 🟢 **[DEV]** Implement adaptive serving based on connection
- [ ] 🟢 **[DEV]** Test on actual mobile devices, not just emulators

#### Mobile-First Indexing
- [ ] 🟡 **[SEO]** Ensure mobile and desktop content parity
- [ ] 🟡 **[DEV]** Verify structured data is present on mobile
- [ ] 🟡 **[DEV]** Check that mobile version has same metadata
- [ ] 🟢 **[SEO]** Review mobile usability report in GSC

### Security

#### HTTPS & SSL
- [ ] 🔴 **[DEV]** Ensure valid SSL certificate is installed
- [ ] 🔴 **[DEV]** All pages load via HTTPS
- [ ] 🔴 **[DEV]** Redirect all HTTP to HTTPS (301)
- [ ] 🟡 **[DEV]** No mixed content warnings
- [ ] 🟡 **[DEV]** Implement HSTS headers
- [ ] 🟢 **[DEV]** Check SSL certificate expiration date
- [ ] 🟢 **[DEV]** Use TLS 1.2 or higher

#### Security Headers
- [ ] 🟡 **[DEV]** Implement X-Frame-Options header
- [ ] 🟡 **[DEV]** Set X-Content-Type-Options header
- [ ] 🟡 **[DEV]** Configure Content-Security-Policy
- [ ] 🟢 **[DEV]** Set Referrer-Policy header
- [ ] 🟢 **[DEV]** Implement X-XSS-Protection header

#### Site Security
- [ ] 🟡 **[DEV]** Keep CMS and plugins updated
- [ ] 🟡 **[DEV]** Use strong admin passwords
- [ ] 🟢 **[DEV]** Implement two-factor authentication
- [ ] 🟢 **[DEV]** Regular security scans
- [ ] 🟢 **[DEV]** Monitor for malware

### Structured Data

#### Implementation
- [ ] 🟡 **[DEV]** Implement Organization schema
- [ ] 🟡 **[DEV]** Add WebSite schema with sitelinks search box
- [ ] 🟡 **[DEV]** Implement Breadcrumb schema
- [ ] 🟡 **[DEV]** Add Article schema for blog posts
- [ ] 🟢 **[DEV]** Implement Product schema (if applicable)
- [ ] 🟢 **[DEV]** Add FAQ schema where relevant
- [ ] 🟢 **[DEV]** Implement HowTo schema for tutorials
- [ ] 🟢 **[DEV]** Add Review/Rating schema (if applicable)

#### Validation
- [ ] 🟡 **[SEO]** Validate all schema using Rich Results Test
- [ ] 🟡 **[SEO]** Check for schema errors in GSC
- [ ] 🟡 **[SEO]** Monitor rich result performance
- [ ] 🟢 **[SEO]** Test schema across different page types

### Additional Technical Checks

#### Redirects
- [ ] 🟡 **[DEV]** Audit all redirects (identify redirect chains)
- [ ] 🟡 **[DEV]** Fix redirect loops
- [ ] 🟡 **[DEV]** Ensure 301 redirects (not 302) for permanent moves
- [ ] 🟢 **[DEV]** Review redirect performance impact
- [ ] 🟢 **[SEO]** Check for unnecessary redirects

#### Error Pages
- [ ] 🟡 **[DEV]** Identify and fix all 404 errors
- [ ] 🟡 **[DEV]** Create custom 404 page with helpful navigation
- [ ] 🟡 **[DEV]** Check for 5xx server errors
- [ ] 🟢 **[DEV]** Monitor 4xx and 5xx errors in GSC
- [ ] 🟢 **[DEV]** Set up proper error logging

#### Log File Analysis
- [ ] 🟢 **[SEO]** Review server logs for crawl patterns
- [ ] 🟢 **[SEO]** Identify crawl budget waste
- [ ] 🟢 **[SEO]** Check for bot traffic anomalies
- [ ] 🟢 **[DEV]** Monitor server response codes

#### International SEO (if applicable)
- [ ] 🟡 **[DEV]** Implement hreflang tags correctly
- [ ] 🟡 **[SEO]** Verify hreflang in GSC
- [ ] 🟡 **[SEO]** Set international targeting in GSC
- [ ] 🟢 **[DEV]** Use proper URL structure for international sites
- [ ] 🟢 **[SEO]** Avoid automatic redirects based on IP

#### JavaScript SEO (if using JS framework)
- [ ] 🔴 **[DEV]** Ensure content is rendered for search engines
- [ ] 🟡 **[DEV]** Test with JavaScript disabled
- [ ] 🟡 **[SEO]** Use URL Inspection Tool to see rendered content
- [ ] 🟡 **[DEV]** Implement dynamic rendering or SSR if needed
- [ ] 🟢 **[DEV]** Optimize JavaScript hydration

---

## 4. Monthly SEO Maintenance Checklist

### Week 1: Performance Monitoring

#### Traffic Analysis
- [ ] 🔴 **[SEO]** Review organic traffic trends (MoM and YoY)
- [ ] 🟡 **[SEO]** Analyze traffic by landing page
- [ ] 🟡 **[SEO]** Review traffic by device (mobile vs desktop)
- [ ] 🟡 **[SEO]** Identify top performing pages
- [ ] 🟡 **[SEO]** Identify declining pages
- [ ] 🟢 **[MARKETING]** Compare traffic across all channels
- [ ] 🟢 **[SEO]** Analyze traffic by geographic location

#### Ranking Monitoring
- [ ] 🔴 **[SEO]** Review keyword ranking changes
- [ ] 🟡 **[SEO]** Identify keywords with ranking improvements
- [ ] 🟡 **[SEO]** Identify keywords with ranking declines
- [ ] 🟡 **[SEO]** Check for new keyword rankings
- [ ] 🟢 **[SEO]** Monitor featured snippet opportunities
- [ ] 🟢 **[SEO]** Track "People Also Ask" appearances

#### Search Console Review
- [ ] 🔴 **[SEO]** Check for critical errors or warnings
- [ ] 🔴 **[SEO]** Review coverage issues
- [ ] 🟡 **[SEO]** Monitor impressions and clicks trends
- [ ] 🟡 **[SEO]** Analyze average CTR by page
- [ ] 🟡 **[SEO]** Review mobile usability issues
- [ ] 🟡 **[SEO]** Check Core Web Vitals status
- [ ] 🟢 **[SEO]** Review search query data for insights
- [ ] 🟢 **[SEO]** Check manual actions (should be none)

#### Conversion Tracking
- [ ] 🟡 **[MARKETING]** Review organic conversion rate
- [ ] 🟡 **[MARKETING]** Analyze conversion by landing page
- [ ] 🟡 **[MARKETING]** Track goal completions from organic
- [ ] 🟢 **[MARKETING]** Review assisted conversions
- [ ] 🟢 **[MARKETING]** Analyze conversion funnel drop-offs

### Week 2: Technical Health

#### Site Performance
- [ ] 🔴 **[DEV]** Monitor Core Web Vitals scores
- [ ] 🟡 **[DEV]** Check page speed scores (PageSpeed Insights)
- [ ] 🟡 **[DEV]** Review site uptime (should be 99.9%+)
- [ ] 🟢 **[DEV]** Monitor server response times
- [ ] 🟢 **[DEV]** Check CDN performance

#### Crawl Health
- [ ] 🟡 **[SEO]** Run crawl using Screaming Frog or similar
- [ ] 🟡 **[SEO]** Check for new 404 errors
- [ ] 🟡 **[SEO]** Identify redirect chains
- [ ] 🟡 **[SEO]** Review robots.txt for issues
- [ ] 🟢 **[SEO]** Check for duplicate content
- [ ] 🟢 **[SEO]** Verify canonical tags

#### Indexation Status
- [ ] 🟡 **[SEO]** Review number of indexed pages
- [ ] 🟡 **[SEO]** Check for indexation anomalies
- [ ] 🟡 **[SEO]** Review excluded pages report
- [ ] 🟢 **[SEO]** Verify important pages are indexed
- [ ] 🟢 **[SEO]** Check sitemap status

#### Security Check
- [ ] 🟡 **[DEV]** Verify SSL certificate is valid
- [ ] 🟡 **[DEV]** Check for security warnings
- [ ] 🟢 **[DEV]** Review security headers
- [ ] 🟢 **[DEV]** Run malware scan

### Week 3: Content & Optimization

#### Content Performance
- [ ] 🟡 **[CONTENT]** Identify top performing content
- [ ] 🟡 **[CONTENT]** Review underperforming content
- [ ] 🟡 **[SEO]** Check for content decay (declining rankings/traffic)
- [ ] 🟡 **[CONTENT]** Identify content gaps
- [ ] 🟢 **[CONTENT]** Review content engagement metrics
- [ ] 🟢 **[SEO]** Monitor cannibalization issues

#### Content Updates
- [ ] 🟡 **[CONTENT]** Update at least 2-3 existing pieces of content
- [ ] 🟡 **[CONTENT]** Refresh outdated statistics/information
- [ ] 🟢 **[CONTENT]** Add new sections to thin content
- [ ] 🟢 **[CONTENT]** Improve internal linking in existing content
- [ ] 🟢 **[CONTENT]** Update publish dates for refreshed content

#### On-Page Optimization
- [ ] 🟡 **[SEO]** Optimize pages with high impressions but low CTR
- [ ] 🟡 **[SEO]** Review and improve meta descriptions
- [ ] 🟡 **[SEO]** Optimize title tags for better CTR
- [ ] 🟢 **[SEO]** Add schema markup to new pages
- [ ] 🟢 **[SEO]** Optimize images (alt text, compression)

### Week 4: Link Building & Reporting

#### Backlink Analysis
- [ ] 🟡 **[SEO]** Review new backlinks gained
- [ ] 🟡 **[SEO]** Check for lost backlinks
- [ ] 🟡 **[SEO]** Identify toxic or spammy backlinks
- [ ] 🟡 **[SEO]** Disavow harmful links (if necessary)
- [ ] 🟢 **[SEO]** Analyze competitor backlink profiles
- [ ] 🟢 **[SEO]** Monitor domain authority/rating

#### Link Building Activities
- [ ] 🟡 **[MARKETING]** Execute outreach for link building
- [ ] 🟡 **[MARKETING]** Follow up on previous outreach
- [ ] 🟢 **[MARKETING]** Identify new link opportunities
- [ ] 🟢 **[CONTENT]** Create linkable assets
- [ ] 🟢 **[MARKETING]** Build relationships with industry sites

#### Competitive Monitoring
- [ ] 🟡 **[SEO]** Track competitor rankings
- [ ] 🟡 **[SEO]** Monitor competitor content
- [ ] 🟢 **[SEO]** Identify competitor link wins
- [ ] 🟢 **[SEO]** Review competitor technical changes

#### Monthly Reporting
- [ ] 🔴 **[SEO]** Create monthly SEO report
- [ ] 🔴 **[SEO]** Document key wins and challenges
- [ ] 🟡 **[SEO]** Set priorities for next month
- [ ] 🟡 **[SEO]** Share report with stakeholders
- [ ] 🟢 **[SEO]** Schedule monthly review meeting

### Ongoing Tasks (Throughout Month)

#### Content Publishing
- [ ] 🟡 **[CONTENT]** Publish minimum 4-8 new blog posts
- [ ] 🟡 **[CONTENT]** Create supporting content assets
- [ ] 🟢 **[CONTENT]** Repurpose top content into other formats

#### Social Promotion
- [ ] 🟡 **[MARKETING]** Share all new content on social channels
- [ ] 🟢 **[MARKETING]** Reshare evergreen content
- [ ] 🟢 **[MARKETING]** Engage with industry communities

#### Technical Maintenance
- [ ] 🟡 **[DEV]** Update CMS and plugins
- [ ] 🟢 **[DEV]** Monitor site for broken links
- [ ] 🟢 **[DEV]** Test forms and CTAs

---

## 5. Quarterly SEO Review Checklist

### Strategy Assessment

#### Goal Review
- [ ] 🔴 **[SEO]** Review quarterly SEO goals vs actual performance
- [ ] 🔴 **[SEO]** Analyze organic traffic growth (QoQ and YoY)
- [ ] 🟡 **[SEO]** Review keyword ranking progress
- [ ] 🟡 **[MARKETING]** Assess conversion rate trends
- [ ] 🟡 **[SEO]** Evaluate ROI of SEO efforts
- [ ] 🟢 **[SEO]** Document key learnings and insights

#### Performance Analysis
- [ ] 🔴 **[SEO]** Deep dive into top 10 landing pages
- [ ] 🔴 **[SEO]** Analyze bottom 10 performing pages
- [ ] 🟡 **[SEO]** Review traffic by segment (new vs returning)
- [ ] 🟡 **[SEO]** Analyze user behavior metrics (bounce rate, session duration)
- [ ] 🟡 **[MARKETING]** Review conversion paths from organic
- [ ] 🟢 **[SEO]** Identify seasonal trends
- [ ] 🟢 **[SEO]** Compare mobile vs desktop performance

#### Keyword Performance
- [ ] 🔴 **[SEO]** Review ranking progress for target keywords
- [ ] 🟡 **[SEO]** Identify keywords that reached page 1
- [ ] 🟡 **[SEO]** Analyze keywords stuck on page 2-3
- [ ] 🟡 **[SEO]** Review long-tail keyword performance
- [ ] 🟡 **[SEO]** Identify new keyword opportunities
- [ ] 🟢 **[SEO]** Check for ranking volatility patterns
- [ ] 🟢 **[SEO]** Review branded vs non-branded performance

#### Technical Health Review
- [ ] 🟡 **[DEV]** Comprehensive technical SEO audit
- [ ] 🟡 **[DEV]** Core Web Vitals trend analysis
- [ ] 🟡 **[SEO]** Indexation status review
- [ ] 🟢 **[DEV]** Site architecture assessment
- [ ] 🟢 **[SEO]** Crawl budget efficiency analysis

### Competitive Analysis

#### Competitor Identification
- [ ] 🟡 **[SEO]** Identify top 5-10 organic competitors
- [ ] 🟡 **[SEO]** Map competitors by keyword overlap
- [ ] 🟢 **[SEO]** Identify emerging competitors
- [ ] 🟢 **[SEO]** Review competitor business models

#### Keyword Gap Analysis
- [ ] 🔴 **[SEO]** Identify keywords competitors rank for that you don't
- [ ] 🟡 **[SEO]** Find low-hanging fruit keywords
- [ ] 🟡 **[SEO]** Analyze keyword difficulty for gaps
- [ ] 🟢 **[SEO]** Prioritize keyword opportunities by business value
- [ ] 🟢 **[SEO]** Create action plan for keyword gaps

#### Content Gap Analysis
- [ ] 🟡 **[SEO]** Review competitor content strategies
- [ ] 🟡 **[CONTENT]** Identify content topics competitors cover
- [ ] 🟡 **[CONTENT]** Analyze content formats competitors use
- [ ] 🟡 **[CONTENT]** Compare content depth and quality
- [ ] 🟢 **[CONTENT]** Identify unique content opportunities
- [ ] 🟢 **[CONTENT]** Plan content to close gaps

#### Technical Comparison
- [ ] 🟢 **[SEO]** Compare site speed with competitors
- [ ] 🟢 **[SEO]** Review competitor site structures
- [ ] 🟢 **[SEO]** Analyze competitor on-page optimization
- [ ] 🟢 **[SEO]** Check competitor mobile experience

#### Backlink Comparison
- [ ] 🟡 **[SEO]** Compare domain authority/rating with competitors
- [ ] 🟡 **[SEO]** Analyze competitor backlink profiles
- [ ] 🟡 **[SEO]** Identify competitor link sources
- [ ] 🟢 **[SEO]** Find competitor broken links to replicate
- [ ] 🟢 **[SEO]** Identify competitor linkable assets

### Content Audit

#### Inventory Review
- [ ] 🔴 **[CONTENT]** Create/update complete content inventory
- [ ] 🟡 **[CONTENT]** Categorize content by topic clusters
- [ ] 🟡 **[CONTENT]** Tag content by buyer journey stage
- [ ] 🟢 **[CONTENT]** Classify content by format type
- [ ] 🟢 **[CONTENT]** Organize content by product/service area

#### Performance Evaluation
- [ ] 🔴 **[SEO]** Analyze traffic for each content piece
- [ ] 🔴 **[SEO]** Review rankings for each piece
- [ ] 🟡 **[MARKETING]** Evaluate conversion rates by content
- [ ] 🟡 **[SEO]** Review engagement metrics (time on page, bounce rate)
- [ ] 🟡 **[SEO]** Identify content with traffic decline
- [ ] 🟢 **[MARKETING]** Analyze social shares per piece
- [ ] 🟢 **[SEO]** Review backlinks per content piece

#### Content Quality Assessment
- [ ] 🟡 **[CONTENT]** Review content for accuracy and freshness
- [ ] 🟡 **[CONTENT]** Check for outdated information
- [ ] 🟡 **[CONTENT]** Assess content depth vs competitors
- [ ] 🟡 **[CONTENT]** Review content for brand voice consistency
- [ ] 🟢 **[CONTENT]** Check readability scores
- [ ] 🟢 **[CONTENT]** Identify duplicate or similar content

#### Content Action Plan
- [ ] 🔴 **[CONTENT]** Categorize content: Keep, Update, Merge, Delete
- [ ] 🟡 **[CONTENT]** Prioritize content updates by potential impact
- [ ] 🟡 **[CONTENT]** Create content refresh schedule
- [ ] 🟡 **[CONTENT]** Plan content consolidation (merge thin content)
- [ ] 🟡 **[CONTENT]** Identify content for deletion/noindex
- [ ] 🟢 **[CONTENT]** Plan internal linking improvements
- [ ] 🟢 **[CONTENT]** Create content expansion plan

#### Topic Cluster Review
- [ ] 🟡 **[SEO]** Assess completeness of topic clusters
- [ ] 🟡 **[CONTENT]** Identify missing pillar pages
- [ ] 🟡 **[CONTENT]** Review cluster page internal linking
- [ ] 🟢 **[CONTENT]** Plan new topic clusters
- [ ] 🟢 **[SEO]** Optimize existing cluster architecture

### Link Profile Review

#### Backlink Analysis
- [ ] 🔴 **[SEO]** Review total backlink growth
- [ ] 🟡 **[SEO]** Analyze referring domains growth
- [ ] 🟡 **[SEO]** Review domain authority/rating trend
- [ ] 🟡 **[SEO]** Identify highest value backlinks
- [ ] 🟢 **[SEO]** Analyze anchor text distribution
- [ ] 🟢 **[SEO]** Review link velocity trends

#### Link Quality Assessment
- [ ] 🟡 **[SEO]** Identify toxic or spammy backlinks
- [ ] 🟡 **[SEO]** Review relevance of linking domains
- [ ] 🟡 **[SEO]** Check for unnatural link patterns
- [ ] 🟢 **[SEO]** Assess link diversity
- [ ] 🟢 **[SEO]** Review nofollow vs dofollow ratio

#### Link Cleanup
- [ ] 🟡 **[SEO]** Create disavow file for toxic links
- [ ] 🟡 **[SEO]** Submit updated disavow file to GSC (if needed)
- [ ] 🟢 **[SEO]** Reach out to remove harmful links
- [ ] 🟢 **[SEO]** Monitor disavowed links

#### Link Building Evaluation
- [ ] 🟡 **[SEO]** Review link building campaign performance
- [ ] 🟡 **[MARKETING]** Analyze outreach success rates
- [ ] 🟡 **[SEO]** Identify most successful link building tactics
- [ ] 🟢 **[MARKETING]** Review ROI of link building efforts
- [ ] 🟢 **[SEO]** Assess quality of acquired links

#### Internal Linking Audit
- [ ] 🟡 **[SEO]** Review internal linking structure
- [ ] 🟡 **[SEO]** Identify orphan pages
- [ ] 🟡 **[SEO]** Check for broken internal links
- [ ] 🟢 **[SEO]** Optimize anchor text for internal links
- [ ] 🟢 **[SEO]** Ensure proper link equity distribution

### Quarterly Planning

#### Strategy Refinement
- [ ] 🔴 **[SEO]** Set SEO goals for next quarter
- [ ] 🟡 **[SEO]** Prioritize initiatives based on audit findings
- [ ] 🟡 **[SEO]** Allocate resources (budget, team time)
- [ ] 🟡 **[SEO]** Create detailed action plan
- [ ] 🟢 **[SEO]** Align SEO strategy with business goals

#### Content Planning
- [ ] 🔴 **[CONTENT]** Create content calendar for next quarter
- [ ] 🟡 **[CONTENT]** Plan content updates and refreshes
- [ ] 🟡 **[CONTENT]** Identify content gaps to fill
- [ ] 🟢 **[CONTENT]** Plan content format experiments
- [ ] 🟢 **[CONTENT]** Schedule content production resources

#### Technical Roadmap
- [ ] 🟡 **[DEV]** Prioritize technical SEO improvements
- [ ] 🟡 **[DEV]** Plan site speed optimization work
- [ ] 🟢 **[DEV]** Schedule technical debt cleanup
- [ ] 🟢 **[DEV]** Plan new feature implementations

#### Link Building Plan
- [ ] 🟡 **[MARKETING]** Set link acquisition goals
- [ ] 🟡 **[MARKETING]** Plan outreach campaigns
- [ ] 🟢 **[CONTENT]** Identify linkable asset creation
- [ ] 🟢 **[MARKETING]** Build prospect lists

#### Reporting & Documentation
- [ ] 🔴 **[SEO]** Create comprehensive quarterly report
- [ ] 🔴 **[SEO]** Present findings to stakeholders
- [ ] 🟡 **[SEO]** Document process improvements
- [ ] 🟡 **[SEO]** Update SEO documentation
- [ ] 🟢 **[SEO]** Share learnings with team

---

## 6. Link Outreach Checklist

### Phase 1: Prospect Research

#### Identify Target Sites
- [ ] 🔴 **[SEO]** Define ideal link profile (relevance, authority, audience)
- [ ] 🔴 **[SEO]** Identify target industries and niches
- [ ] 🟡 **[SEO]** Research competitor backlinks for opportunities
- [ ] 🟡 **[SEO]** Use advanced search operators to find prospects
- [ ] 🟡 **[SEO]** Search for resource pages in your niche
- [ ] 🟢 **[SEO]** Find roundup posts and listicles
- [ ] 🟢 **[SEO]** Identify broken link opportunities
- [ ] 🟢 **[SEO]** Look for guest posting opportunities

#### Prospect Qualification
- [ ] 🔴 **[SEO]** Check domain authority/rating (aim for 30+)
- [ ] 🟡 **[SEO]** Verify site relevance to your niche
- [ ] 🟡 **[SEO]** Check for organic traffic (Ahrefs, SEMrush)
- [ ] 🟡 **[SEO]** Review link profile quality
- [ ] 🟡 **[SEO]** Ensure site is indexed in Google
- [ ] 🟢 **[SEO]** Check social media presence
- [ ] 🟢 **[SEO]** Review content quality and freshness
- [ ] 🟢 **[SEO]** Verify site isn't spammy or PBN

#### Build Prospect List
- [ ] 🔴 **[SEO]** Create spreadsheet with prospect details
- [ ] 🟡 **[SEO]** Include: URL, DA/DR, contact name, email, notes
- [ ] 🟡 **[SEO]** Categorize prospects by opportunity type
- [ ] 🟡 **[SEO]** Prioritize prospects by potential value
- [ ] 🟢 **[SEO]** Add custom fields for tracking outreach
- [ ] 🟢 **[SEO]** Segment list for personalized outreach

#### Find Contact Information
- [ ] 🔴 **[SEO]** Locate contact email addresses
- [ ] 🟡 **[SEO]** Use email finding tools (Hunter.io, Voila Norbert)
- [ ] 🟡 **[SEO]** Check About/Contact pages
- [ ] 🟡 **[SEO]** Find authors on LinkedIn
- [ ] 🟢 **[SEO]** Verify email addresses
- [ ] 🟢 **[SEO]** Find backup contact methods

### Phase 2: Outreach Preparation

#### Create Linkable Asset
- [ ] 🔴 **[CONTENT]** Develop high-quality, link-worthy content
- [ ] 🔴 **[CONTENT]** Ensure content is better than competitors
- [ ] 🟡 **[CONTENT]** Add unique data, research, or insights
- [ ] 🟡 **[DESIGN]** Create compelling visuals
- [ ] 🟡 **[CONTENT]** Make content easily shareable
- [ ] 🟢 **[CONTENT]** Add embed codes for infographics
- [ ] 🟢 **[CONTENT]** Create summary or key takeaways

#### Research Each Prospect
- [ ] 🔴 **[SEO]** Read recent content from prospect site
- [ ] 🟡 **[SEO]** Identify specific pages to target for links
- [ ] 🟡 **[SEO]** Find broken links on their site
- [ ] 🟡 **[SEO]** Identify content gaps you can fill
- [ ] 🟢 **[SEO]** Note recent site updates or changes
- [ ] 🟢 **[SEO]** Find mutual connections or interests

#### Personalization Prep
- [ ] 🔴 **[SEO]** Find personalization angle for each prospect
- [ ] 🟡 **[SEO]** Note specific article or page to reference
- [ ] 🟡 **[SEO]** Identify how your content adds value to theirs
- [ ] 🟢 **[SEO]** Find shared interests or connections
- [ ] 🟢 **[SEO]** Research prospect's recent work or achievements

### Phase 3: Email Templates

#### Initial Outreach Email Template

**Subject Line Options:**
- Quick question about [their article/site]
- Love your post on [topic]
- Found something useful for [site name]
- Quick idea for [specific page]

**Email Body Template:**
```
Hi [First Name],

I came across your [specific article/page] on [topic] and really enjoyed [specific detail you liked].

I noticed [relevant observation about their content - could be outdated link, missing resource, content gap].

I recently published [your content] that [how it helps their audience]. It includes [unique value proposition - original research/data/comprehensive guide/etc.].

I thought it might be a valuable addition to your [article/resource page/etc.], especially for readers interested in [specific benefit].

Here's the link if you'd like to check it out: [URL]

Either way, keep up the great work on [site name]!

Best,
[Your Name]
[Your Title]
[Your Company]
```

#### Broken Link Building Template

**Subject:** Heads up: broken link on [page name]

**Email Body:**
```
Hi [First Name],

I was reading your excellent post on [topic] and noticed that one of your links appears to be broken:

[URL of broken link]

I actually have a similar resource on [topic] that might work as a replacement:

[Your URL]

It covers [what your content covers] and might be helpful for your readers.

Thought you'd want to know about the broken link either way!

Best,
[Your Name]
```

#### Resource Page Template

**Subject:** Resource suggestion for [page name]

**Email Body:**
```
Hi [First Name],

I was looking for resources on [topic] and found your page: [their URL]

Really comprehensive list! I noticed you included [mention 2-3 resources they listed].

I recently created [your resource] which [what it does]. It includes [unique value - data/tools/templates/etc.].

Would it make sense to add it to your list? I think your audience would find it useful because [specific reason].

Here's the link: [your URL]

Thanks for putting together such a helpful resource!

Best,
[Your Name]
```

#### Guest Post Pitch Template

**Subject:** Guest post idea for [site name]

**Email Body:**
```
Hi [First Name],

I'm a regular reader of [site name] - really enjoyed your recent post on [specific article].

I wanted to pitch a guest post idea that I think would resonate with your audience:

"[Article Title]"

This would cover:
- [Key point 1]
- [Key point 2]
- [Key point 3]

I've written for [sites you've contributed to] and can send samples if helpful.

Would this be a good fit for [site name]?

Best,
[Your Name]
```

#### Content Promotion Template

**Subject:** Thought you'd find this interesting

**Email Body:**
```
Hi [First Name],

I saw your tweet/post about [topic] and thought you might be interested in some research we just published.

We analyzed [what you analyzed] and found some surprising results:

- [Interesting finding 1]
- [Interesting finding 2]
- [Interesting finding 3]

Full study here: [URL]

Would love to hear your thoughts!

Best,
[Your Name]
```

### Phase 4: Follow-up Schedule

#### First Follow-up (5-7 days after initial email)
**Subject:** Re: [original subject]

**Email Body:**
```
Hi [First Name],

Just wanted to follow up on my email from last week about [brief reminder of what you offered].

I know you're busy, so no worries if it's not a fit!

Best,
[Your Name]
```

#### Second Follow-up (7 days after first follow-up)
**Subject:** Last follow-up: [original subject]

**Email Body:**
```
Hi [First Name],

One last follow-up on this - wanted to make sure it didn't get lost in your inbox.

If you're not interested, no problem at all! Just let me know and I won't bug you again.

Best,
[Your Name]
```

#### Follow-up After No Response
- [ ] 🟡 **[MARKETING]** Send first follow-up after 5-7 days
- [ ] 🟡 **[MARKETING]** Send second follow-up after another 7 days
- [ ] 🟢 **[MARKETING]** Try different contact method (social media) after email sequence
- [ ] 🟢 **[MARKETING]** Mark as "no response" and move on after 2-3 attempts

### Phase 5: Outreach Execution

#### Email Setup
- [ ] 🔴 **[MARKETING]** Use professional email address (not Gmail for business)
- [ ] 🔴 **[MARKETING]** Set up email signature with credentials
- [ ] 🟡 **[MARKETING]** Configure email tracking (open/click rates)
- [ ] 🟡 **[MARKETING]** Set up follow-up reminders
- [ ] 🟢 **[MARKETING]** Warm up new email addresses gradually
- [ ] 🟢 **[MARKETING]** Use email scheduling for optimal send times

#### Sending Process
- [ ] 🔴 **[MARKETING]** Personalize each email (no mass blasts)
- [ ] 🔴 **[MARKETING]** Double-check recipient name and details
- [ ] 🟡 **[MARKETING]** Keep emails concise (under 150 words)
- [ ] 🟡 **[MARKETING]** Send from personal email, not generic@
- [ ] 🟡 **[MARKETING]** Limit outreach volume (20-30 per day max)
- [ ] 🟢 **[MARKETING]** Vary send times
- [ ] 🟢 **[MARKETING]** A/B test subject lines

#### Track Responses
- [ ] 🔴 **[MARKETING]** Log all responses in spreadsheet
- [ ] 🟡 **[MARKETING]** Categorize responses (interested, not interested, maybe)
- [ ] 🟡 **[MARKETING]** Track conversion rates by template
- [ ] 🟢 **[MARKETING]** Note objections or common questions
- [ ] 🟢 **[MARKETING]** Monitor overall campaign metrics

### Phase 6: Response Management

#### Positive Responses
- [ ] 🔴 **[MARKETING]** Respond within 24 hours
- [ ] 🟡 **[MARKETING]** Provide any requested information promptly
- [ ] 🟡 **[MARKETING]** Send thank you note after link is placed
- [ ] 🟢 **[MARKETING]** Share their content on social media
- [ ] 🟢 **[MARKETING]** Add to "active relationships" list for future outreach

#### Neutral Responses
- [ ] 🟡 **[MARKETING]** Ask if there's better timing
- [ ] 🟡 **[MARKETING]** Inquire about alternative opportunities
- [ ] 🟢 **[MARKETING]** Offer to adjust your pitch
- [ ] 🟢 **[MARKETING]** Stay in touch for future opportunities

#### Negative Responses
- [ ] 🟡 **[MARKETING]** Thank them for their time
- [ ] 🟡 **[MARKETING]** Ask for feedback on your pitch
- [ ] 🟢 **[MARKETING]** Request referrals to other sites
- [ ] 🟢 **[MARKETING]** Mark as "not interested" to avoid future contact

#### Guest Post Acceptances
- [ ] 🔴 **[CONTENT]** Confirm editorial guidelines
- [ ] 🔴 **[CONTENT]** Agree on deadline
- [ ] 🟡 **[CONTENT]** Clarify bio and link policy
- [ ] 🟡 **[CONTENT]** Write high-quality article
- [ ] 🟡 **[CONTENT]** Submit for review on time
- [ ] 🟢 **[CONTENT]** Promote published guest post
- [ ] 🟢 **[MARKETING]** Build ongoing relationship

### Phase 7: Results Tracking

#### Link Acquisition Metrics
- [ ] 🔴 **[SEO]** Track number of links acquired
- [ ] 🟡 **[SEO]** Monitor domain authority of linking sites
- [ ] 🟡 **[SEO]** Track dofollow vs nofollow ratio
- [ ] 🟢 **[SEO]** Measure referral traffic from new links
- [ ] 🟢 **[SEO]** Monitor ranking improvements

#### Outreach Metrics
- [ ] 🟡 **[MARKETING]** Calculate email open rates
- [ ] 🟡 **[MARKETING]** Track response rates
- [ ] 🟡 **[MARKETING]** Measure conversion rate (response to link)
- [ ] 🟢 **[MARKETING]** Calculate cost per acquired link
- [ ] 🟢 **[MARKETING]** Track time invested per link

#### Campaign Analysis
- [ ] 🟡 **[SEO]** Identify most successful outreach types
- [ ] 🟡 **[SEO]** Analyze which email templates performed best
- [ ] 🟡 **[SEO]** Review subject line performance
- [ ] 🟢 **[SEO]** Assess quality of acquired links
- [ ] 🟢 **[MARKETING]** Calculate ROI of link building efforts

#### Relationship Building
- [ ] 🟡 **[MARKETING]** Maintain list of active relationships
- [ ] 🟡 **[MARKETING]** Engage with contacts on social media
- [ ] 🟢 **[MARKETING]** Share their content regularly
- [ ] 🟢 **[MARKETING]** Follow up periodically with value
- [ ] 🟢 **[MARKETING]** Build genuine industry relationships

### Ongoing Optimization

#### Continuous Improvement
- [ ] 🟡 **[SEO]** Review and refine prospect criteria monthly
- [ ] 🟡 **[MARKETING]** Update email templates based on performance
- [ ] 🟡 **[SEO]** Document what works and what doesn't
- [ ] 🟢 **[MARKETING]** A/B test new approaches
- [ ] 🟢 **[SEO]** Stay updated on link building best practices

---

## Implementation Notes

### Getting Started
1. **Prioritize by business stage**: New businesses should focus on #1 and #2, established businesses on #4 and #5
2. **Assign clear ownership**: Ensure each task has a designated owner
3. **Set up tracking**: Create systems to monitor completion of checklist items
4. **Create templates**: Use these checklists to create reusable templates in your project management tool

### Best Practices
- **Don't skip critical items**: Red-flagged items are critical and should never be skipped
- **Adapt to your needs**: Customize checklists based on your team size and resources
- **Review regularly**: Update checklists quarterly based on industry changes
- **Document exceptions**: Note when and why you skip items for future reference

### Tools Integration
- **Project Management**: Import these checklists into Asana, Monday, or ClickUp
- **Automation**: Set up automated reminders for recurring tasks
- **Reporting**: Track completion rates to identify bottlenecks
- **Collaboration**: Share checklists with relevant team members

---

*Last Updated: 2026-02-17*
*Version: 1.0*


---

## Additional Insights from Deep Analysis

### Website Audit Scoring Model (0-100 Scale)

**Category Weights:**

| Category | Points | Weight |
|----------|--------|--------|
| Technical Health | 40 | 40% |
| On-Page SEO | 30 | 30% |
| Content Assessment | 20 | 20% |
| Off-Page & Authority | 10 | 10% |

**Letter Grade Scale:**
- 90-100: A (Excellent)
- 80-89: B (Good)
- 70-79: C (Needs Improvement)
- 60-69: D (Poor)
- Below 60: F (Critical)

**Technical Health Scoring (40 pts, 15 checks):** T1 SSL/HTTPS (4pts), T2 Core Web Vitals (5pts), T3 Mobile-Friendliness (3pts), T4 Crawlability (3pts), T5 URL Structure (2pts), T6 Server Responses (2pts), T7 Schema Markup (3pts), T8 Sitemap Quality (2pts), T9 Robots.txt (2pts), T10 Canonicals (2pts), T11 Compression/Caching (2pts), T12 JS Rendering (2pts), T13 Hreflang (2pts), T14 Redirect Chains (2pts), T15 Image Optimization (3pts).

**On-Page SEO Scoring (30 pts, 12 checks):** O1 Title Tags (3pts), O2 Meta Descriptions (2pts), O3 Header Hierarchy (3pts), O4 Internal Linking (3pts), O5 Keyword Optimization (3pts), O6 OG/Social Tags (2pts), O7 URL Optimization (2pts), O8 Content Readability (2pts), O9 Content Freshness (2pts), O10 CTA Placement (2pts), O11 Content Depth (3pts), O12 E-E-A-T Signals (3pts).

### On-Page Content Optimization Scorer (~57 points)

Scoring breakdown:
- Title tag: keyword present (5) + length 30-60 chars (3) = 8
- Meta description: keyword (3) + length 120-160 (2) = 5
- H1: keyword (5) + single H1 (2) = 7
- Subheadings: keyword in H2/H3 (up to 6)
- Keyword density: 0.5-2.5% optimal (5)
- First paragraph keyword (4)
- URL keyword (3)
- Image alt text (up to 4)
- Content length: 2000+ words (5), 1200+ (4), 800+ (3)
- Internal links: up to 5
- Readability: avg sentence <=20 words (5)
