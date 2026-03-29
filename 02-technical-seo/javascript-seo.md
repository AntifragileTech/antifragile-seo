# JavaScript SEO Guide

> JS rendering, SSR/SSG, dynamic rendering, and SPA optimization.


---

# JavaScript SEO for SaaS Applications: The Definitive Guide

> A comprehensive technical reference for optimizing JavaScript-heavy SaaS applications (React, Next.js, Vue/Nuxt, Angular) for search engine visibility.

---

## Table of Contents

1. [How Google Renders JavaScript](#1-how-google-renders-javascript)
2. [Rendering Strategies: SSR vs CSR vs SSG vs ISR](#2-rendering-strategies-ssr-vs-csr-vs-ssg-vs-isr)
3. [Next.js SEO Best Practices (Detailed)](#3-nextjs-seo-best-practices)
4. [React SEO Optimization](#4-react-seo-optimization)
5. [Vue / Nuxt SEO Considerations](#5-vue--nuxt-seo-considerations)
6. [Angular SEO with Universal](#6-angular-seo-with-universal)
7. [Dynamic Rendering](#7-dynamic-rendering)
8. [JavaScript Redirects and SEO](#8-javascript-redirects-and-seo)
9. [Lazy Loading and SEO](#9-lazy-loading-and-seo)
10. [Single Page App (SPA) SEO Challenges](#10-single-page-app-spa-seo-challenges)
11. [Hydration and SEO](#11-hydration-and-seo)
12. [Testing JavaScript Rendering](#12-testing-javascript-rendering)
13. [Implementation Checklist](#13-implementation-checklist)

---

## 1. How Google Renders JavaScript

### The Two-Phase Indexing Process

Google processes JavaScript pages in two distinct waves, which has major implications for SaaS applications:

**Phase 1 -- Crawl and Initial Index (Immediate)**
- Googlebot fetches the raw HTML document
- Parses the initial HTML response (before any JS executes)
- Extracts links from the raw HTML for the crawl queue
- Indexes whatever content exists in the initial HTML payload

**Phase 2 -- Render and Re-Index (Delayed)**
- The page enters Google's **Web Rendering Service (WRS)**
- WRS runs a headless Chromium instance (currently evergreen, tracking stable Chrome)
- JavaScript is executed, DOM is built, content is rendered
- The rendered HTML is re-indexed, replacing or augmenting Phase 1 data

### Key Technical Details of WRS

| Aspect | Behavior |
|--------|----------|
| **Browser Engine** | Headless Chromium (evergreen, latest stable) |
| **JavaScript Support** | Full ES2022+ support, modern APIs |
| **Rendering Budget** | ~5 seconds typical execution window |
| **Stateless** | No cookies, no localStorage persistence, no login sessions |
| **HTTP Caching** | Aggressively caches resources (JS, CSS, images) |
| **Viewport** | Mobile-first (smartphone Googlebot) |
| **User Interaction** | None -- no clicks, scrolls, or hover events fire |
| **Fetch/XHR** | Supported, but API calls may time out |
| **Service Workers** | Not supported |
| **WebSocket** | Not supported |
| **IndexedDB** | Not supported |

### The Rendering Queue Delay

The gap between Phase 1 and Phase 2 can range from **seconds to days**, depending on crawl budget and site authority. For SaaS applications, this means:

- **Client-side-only content may be invisible for hours or days** after publishing
- Pages behind authentication walls are **never rendered** (Googlebot cannot log in)
- API-dependent content may fail if endpoints are slow, rate-limited, or require auth tokens
- Content loaded via scroll or click interactions is **never discovered**

### What Googlebot Cannot Do

```
Cannot:
- Click buttons or links that require user interaction
- Scroll the page (content must be in the DOM without scrolling)
- Fill out forms or authenticate
- Execute code that depends on localStorage/sessionStorage
- Handle WebSocket or Service Worker-dependent content
- Wait more than ~5 seconds for critical rendering
- Process content behind paywalls or login walls (unless configured)
```

### Practical Implication for SaaS

For SaaS marketing sites, landing pages, blog posts, and documentation -- **the safest approach is to ensure all critical SEO content is present in the initial HTML response** before any JavaScript runs. This eliminates dependency on the rendering queue entirely.

---

## 2. Rendering Strategies: SSR vs CSR vs SSG vs ISR

### Comparison Matrix

| Strategy | SEO Impact | TTFB | FCP | Build Time | Dynamic Data | Best For |
|----------|-----------|------|-----|------------|--------------|----------|
| **SSG** | Excellent | Fast | Fast | At build | No | Blog, docs, landing pages |
| **ISR** | Excellent | Fast | Fast | Incremental | Semi-dynamic | Product pages, pricing |
| **SSR** | Excellent | Slower | Moderate | None | Yes | Dashboards, personalized |
| **CSR** | Poor-Fair | Fast | Slow | None | Yes | Authenticated app areas |

### Static Site Generation (SSG)

HTML is generated at **build time**. Every user and every crawler receives the same pre-built HTML file.

```javascript
// Next.js App Router -- Static Generation (default)
// app/blog/[slug]/page.tsx

export async function generateStaticParams() {
  const posts = await getAllPosts();
  return posts.map((post) => ({
    slug: post.slug,
  }));
}

export async function generateMetadata({ params }) {
  const post = await getPost(params.slug);
  return {
    title: post.title,
    description: post.excerpt,
    openGraph: {
      title: post.title,
      description: post.excerpt,
      type: 'article',
      publishedTime: post.publishedAt,
    },
  };
}

export default async function BlogPost({ params }) {
  const post = await getPost(params.slug);
  return (
    <article>
      <h1>{post.title}</h1>
      <div dangerouslySetInnerHTML={{ __html: post.content }} />
    </article>
  );
}
```

**When to use for SaaS:** Marketing pages, blog posts, documentation, changelog pages, pricing pages (if not frequently updated).

### Incremental Static Regeneration (ISR)

Pages are statically generated but **re-validated** after a specified time interval. Combines the speed of SSG with near-real-time data.

```javascript
// Next.js App Router -- ISR with revalidation
// app/pricing/page.tsx

// Revalidate every 3600 seconds (1 hour)
export const revalidate = 3600;

export const metadata = {
  title: 'Pricing Plans | SaaS Product',
  description: 'Choose the right plan for your team.',
};

async function getPricingData() {
  const res = await fetch('https://api.example.com/pricing', {
    next: { revalidate: 3600 },
  });
  return res.json();
}

export default async function PricingPage() {
  const plans = await getPricingData();
  return (
    <section>
      <h1>Pricing Plans</h1>
      {plans.map((plan) => (
        <div key={plan.id}>
          <h2>{plan.name}</h2>
          <p>{plan.description}</p>
          <span>${plan.price}/mo</span>
        </div>
      ))}
    </section>
  );
}
```

**When to use for SaaS:** Pricing pages, feature comparison pages, integration directories, template galleries -- anything updated periodically but not on every request.

### Server-Side Rendering (SSR)

HTML is generated on **every request** at the server. Ensures fresh data but adds server load and increases TTFB.

```javascript
// Next.js App Router -- Dynamic SSR (force-dynamic)
// app/dashboard/page.tsx

export const dynamic = 'force-dynamic';

export default async function Dashboard({ searchParams }) {
  const data = await fetchDashboardData(searchParams);
  return (
    <main>
      <h1>Dashboard</h1>
      <DashboardWidgets data={data} />
    </main>
  );
}
```

```javascript
// Nuxt 3 -- SSR (default behavior)
// pages/dashboard.vue

<script setup>
const { data: dashboardData } = await useFetch('/api/dashboard');
</script>

<template>
  <main>
    <h1>Dashboard</h1>
    <DashboardWidget :data="dashboardData" />
  </main>
</template>
```

**When to use for SaaS:** Personalized pages, search results, user-generated content listings, real-time data displays.

### Client-Side Rendering (CSR)

HTML is a minimal shell; all content is rendered in the browser via JavaScript.

```javascript
// React CSR -- Typical SPA pattern (POOR for SEO)
// src/App.jsx

import { useEffect, useState } from 'react';

function ProductPage({ productId }) {
  const [product, setProduct] = useState(null);

  useEffect(() => {
    // This content is INVISIBLE to Google during Phase 1
    fetch(`/api/products/${productId}`)
      .then((res) => res.json())
      .then(setProduct);
  }, [productId]);

  if (!product) return <div>Loading...</div>;

  return (
    <div>
      <h1>{product.name}</h1>
      <p>{product.description}</p>
    </div>
  );
}
```

**When to use for SaaS:** Only for authenticated app interiors (behind login), admin panels, and areas where SEO is irrelevant. **Never for public-facing pages.**

---

## 3. Next.js SEO Best Practices

Next.js (App Router) is the most SEO-capable React framework available. Here is a detailed breakdown of every optimization.

### 3.1 Metadata API

```typescript
// app/layout.tsx -- Global metadata defaults
import type { Metadata } from 'next';

export const metadata: Metadata = {
  metadataBase: new URL('https://www.yoursaas.com'),
  title: {
    template: '%s | YourSaaS',
    default: 'YourSaaS - Tagline describing your product',
  },
  description: 'Primary meta description for the SaaS product.',
  keywords: ['saas', 'productivity', 'team collaboration'],
  authors: [{ name: 'YourSaaS Team' }],
  creator: 'YourSaaS',
  publisher: 'YourSaaS Inc.',
  formatDetection: {
    email: false,
    telephone: false,
    address: false,
  },
  openGraph: {
    type: 'website',
    locale: 'en_US',
    url: 'https://www.yoursaas.com',
    siteName: 'YourSaaS',
    title: 'YourSaaS - Tagline',
    description: 'Primary meta description.',
    images: [
      {
        url: '/og-default.png',
        width: 1200,
        height: 630,
        alt: 'YourSaaS - Tagline',
      },
    ],
  },
  twitter: {
    card: 'summary_large_image',
    title: 'YourSaaS - Tagline',
    description: 'Primary meta description.',
    creator: '@yoursaas',
    images: ['/og-default.png'],
  },
  robots: {
    index: true,
    follow: true,
    googleBot: {
      index: true,
      follow: true,
      'max-video-preview': -1,
      'max-image-preview': 'large',
      'max-snippet': -1,
    },
  },
  alternates: {
    canonical: 'https://www.yoursaas.com',
    languages: {
      'en-US': 'https://www.yoursaas.com',
      'es-ES': 'https://es.yoursaas.com',
    },
  },
  verification: {
    google: 'google-verification-code',
  },
};
```

### 3.2 Dynamic Metadata Generation

```typescript
// app/blog/[slug]/page.tsx
import type { Metadata, ResolvingMetadata } from 'next';
import { notFound } from 'next/navigation';

type Props = {
  params: { slug: string };
};

export async function generateMetadata(
  { params }: Props,
  parent: ResolvingMetadata
): Promise<Metadata> {
  const post = await getPost(params.slug);

  if (!post) {
    notFound();
  }

  const previousImages = (await parent).openGraph?.images || [];

  return {
    title: post.title,
    description: post.excerpt,
    openGraph: {
      title: post.title,
      description: post.excerpt,
      type: 'article',
      publishedTime: post.publishedAt,
      modifiedTime: post.updatedAt,
      authors: [post.author.name],
      tags: post.tags,
      images: [
        {
          url: post.ogImage || `/api/og?title=${encodeURIComponent(post.title)}`,
          width: 1200,
          height: 630,
          alt: post.title,
        },
        ...previousImages,
      ],
    },
    alternates: {
      canonical: `/blog/${params.slug}`,
    },
  };
}
```

### 3.3 JSON-LD Structured Data

```typescript
// app/blog/[slug]/page.tsx
export default async function BlogPost({ params }: Props) {
  const post = await getPost(params.slug);

  const jsonLd = {
    '@context': 'https://schema.org',
    '@type': 'Article',
    headline: post.title,
    description: post.excerpt,
    image: post.ogImage,
    datePublished: post.publishedAt,
    dateModified: post.updatedAt,
    author: {
      '@type': 'Person',
      name: post.author.name,
      url: post.author.url,
    },
    publisher: {
      '@type': 'Organization',
      name: 'YourSaaS',
      logo: {
        '@type': 'ImageObject',
        url: 'https://www.yoursaas.com/logo.png',
      },
    },
    mainEntityOfPage: {
      '@type': 'WebPage',
      '@id': `https://www.yoursaas.com/blog/${params.slug}`,
    },
  };

  return (
    <>
      <script
        type="application/ld+json"
        dangerouslySetInnerHTML={{ __html: JSON.stringify(jsonLd) }}
      />
      <article>
        <h1>{post.title}</h1>
        <div dangerouslySetInnerHTML={{ __html: post.content }} />
      </article>
    </>
  );
}
```

### 3.4 Sitemap Generation

```typescript
// app/sitemap.ts
import type { MetadataRoute } from 'next';

export default async function sitemap(): Promise<MetadataRoute.Sitemap> {
  const baseUrl = 'https://www.yoursaas.com';

  // Static pages
  const staticPages: MetadataRoute.Sitemap = [
    { url: baseUrl, lastModified: new Date(), changeFrequency: 'weekly', priority: 1.0 },
    { url: `${baseUrl}/pricing`, lastModified: new Date(), changeFrequency: 'monthly', priority: 0.9 },
    { url: `${baseUrl}/features`, lastModified: new Date(), changeFrequency: 'monthly', priority: 0.8 },
    { url: `${baseUrl}/about`, lastModified: new Date(), changeFrequency: 'yearly', priority: 0.5 },
  ];

  // Dynamic blog posts
  const posts = await getAllPosts();
  const blogPages: MetadataRoute.Sitemap = posts.map((post) => ({
    url: `${baseUrl}/blog/${post.slug}`,
    lastModified: new Date(post.updatedAt),
    changeFrequency: 'weekly' as const,
    priority: 0.7,
  }));

  // Dynamic integration pages
  const integrations = await getAllIntegrations();
  const integrationPages: MetadataRoute.Sitemap = integrations.map((item) => ({
    url: `${baseUrl}/integrations/${item.slug}`,
    lastModified: new Date(item.updatedAt),
    changeFrequency: 'monthly' as const,
    priority: 0.6,
  }));

  return [...staticPages, ...blogPages, ...integrationPages];
}
```

### 3.5 Robots.txt

```typescript
// app/robots.ts
import type { MetadataRoute } from 'next';

export default function robots(): MetadataRoute.Robots {
  return {
    rules: [
      {
        userAgent: '*',
        allow: '/',
        disallow: ['/app/', '/api/', '/admin/', '/onboarding/'],
      },
    ],
    sitemap: 'https://www.yoursaas.com/sitemap.xml',
  };
}
```

### 3.6 Dynamic OG Image Generation

```typescript
// app/api/og/route.tsx
import { ImageResponse } from 'next/og';

export const runtime = 'edge';

export async function GET(request: Request) {
  const { searchParams } = new URL(request.url);
  const title = searchParams.get('title') || 'YourSaaS';
  const description = searchParams.get('description') || '';

  return new ImageResponse(
    (
      <div
        style={{
          height: '100%',
          width: '100%',
          display: 'flex',
          flexDirection: 'column',
          alignItems: 'center',
          justifyContent: 'center',
          backgroundColor: '#0a0a0a',
          padding: '40px',
        }}
      >
        <div style={{ color: '#ffffff', fontSize: 60, fontWeight: 'bold', textAlign: 'center' }}>
          {title}
        </div>
        {description && (
          <div style={{ color: '#a0a0a0', fontSize: 28, marginTop: 20, textAlign: 'center' }}>
            {description}
          </div>
        )}
      </div>
    ),
    { width: 1200, height: 630 }
  );
}
```

### 3.7 Route Configuration and Redirects

```typescript
// next.config.js -- SEO-relevant configuration
/** @type {import('next').NextConfig} */
const nextConfig = {
  // Trailing slash consistency (pick one and stick to it)
  trailingSlash: false,

  // Redirect www to non-www (or vice versa)
  async redirects() {
    return [
      {
        source: '/:path*',
        has: [{ type: 'host', value: 'www.yoursaas.com' }],
        destination: 'https://yoursaas.com/:path*',
        permanent: true, // 308 redirect
      },
    ];
  },

  // Custom headers for SEO
  async headers() {
    return [
      {
        source: '/(.*)',
        headers: [
          { key: 'X-Robots-Tag', value: 'index, follow' },
        ],
      },
      {
        source: '/app/:path*',
        headers: [
          { key: 'X-Robots-Tag', value: 'noindex, nofollow' },
        ],
      },
    ];
  },

  images: {
    formats: ['image/avif', 'image/webp'],
    remotePatterns: [
      { protocol: 'https', hostname: 'cdn.yoursaas.com' },
    ],
  },
};

module.exports = nextConfig;
```

---

## 4. React SEO Optimization

For React applications that do not use Next.js, SEO requires more manual configuration. The primary challenge is that a vanilla Create React App or Vite-based React SPA delivers an empty HTML shell.

### 4.1 React Helmet Async for Meta Tags

```javascript
// src/components/SEOHead.jsx
import { Helmet, HelmetProvider } from 'react-helmet-async';

export function SEOHead({
  title,
  description,
  canonical,
  ogImage,
  ogType = 'website',
  noindex = false,
  jsonLd,
}) {
  const siteName = 'YourSaaS';
  const defaultDescription = 'Your SaaS product description.';
  const baseUrl = 'https://www.yoursaas.com';

  const metaTitle = title ? `${title} | ${siteName}` : siteName;
  const metaDescription = description || defaultDescription;
  const metaImage = ogImage || `${baseUrl}/og-default.png`;
  const metaCanonical = canonical ? `${baseUrl}${canonical}` : undefined;

  return (
    <Helmet>
      <title>{metaTitle}</title>
      <meta name="description" content={metaDescription} />
      {noindex && <meta name="robots" content="noindex, nofollow" />}
      {metaCanonical && <link rel="canonical" href={metaCanonical} />}

      {/* Open Graph */}
      <meta property="og:type" content={ogType} />
      <meta property="og:title" content={metaTitle} />
      <meta property="og:description" content={metaDescription} />
      <meta property="og:image" content={metaImage} />
      <meta property="og:site_name" content={siteName} />
      {metaCanonical && <meta property="og:url" content={metaCanonical} />}

      {/* Twitter Card */}
      <meta name="twitter:card" content="summary_large_image" />
      <meta name="twitter:title" content={metaTitle} />
      <meta name="twitter:description" content={metaDescription} />
      <meta name="twitter:image" content={metaImage} />

      {/* JSON-LD Structured Data */}
      {jsonLd && (
        <script type="application/ld+json">{JSON.stringify(jsonLd)}</script>
      )}
    </Helmet>
  );
}

// Wrap your app with HelmetProvider
// src/App.jsx
import { HelmetProvider } from 'react-helmet-async';

export default function App() {
  return (
    <HelmetProvider>
      <Router>
        <Routes />
      </Router>
    </HelmetProvider>
  );
}
```

### 4.2 React with SSR Using a Custom Express Server

```javascript
// server/index.js -- Express SSR for React
import express from 'express';
import { renderToString } from 'react-dom/server';
import { StaticRouter } from 'react-router-dom/server';
import { HelmetProvider } from 'react-helmet-async';
import App from '../src/App';

const app = express();

app.use(express.static('build/client'));

app.get('*', (req, res) => {
  const helmetContext = {};
  const routerContext = {};

  const html = renderToString(
    <HelmetProvider context={helmetContext}>
      <StaticRouter location={req.url}>
        <App />
      </StaticRouter>
    </HelmetProvider>
  );

  const { helmet } = helmetContext;

  res.send(`
    <!DOCTYPE html>
    <html ${helmet.htmlAttributes.toString()}>
      <head>
        ${helmet.title.toString()}
        ${helmet.meta.toString()}
        ${helmet.link.toString()}
        ${helmet.script.toString()}
        <link rel="stylesheet" href="/styles.css" />
      </head>
      <body ${helmet.bodyAttributes.toString()}>
        <div id="root">${html}</div>
        <script src="/bundle.js"></script>
      </body>
    </html>
  `);
});

app.listen(3000);
```

### 4.3 Pre-rendering for React SPAs

For React SPAs where SSR is too complex, pre-rendering generates static HTML at build time for known routes:

```javascript
// prerender.config.js (using react-snap or similar)
module.exports = {
  routes: [
    '/',
    '/pricing',
    '/features',
    '/blog',
    '/about',
    '/contact',
    '/integrations',
  ],
  // Only pre-render public marketing pages, not app routes
  skipThirdPartyRequests: true,
  headless: true,
  puppeteerArgs: ['--no-sandbox'],
};
```

---

## 5. Vue / Nuxt SEO Considerations

### 5.1 Nuxt 3 SEO Configuration

Nuxt 3 provides built-in SEO features that are comparable to Next.js.

```typescript
// nuxt.config.ts
export default defineNuxtConfig({
  app: {
    head: {
      htmlAttrs: { lang: 'en' },
      charset: 'utf-8',
      viewport: 'width=device-width, initial-scale=1',
      title: 'YourSaaS - Product Tagline',
      meta: [
        { name: 'description', content: 'Your SaaS product description.' },
        { property: 'og:type', content: 'website' },
        { property: 'og:site_name', content: 'YourSaaS' },
        { name: 'twitter:card', content: 'summary_large_image' },
      ],
      link: [
        { rel: 'icon', type: 'image/svg+xml', href: '/favicon.svg' },
        { rel: 'canonical', href: 'https://www.yoursaas.com' },
      ],
    },
  },

  // Enable SSR (default in Nuxt 3)
  ssr: true,

  // Route rules for hybrid rendering
  routeRules: {
    // Static pages -- pre-rendered at build
    '/': { prerender: true },
    '/pricing': { prerender: true },
    '/about': { prerender: true },

    // ISR for blog posts -- revalidate every hour
    '/blog/**': { isr: 3600 },

    // SSR for dynamic pages
    '/search': { ssr: true },

    // SPA-only for authenticated app
    '/app/**': { ssr: false },

    // Cache API responses
    '/api/**': { cors: true, headers: { 'cache-control': 'max-age=600' } },
  },

  // SEO module
  modules: ['@nuxtjs/seo'],
});
```

### 5.2 Nuxt Page-Level SEO with useHead and useSeoMeta

```vue
<!-- pages/blog/[slug].vue -->
<script setup>
const route = useRoute();
const { data: post } = await useFetch(`/api/posts/${route.params.slug}`);

if (!post.value) {
  throw createError({ statusCode: 404, message: 'Post not found' });
}

// Composable for SEO meta tags
useSeoMeta({
  title: post.value.title,
  description: post.value.excerpt,
  ogTitle: post.value.title,
  ogDescription: post.value.excerpt,
  ogImage: post.value.ogImage,
  ogType: 'article',
  ogUrl: `https://www.yoursaas.com/blog/${route.params.slug}`,
  twitterCard: 'summary_large_image',
  twitterTitle: post.value.title,
  twitterDescription: post.value.excerpt,
  twitterImage: post.value.ogImage,
  articlePublishedTime: post.value.publishedAt,
  articleModifiedTime: post.value.updatedAt,
  articleAuthor: post.value.author.name,
  articleTag: post.value.tags,
});

// Canonical URL
useHead({
  link: [
    { rel: 'canonical', href: `https://www.yoursaas.com/blog/${route.params.slug}` },
  ],
  script: [
    {
      type: 'application/ld+json',
      innerHTML: JSON.stringify({
        '@context': 'https://schema.org',
        '@type': 'Article',
        headline: post.value.title,
        description: post.value.excerpt,
        image: post.value.ogImage,
        datePublished: post.value.publishedAt,
        dateModified: post.value.updatedAt,
        author: {
          '@type': 'Person',
          name: post.value.author.name,
        },
      }),
    },
  ],
});
</script>

<template>
  <article>
    <h1>{{ post.title }}</h1>
    <time :datetime="post.publishedAt">{{ formatDate(post.publishedAt) }}</time>
    <div v-html="post.content" />
  </article>
</template>
```

### 5.3 Nuxt Sitemap Generation

```typescript
// server/routes/sitemap.xml.ts (Nuxt 3 server route)
import { SitemapStream, streamToPromise } from 'sitemap';
import { Readable } from 'stream';

export default defineEventHandler(async (event) => {
  const posts = await $fetch('/api/posts');
  const integrations = await $fetch('/api/integrations');

  const links = [
    { url: '/', changefreq: 'weekly', priority: 1.0 },
    { url: '/pricing', changefreq: 'monthly', priority: 0.9 },
    { url: '/features', changefreq: 'monthly', priority: 0.8 },
    ...posts.map((post) => ({
      url: `/blog/${post.slug}`,
      lastmod: post.updatedAt,
      changefreq: 'weekly',
      priority: 0.7,
    })),
    ...integrations.map((item) => ({
      url: `/integrations/${item.slug}`,
      lastmod: item.updatedAt,
      changefreq: 'monthly',
      priority: 0.6,
    })),
  ];

  const stream = new SitemapStream({ hostname: 'https://www.yoursaas.com' });
  const xmlString = await streamToPromise(Readable.from(links).pipe(stream)).then((data) =>
    data.toString()
  );

  setResponseHeader(event, 'content-type', 'application/xml');
  return xmlString;
});
```

---

## 6. Angular SEO with Universal

Angular applications are fully client-side rendered by default. **Angular Universal** adds SSR capability.

### 6.1 Angular Universal Setup

```typescript
// app.config.server.ts
import { ApplicationConfig, mergeApplicationConfig } from '@angular/core';
import { provideServerRendering } from '@angular/platform-server';
import { appConfig } from './app.config';

const serverConfig: ApplicationConfig = {
  providers: [provideServerRendering()],
};

export const config = mergeApplicationConfig(appConfig, serverConfig);
```

### 6.2 Angular SEO Service

```typescript
// src/app/services/seo.service.ts
import { Injectable } from '@angular/core';
import { Meta, Title } from '@angular/platform-browser';
import { DOCUMENT } from '@angular/common';
import { Inject } from '@angular/core';

@Injectable({ providedIn: 'root' })
export class SeoService {
  constructor(
    private titleService: Title,
    private metaService: Meta,
    @Inject(DOCUMENT) private document: Document
  ) {}

  updateMeta(config: {
    title: string;
    description: string;
    url: string;
    image?: string;
    type?: string;
    noindex?: boolean;
  }) {
    const fullTitle = `${config.title} | YourSaaS`;

    // Title
    this.titleService.setTitle(fullTitle);

    // Standard meta
    this.metaService.updateTag({ name: 'description', content: config.description });

    // Robots
    if (config.noindex) {
      this.metaService.updateTag({ name: 'robots', content: 'noindex, nofollow' });
    } else {
      this.metaService.updateTag({ name: 'robots', content: 'index, follow' });
    }

    // Open Graph
    this.metaService.updateTag({ property: 'og:title', content: fullTitle });
    this.metaService.updateTag({ property: 'og:description', content: config.description });
    this.metaService.updateTag({ property: 'og:url', content: config.url });
    this.metaService.updateTag({ property: 'og:type', content: config.type || 'website' });
    if (config.image) {
      this.metaService.updateTag({ property: 'og:image', content: config.image });
    }

    // Twitter Card
    this.metaService.updateTag({ name: 'twitter:card', content: 'summary_large_image' });
    this.metaService.updateTag({ name: 'twitter:title', content: fullTitle });
    this.metaService.updateTag({ name: 'twitter:description', content: config.description });
    if (config.image) {
      this.metaService.updateTag({ name: 'twitter:image', content: config.image });
    }

    // Canonical
    this.updateCanonical(config.url);
  }

  private updateCanonical(url: string) {
    let link: HTMLLinkElement | null = this.document.querySelector('link[rel="canonical"]');
    if (!link) {
      link = this.document.createElement('link');
      link.setAttribute('rel', 'canonical');
      this.document.head.appendChild(link);
    }
    link.setAttribute('href', url);
  }

  addJsonLd(data: object) {
    const existingScript = this.document.querySelector('script[type="application/ld+json"]');
    if (existingScript) {
      existingScript.remove();
    }
    const script = this.document.createElement('script');
    script.type = 'application/ld+json';
    script.textContent = JSON.stringify(data);
    this.document.head.appendChild(script);
  }
}
```

### 6.3 Using the Angular SEO Service in Components

```typescript
// src/app/pages/blog-post/blog-post.component.ts
import { Component, OnInit } from '@angular/core';
import { ActivatedRoute } from '@angular/router';
import { SeoService } from '../../services/seo.service';
import { BlogService } from '../../services/blog.service';

@Component({
  selector: 'app-blog-post',
  template: `
    <article *ngIf="post">
      <h1>{{ post.title }}</h1>
      <time [attr.datetime]="post.publishedAt">{{ post.publishedAt | date }}</time>
      <div [innerHTML]="post.content"></div>
    </article>
  `,
})
export class BlogPostComponent implements OnInit {
  post: any;

  constructor(
    private route: ActivatedRoute,
    private seoService: SeoService,
    private blogService: BlogService
  ) {}

  ngOnInit() {
    const slug = this.route.snapshot.paramMap.get('slug');
    this.blogService.getPost(slug).subscribe((post) => {
      this.post = post;
      this.seoService.updateMeta({
        title: post.title,
        description: post.excerpt,
        url: `https://www.yoursaas.com/blog/${slug}`,
        image: post.ogImage,
        type: 'article',
      });
      this.seoService.addJsonLd({
        '@context': 'https://schema.org',
        '@type': 'Article',
        headline: post.title,
        description: post.excerpt,
        datePublished: post.publishedAt,
        author: { '@type': 'Person', name: post.author.name },
      });
    });
  }
}
```

---

## 7. Dynamic Rendering

Dynamic rendering serves different content to bots vs. users. Google has stated this is **not cloaking** when the rendered output is equivalent. However, Google recommends SSR or SSG over dynamic rendering as a long-term solution.

### 7.1 When Dynamic Rendering Is Still Useful

- Legacy SPA applications that cannot be migrated to SSR
- Extremely JavaScript-heavy apps where WRS may time out
- Temporary bridge solution during migration to SSR/SSG
- Applications with complex WebGL or canvas-based content

### 7.2 Implementation with a Pre-rendering Service

```javascript
// middleware/dynamicRenderer.js (Express middleware)
import fetch from 'node-fetch';

const BOT_AGENTS = [
  'googlebot',
  'bingbot',
  'linkedinbot',
  'slackbot',
  'twitterbot',
  'facebookexternalhit',
  'rogerbot',
  'embedly',
  'showyoubot',
  'outbrain',
  'pinterest',
  'applebot',
];

function isBot(userAgent) {
  const ua = (userAgent || '').toLowerCase();
  return BOT_AGENTS.some((bot) => ua.includes(bot));
}

export function dynamicRenderer(prerenderServiceUrl) {
  return async (req, res, next) => {
    if (!isBot(req.headers['user-agent'])) {
      return next(); // Serve normal SPA for human users
    }

    // Serve pre-rendered HTML to bots
    const renderUrl = `${prerenderServiceUrl}/render/${encodeURIComponent(
      `${req.protocol}://${req.get('host')}${req.originalUrl}`
    )}`;

    try {
      const response = await fetch(renderUrl);
      const html = await response.text();
      res.set('X-Renderer', 'prerender');
      return res.send(html);
    } catch (error) {
      console.error('Dynamic rendering failed:', error);
      return next(); // Fall back to SPA on error
    }
  };
}

// Usage in Express
import express from 'express';
import { dynamicRenderer } from './middleware/dynamicRenderer.js';

const app = express();
app.use(dynamicRenderer('https://your-prerender-service.com'));
app.use(express.static('dist'));
```

### 7.3 Nginx Configuration for Dynamic Rendering

```nginx
# nginx.conf -- Route bots to prerender service
map $http_user_agent $is_bot {
    default                 0;
    "~*googlebot"           1;
    "~*bingbot"             1;
    "~*linkedinbot"         1;
    "~*twitterbot"          1;
    "~*facebookexternalhit" 1;
    "~*applebot"            1;
}

server {
    listen 80;
    server_name www.yoursaas.com;

    location / {
        if ($is_bot = 1) {
            proxy_pass https://service.prerender.io;
        }

        try_files $uri $uri/ /index.html;
    }
}
```

---

## 8. JavaScript Redirects and SEO

JavaScript-based redirects are **problematic for SEO**. Google may or may not follow them, and they always introduce delay.

### Redirect Priority (Best to Worst)

| Method | SEO Signal | Latency | Reliability |
|--------|-----------|---------|-------------|
| Server-side 301 | Full link equity transfer | None | 100% |
| Server-side 308 | Full link equity transfer | None | 100% |
| `<meta http-equiv="refresh">` | Partial link equity | Minimal | ~95% |
| `window.location` (JS) | Uncertain link equity | Delayed | 70-80% |
| `history.replaceState` | No redirect signal | None | 0% (not a redirect) |

### Correct Redirect Implementation

```javascript
// WRONG -- JavaScript redirect (avoid for SEO-critical pages)
// This runs only after JavaScript loads and executes
useEffect(() => {
  window.location.href = '/new-page';
}, []);

// WRONG -- React Router redirect (invisible to crawlers)
<Navigate to="/new-page" replace />
```

```javascript
// CORRECT -- Next.js server-side redirect
// next.config.js
module.exports = {
  async redirects() {
    return [
      {
        source: '/old-page',
        destination: '/new-page',
        permanent: true, // 308 status
      },
      {
        source: '/blog/old-post-:slug',
        destination: '/articles/:slug',
        permanent: true,
      },
      {
        source: '/category/:name/page/:num',
        destination: '/category/:name?page=:num',
        permanent: false, // 307 status
      },
    ];
  },
};
```

```javascript
// CORRECT -- Next.js middleware redirect (dynamic logic)
// middleware.ts
import { NextResponse } from 'next/server';
import type { NextRequest } from 'next/server';

export function middleware(request: NextRequest) {
  const { pathname } = request.nextUrl;

  // Redirect old URLs to new structure
  if (pathname.startsWith('/docs/v1/')) {
    const newPath = pathname.replace('/docs/v1/', '/docs/latest/');
    return NextResponse.redirect(new URL(newPath, request.url), 308);
  }

  // Force trailing slash removal
  if (pathname !== '/' && pathname.endsWith('/')) {
    return NextResponse.redirect(
      new URL(pathname.slice(0, -1), request.url),
      308
    );
  }
}

export const config = {
  matcher: ['/((?!api|_next/static|_next/image|favicon.ico).*)'],
};
```

```typescript
// CORRECT -- Nuxt 3 server-side redirect
// server/middleware/redirects.ts
export default defineEventHandler((event) => {
  const redirectMap: Record<string, string> = {
    '/old-page': '/new-page',
    '/legacy-pricing': '/pricing',
  };

  const path = getRequestURL(event).pathname;
  if (redirectMap[path]) {
    sendRedirect(event, redirectMap[path], 301);
  }
});
```

---

## 9. Lazy Loading and SEO

Lazy loading is essential for performance but can hide content from Googlebot if implemented incorrectly.

### Rules for SEO-Safe Lazy Loading

1. **Images**: Use native `loading="lazy"` -- Google fully supports this
2. **Components**: Lazy load below-the-fold UI, but ensure the text/content exists in the DOM
3. **Routes**: Use code splitting for route-based chunks -- Google handles this
4. **Data**: Never lazy load primary SEO content based on scroll or click events

### Next.js Image Optimization (SEO-Friendly)

```typescript
// components/OptimizedImage.tsx
import Image from 'next/image';

export function HeroImage() {
  return (
    <Image
      src="/hero-illustration.png"
      alt="SaaS product dashboard showing team collaboration features"
      width={1200}
      height={675}
      priority // Above the fold -- do NOT lazy load
      sizes="(max-width: 768px) 100vw, (max-width: 1200px) 80vw, 1200px"
    />
  );
}

export function FeatureImage({ src, alt }: { src: string; alt: string }) {
  return (
    <Image
      src={src}
      alt={alt}
      width={600}
      height={400}
      loading="lazy" // Below the fold -- lazy load
      sizes="(max-width: 768px) 100vw, 50vw"
    />
  );
}
```

### Component-Level Lazy Loading (React)

```javascript
// Lazy load heavy UI components, NOT content
import { lazy, Suspense } from 'react';

// OK -- lazy loading interactive widget (not primary content)
const InteractivePricingCalculator = lazy(() => import('./PricingCalculator'));

// OK -- lazy loading visualization
const AnalyticsChart = lazy(() => import('./AnalyticsChart'));

export function PricingPage({ plans }) {
  return (
    <div>
      {/* Primary content is rendered immediately -- SEO safe */}
      <h1>Pricing Plans</h1>
      <div className="plans-grid">
        {plans.map((plan) => (
          <PlanCard key={plan.id} plan={plan} />
        ))}
      </div>

      {/* Interactive widget is lazy loaded -- OK because it is supplementary */}
      <Suspense fallback={<div>Loading calculator...</div>}>
        <InteractivePricingCalculator plans={plans} />
      </Suspense>
    </div>
  );
}
```

### Intersection Observer Pattern (SEO Warning)

```javascript
// components/LazySection.jsx
import { useRef, useState, useEffect } from 'react';

export function LazySection({ children, fallback, rootMargin = '200px' }) {
  const ref = useRef(null);
  const [isVisible, setIsVisible] = useState(false);

  useEffect(() => {
    const observer = new IntersectionObserver(
      ([entry]) => {
        if (entry.isIntersecting) {
          setIsVisible(true);
          observer.disconnect();
        }
      },
      { rootMargin }
    );

    if (ref.current) observer.observe(ref.current);
    return () => observer.disconnect();
  }, [rootMargin]);

  return (
    <div ref={ref}>
      {isVisible ? children : fallback}
    </div>
  );
}

// WARNING: Do NOT use this for primary SEO content.
// Googlebot does NOT scroll, so Intersection Observer will never trigger.
// Only use for supplementary interactive elements.
```

---

## 10. Single Page App (SPA) SEO Challenges

SPAs present the most significant SEO challenges. Here is a detailed breakdown of every issue and its solution.

### Challenge 1: Empty Initial HTML

**Problem:** The server returns a near-empty HTML shell. All content is injected by JavaScript.

```html
<!-- What Google sees on initial crawl (Phase 1): -->
<!DOCTYPE html>
<html>
  <head>
    <title>App</title>
  </head>
  <body>
    <div id="root"></div>
    <script src="/bundle.js"></script>
  </body>
</html>
<!-- No content, no headings, no links, no meta tags -->
```

**Solution:** Migrate to SSR or SSG for public-facing pages. If migration is not possible, implement dynamic rendering.

### Challenge 2: Client-Side Routing

**Problem:** Navigation happens via `history.pushState` without full page loads. Google may not discover all routes.

**Solution:** Ensure all routes are in the sitemap and have proper internal links in the HTML.

```javascript
// Ensure internal links use proper <a> tags, not onClick handlers

// WRONG
<div onClick={() => navigate('/features')}>Features</div>

// CORRECT
<a href="/features">Features</a>

// Also correct -- React Router renders a real <a> tag
<Link to="/features">Features</Link>
```

### Challenge 3: Hash-Based Routing

**Problem:** URLs like `/#/about` use the hash fragment, which Google ignores entirely.

**Solution:** Use HTML5 history-based routing (`/about` not `/#/about`).

```javascript
// WRONG -- Hash routing (invisible to Google)
import { HashRouter } from 'react-router-dom';
<HashRouter>
  <Route path="/about" component={About} />
</HashRouter>
// URL: https://yoursaas.com/#/about
// Google sees: https://yoursaas.com/ (ignores everything after #)

// CORRECT -- History routing
import { BrowserRouter } from 'react-router-dom';
<BrowserRouter>
  <Route path="/about" element={<About />} />
</BrowserRouter>
// URL: https://yoursaas.com/about
// Google sees: https://yoursaas.com/about (unique, indexable URL)
```

### Challenge 4: Dynamic Meta Tags Not in Initial HTML

**Problem:** Meta tags set via JavaScript (e.g., React Helmet) may not be in the initial HTML.

**Solution:** Use SSR to ensure meta tags are in the initial server response, or configure prerendering.

### Challenge 5: Link Discovery

**Problem:** Google discovers links from the initial HTML. If navigation links are rendered by JavaScript, they may be missed in Phase 1.

**Solution:** Include critical navigation in the server-rendered HTML, or use a comprehensive XML sitemap.

---

## 11. Hydration and SEO

Hydration is the process where client-side JavaScript attaches event listeners and state to server-rendered HTML. Mismatches between server and client output can cause SEO issues.

### Hydration Mismatch Problems

```javascript
// PROBLEM: Hydration mismatch -- different output on server vs client
function UserGreeting() {
  // window is undefined on the server
  const hour = new Date().getHours();
  const greeting = hour < 12 ? 'Good morning' : 'Good afternoon';

  return <h1>{greeting}, welcome to YourSaaS</h1>;
}
// Server renders: "Good morning, welcome to YourSaaS" (server timezone)
// Client renders: "Good afternoon, welcome to YourSaaS" (user timezone)
// React logs a hydration error and may re-render, causing layout shift
```

### Solutions for Hydration Issues

```javascript
// Solution 1: useEffect for client-only values
function UserGreeting() {
  const [greeting, setGreeting] = useState('Welcome');

  useEffect(() => {
    const hour = new Date().getHours();
    setGreeting(hour < 12 ? 'Good morning' : 'Good afternoon');
  }, []);

  return <h1>{greeting} to YourSaaS</h1>;
}
// Server renders: "Welcome to YourSaaS" (stable, SEO-friendly)
// Client updates: "Good afternoon to YourSaaS" (after hydration)
```

```typescript
// Solution 2: Next.js suppressHydrationWarning for non-critical mismatches
function LastUpdated({ date }: { date: string }) {
  return (
    <time dateTime={date} suppressHydrationWarning>
      {new Date(date).toLocaleDateString()}
    </time>
  );
}
```

```typescript
// Solution 3: Next.js dynamic import with ssr: false for client-only components
import dynamic from 'next/dynamic';

const LiveChat = dynamic(() => import('./LiveChat'), {
  ssr: false, // Never render on server, no hydration mismatch
  loading: () => <div>Chat loading...</div>,
});

export function Layout({ children }) {
  return (
    <main>
      {children}
      <LiveChat /> {/* Only renders on client */}
    </main>
  );
}
```

### Partial Hydration and React Server Components

React Server Components (RSC) in Next.js App Router enable a pattern where only interactive parts of the page are hydrated:

```typescript
// app/blog/[slug]/page.tsx -- Server Component (zero client JS)
import { CommentSection } from './CommentSection'; // Client Component

export default async function BlogPost({ params }) {
  const post = await getPost(params.slug);

  return (
    <article>
      {/* This content ships zero JavaScript to the client */}
      <h1>{post.title}</h1>
      <div dangerouslySetInnerHTML={{ __html: post.content }} />

      {/* Only this component sends JavaScript for interactivity */}
      <CommentSection postId={post.id} />
    </article>
  );
}
```

```typescript
// app/blog/[slug]/CommentSection.tsx
'use client'; // This directive marks it as a Client Component

import { useState } from 'react';

export function CommentSection({ postId }: { postId: string }) {
  const [comments, setComments] = useState([]);
  // Interactive comment functionality
  return <div>{/* comment UI */}</div>;
}
```

**SEO benefit:** The article content is pure HTML with zero JavaScript overhead. Only the interactive comment section is hydrated. This results in faster page loads, better Core Web Vitals, and clean HTML for crawlers.

---

## 12. Testing JavaScript Rendering

### 12.1 Google Search Console URL Inspection

The most authoritative way to test how Google sees your JavaScript pages:

1. Open Google Search Console for your property
2. Enter the URL in the inspection tool
3. Click "Test Live URL"
4. View the "Rendered HTML" tab to see the final DOM after JavaScript execution
5. Check the screenshot to see the visual rendering
6. Look for any resource loading errors

### 12.2 Google Rich Results Test

Use Google's Rich Results Test (https://search.google.com/test/rich-results) to:
- Verify structured data (JSON-LD) is correctly rendered
- See the rendered HTML of any public URL
- Identify JavaScript rendering issues

### 12.3 Programmatic Testing with Puppeteer

```javascript
// scripts/test-seo-rendering.mjs
import puppeteer from 'puppeteer';

const PAGES_TO_TEST = [
  { url: 'https://www.yoursaas.com/', expectedH1: 'Your Product Tagline' },
  { url: 'https://www.yoursaas.com/pricing', expectedH1: 'Pricing Plans' },
  { url: 'https://www.yoursaas.com/blog', expectedH1: 'Blog' },
];

async function testRendering() {
  const browser = await puppeteer.launch();
  const page = await browser.newPage();

  // Emulate Googlebot smartphone
  await page.setUserAgent(
    'Mozilla/5.0 (Linux; Android 6.0.1; Nexus 5X Build/MMB29P) ' +
    'AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Mobile Safari/537.36 ' +
    '(compatible; Googlebot/2.1; +http://www.google.com/bot.html)'
  );

  for (const testCase of PAGES_TO_TEST) {
    await page.goto(testCase.url, { waitUntil: 'networkidle0', timeout: 10000 });

    // Check H1
    const h1 = await page.$eval('h1', (el) => el.textContent).catch(() => null);
    console.log(`[${h1 === testCase.expectedH1 ? 'PASS' : 'FAIL'}] ${testCase.url}`);
    if (h1 !== testCase.expectedH1) {
      console.log(`  Expected H1: "${testCase.expectedH1}"`);
      console.log(`  Actual H1:   "${h1}"`);
    }

    // Check meta description
    const description = await page
      .$eval('meta[name="description"]', (el) => el.getAttribute('content'))
      .catch(() => null);
    console.log(`  Meta description: ${description ? 'Present' : 'MISSING'}`);

    // Check canonical
    const canonical = await page
      .$eval('link[rel="canonical"]', (el) => el.getAttribute('href'))
      .catch(() => null);
    console.log(`  Canonical: ${canonical || 'MISSING'}`);

    // Check JSON-LD
    const jsonLd = await page
      .$$eval('script[type="application/ld+json"]', (scripts) =>
        scripts.map((s) => JSON.parse(s.textContent))
      )
      .catch(() => []);
    console.log(`  JSON-LD schemas: ${jsonLd.length} found`);

    // Check for noindex
    const robotsMeta = await page
      .$eval('meta[name="robots"]', (el) => el.getAttribute('content'))
      .catch(() => null);
    if (robotsMeta && robotsMeta.includes('noindex')) {
      console.log(`  WARNING: Page has noindex directive!`);
    }

    // Check internal links
    const links = await page.$$eval('a[href]', (anchors) =>
      anchors
        .map((a) => a.getAttribute('href'))
        .filter((href) => href && href.startsWith('/'))
    );
    console.log(`  Internal links found: ${links.length}`);
  }

  await browser.close();
}

testRendering();
```

### 12.4 Playwright Testing for SEO

```typescript
// tests/seo.spec.ts
import { test, expect } from '@playwright/test';

test.describe('SEO Critical Checks', () => {
  test('homepage has correct meta tags', async ({ page }) => {
    await page.goto('/');

    // Title
    await expect(page).toHaveTitle(/YourSaaS/);

    // Meta description
    const description = page.locator('meta[name="description"]');
    await expect(description).toHaveAttribute('content', /.{50,160}/);

    // Canonical
    const canonical = page.locator('link[rel="canonical"]');
    await expect(canonical).toHaveAttribute('href', 'https://www.yoursaas.com');

    // OG tags
    await expect(page.locator('meta[property="og:title"]')).toHaveAttribute('content', /.+/);
    await expect(page.locator('meta[property="og:description"]')).toHaveAttribute('content', /.+/);
    await expect(page.locator('meta[property="og:image"]')).toHaveAttribute('content', /^https?:\/\//);

    // H1
    const h1 = page.locator('h1');
    await expect(h1).toHaveCount(1);
    await expect(h1).toBeVisible();
  });

  test('blog post has structured data', async ({ page }) => {
    await page.goto('/blog/sample-post');

    const jsonLdScripts = page.locator('script[type="application/ld+json"]');
    const count = await jsonLdScripts.count();
    expect(count).toBeGreaterThan(0);

    const jsonLdContent = await jsonLdScripts.first().textContent();
    const data = JSON.parse(jsonLdContent!);
    expect(data['@type']).toBe('Article');
    expect(data.headline).toBeTruthy();
    expect(data.datePublished).toBeTruthy();
  });

  test('no page returns noindex unintentionally', async ({ page }) => {
    const publicPages = ['/', '/pricing', '/features', '/blog', '/about'];

    for (const url of publicPages) {
      await page.goto(url);
      const robotsMeta = await page
        .locator('meta[name="robots"]')
        .getAttribute('content')
        .catch(() => '');

      expect(robotsMeta).not.toContain('noindex');
    }
  });

  test('internal links use proper anchor tags', async ({ page }) => {
    await page.goto('/');

    // Verify navigation uses <a> tags, not JS-only handlers
    const navLinks = page.locator('nav a[href]');
    const count = await navLinks.count();
    expect(count).toBeGreaterThan(3);

    for (let i = 0; i < count; i++) {
      const href = await navLinks.nth(i).getAttribute('href');
      expect(href).toBeTruthy();
      expect(href).not.toBe('#');
      expect(href).not.toContain('javascript:');
    }
  });
});
```

### 12.5 Lighthouse CI for Automated SEO Audits

```javascript
// lighthouserc.js
module.exports = {
  ci: {
    collect: {
      url: [
        'http://localhost:3000/',
        'http://localhost:3000/pricing',
        'http://localhost:3000/features',
        'http://localhost:3000/blog',
      ],
      numberOfRuns: 3,
    },
    assert: {
      assertions: {
        'categories:seo': ['error', { minScore: 0.9 }],
        'categories:performance': ['warn', { minScore: 0.8 }],
        'categories:accessibility': ['warn', { minScore: 0.9 }],
        'meta-description': 'error',
        'document-title': 'error',
        'http-status-code': 'error',
        'link-text': 'warn',
        'crawlable-anchors': 'error',
        'is-crawlable': 'error',
        'robots-txt': 'warn',
        'hreflang': 'warn',
        'canonical': 'error',
        'structured-data': 'warn',
      },
    },
    upload: {
      target: 'temporary-public-storage',
    },
  },
};
```

### 12.6 Quick Command-Line Checks

```bash
# Fetch the raw HTML (what Google sees in Phase 1) using curl
curl -s https://www.yoursaas.com/ | grep -i '<title>'
curl -s https://www.yoursaas.com/ | grep -i 'meta name="description"'
curl -s https://www.yoursaas.com/ | grep -i 'application/ld+json'
curl -s https://www.yoursaas.com/ | grep -c '<a href'

# Check HTTP status and redirects
curl -I -L https://www.yoursaas.com/old-page

# Validate robots.txt
curl https://www.yoursaas.com/robots.txt

# Fetch and validate sitemap
curl https://www.yoursaas.com/sitemap.xml | xmllint --noout -
```

---

## 13. Implementation Checklist

### Pre-Launch SEO Audit for JavaScript SaaS Sites

**Rendering Strategy**
- [ ] Public marketing pages use SSG or ISR (not CSR)
- [ ] Blog and content pages are statically generated
- [ ] Authenticated app routes are excluded from indexing
- [ ] API data required for rendering does not need authentication

**Meta Tags and HTML**
- [ ] Every public page has a unique `<title>` tag (50-60 characters)
- [ ] Every public page has a unique `<meta name="description">` (120-160 characters)
- [ ] Every public page has a canonical URL
- [ ] Open Graph tags are present on all pages
- [ ] Twitter Card tags are present on all pages
- [ ] Only one `<h1>` per page
- [ ] Meta tags are present in the initial HTML (not only after JS execution)

**Structured Data**
- [ ] Organization schema on the homepage
- [ ] Article schema on blog posts
- [ ] SoftwareApplication schema on product pages
- [ ] FAQPage schema where applicable
- [ ] BreadcrumbList schema for navigation
- [ ] JSON-LD is in the initial HTML response

**Technical**
- [ ] XML sitemap includes all public URLs
- [ ] robots.txt correctly allows/disallows appropriate paths
- [ ] No hash-based routing on public pages
- [ ] Internal links use `<a href>` tags (not JS-only navigation)
- [ ] 301/308 redirects are server-side (not JavaScript redirects)
- [ ] No `noindex` on pages that should be indexed
- [ ] Images use `alt` attributes with descriptive text
- [ ] Above-the-fold images use `priority` / `eager` loading
- [ ] Below-the-fold images use `loading="lazy"`
- [ ] No critical content hidden behind click/scroll interactions

**Performance (Core Web Vitals)**
- [ ] LCP (Largest Contentful Paint) < 2.5 seconds
- [ ] FID/INP (Interaction to Next Paint) < 200ms
- [ ] CLS (Cumulative Layout Shift) < 0.1
- [ ] JavaScript bundle is code-split by route
- [ ] Fonts use `font-display: swap` or `optional`
- [ ] Third-party scripts loaded with `async` or `defer`

**Hydration**
- [ ] No hydration mismatches between server and client rendering
- [ ] Date/time formatting is consistent (use UTC on server)
- [ ] User-specific content deferred to `useEffect` / `onMounted`
- [ ] Client-only components properly marked (`'use client'`, `ssr: false`)

**Testing**
- [ ] Google Search Console URL Inspection shows correct rendered HTML
- [ ] Lighthouse SEO score is 90+
- [ ] Automated Playwright/Puppeteer SEO tests in CI pipeline
- [ ] All structured data validates in Google Rich Results Test
- [ ] Mobile rendering verified (Google uses mobile-first indexing)

---

## Summary: Framework Decision Matrix for SaaS SEO

| Use Case | Recommended Framework | Rendering Strategy |
|----------|----------------------|-------------------|
| Marketing website + blog | Next.js (App Router) | SSG + ISR |
| Documentation site | Next.js or Nuxt 3 | SSG |
| SaaS landing pages | Next.js or Nuxt 3 | SSG |
| Pricing / feature pages | Next.js or Nuxt 3 | ISR |
| User-generated content | Next.js or Nuxt 3 | SSR |
| Authenticated dashboard | React SPA or any framework | CSR (noindex) |
| Legacy SPA needing SEO | Any + Dynamic Rendering | CSR + Prerender |
| Enterprise with Angular | Angular Universal | SSR |

**The golden rule:** If a page needs to rank in search engines, its critical content must be in the initial HTML response delivered by the server. Never rely on client-side JavaScript for SEO-critical content on public-facing pages.
