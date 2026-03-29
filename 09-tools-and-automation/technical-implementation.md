# Technical SEO Implementation

> Code snippets, automation scripts, and implementation recipes.


---

# Technical SEO Implementation for SaaS Developers

A comprehensive, code-heavy guide covering SEO implementation across React/Next.js, Vue/Nuxt, WordPress, headless CMS architectures, and API-driven content systems. Every section includes production-ready code you can adapt for your SaaS application.

---

## Table of Contents

1. [SEO for React and Next.js Applications](#1-seo-for-react-and-nextjs-applications)
2. [SEO for Vue and Nuxt Applications](#2-seo-for-vue-and-nuxt-applications)
3. [WordPress SEO Setup](#3-wordpress-seo-setup)
4. [Headless CMS SEO](#4-headless-cms-seo)
5. [API-Driven SEO](#5-api-driven-seo)
6. [Server-Side Rendering Implementation](#6-server-side-rendering-implementation)
7. [Meta Tag Management in SPAs](#7-meta-tag-management-in-spas)
8. [Dynamic Sitemap Generation](#8-dynamic-sitemap-generation)
9. [Structured Data Implementation](#9-structured-data-implementation)
10. [Redirect Management](#10-redirect-management)
11. [404 Handling and Error Pages](#11-404-handling-and-error-pages)
12. [Pagination Implementation](#12-pagination-implementation)
13. [Infinite Scroll SEO](#13-infinite-scroll-seo)
14. [Image Optimization Pipeline](#14-image-optimization-pipeline)
15. [CDN Configuration for SEO](#15-cdn-configuration-for-seo)

---

## 1. SEO for React and Next.js Applications

### 1.1 Next.js App Router Metadata API

Next.js (App Router) provides first-class metadata support through static exports and the dynamic `generateMetadata` function. Metadata is only supported in Server Components.

**Static Metadata in Layouts and Pages:**

```typescript
// app/layout.tsx
import type { Metadata } from 'next'

export const metadata: Metadata = {
  metadataBase: new URL('https://yoursaas.com'),
  title: {
    default: 'YourSaaS - Project Management for Teams',
    template: '%s | YourSaaS',
  },
  description: 'Streamline your team workflow with AI-powered project management.',
  keywords: ['project management', 'team collaboration', 'SaaS', 'productivity'],
  authors: [{ name: 'YourSaaS Team' }],
  creator: 'YourSaaS',
  publisher: 'YourSaaS Inc.',
  openGraph: {
    type: 'website',
    locale: 'en_US',
    url: 'https://yoursaas.com',
    siteName: 'YourSaaS',
    title: 'YourSaaS - Project Management for Teams',
    description: 'Streamline your team workflow with AI-powered project management.',
    images: [
      {
        url: '/og-default.png',
        width: 1200,
        height: 630,
        alt: 'YourSaaS Platform Overview',
      },
    ],
  },
  twitter: {
    card: 'summary_large_image',
    site: '@yoursaas',
    creator: '@yoursaas',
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
    canonical: 'https://yoursaas.com',
    languages: {
      'en-US': 'https://yoursaas.com',
      'es-ES': 'https://es.yoursaas.com',
      'de-DE': 'https://de.yoursaas.com',
    },
  },
  verification: {
    google: 'your-google-verification-code',
    yandex: 'your-yandex-verification-code',
  },
}

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="en">
      <body>{children}</body>
    </html>
  )
}
```

**Dynamic Metadata with `generateMetadata`:**

```typescript
// app/blog/[slug]/page.tsx
import type { Metadata, ResolvingMetadata } from 'next'
import { cache } from 'react'
import { db } from '@/lib/db'
import { notFound } from 'next/navigation'

// Memoize the data fetch so metadata and page share one request
const getPost = cache(async (slug: string) => {
  const post = await db.query.posts.findFirst({
    where: (posts, { eq }) => eq(posts.slug, slug),
    with: { author: true, category: true },
  })
  return post
})

type Props = {
  params: Promise<{ slug: string }>
}

export async function generateMetadata(
  { params }: Props,
  parent: ResolvingMetadata
): Promise<Metadata> {
  const { slug } = await params
  const post = await getPost(slug)

  if (!post) return {}

  const previousImages = (await parent).openGraph?.images || []

  return {
    title: post.title,
    description: post.excerpt,
    authors: [{ name: post.author.name }],
    openGraph: {
      title: post.title,
      description: post.excerpt,
      type: 'article',
      publishedTime: post.publishedAt.toISOString(),
      modifiedTime: post.updatedAt.toISOString(),
      authors: [post.author.name],
      tags: post.tags,
      images: [
        {
          url: post.coverImage,
          width: 1200,
          height: 630,
          alt: post.title,
        },
        ...previousImages,
      ],
    },
    alternates: {
      canonical: `https://yoursaas.com/blog/${slug}`,
    },
  }
}

export default async function BlogPost({ params }: Props) {
  const { slug } = await params
  const post = await getPost(slug)
  if (!post) notFound()

  return (
    <article>
      <h1>{post.title}</h1>
      <div dangerouslySetInnerHTML={{ __html: post.content }} />
    </article>
  )
}
```

### 1.2 Dynamic OG Image Generation

```typescript
// app/blog/[slug]/opengraph-image.tsx
import { ImageResponse } from 'next/og'
import { getPost } from '@/lib/data'

export const runtime = 'edge'
export const alt = 'Blog Post Cover'
export const size = { width: 1200, height: 630 }
export const contentType = 'image/png'

export default async function OGImage({ params }: { params: { slug: string } }) {
  const post = await getPost(params.slug)

  const interBold = fetch(
    new URL('../../fonts/Inter-Bold.ttf', import.meta.url)
  ).then((res) => res.arrayBuffer())

  return new ImageResponse(
    (
      <div
        style={{
          height: '100%',
          width: '100%',
          display: 'flex',
          flexDirection: 'column',
          alignItems: 'flex-start',
          justifyContent: 'flex-end',
          backgroundImage: `url(${post?.coverImage})`,
          backgroundSize: 'cover',
          padding: '60px',
        }}
      >
        <div
          style={{
            display: 'flex',
            flexDirection: 'column',
            backgroundColor: 'rgba(0, 0, 0, 0.7)',
            borderRadius: '16px',
            padding: '30px 40px',
            maxWidth: '80%',
          }}
        >
          <div style={{ color: '#3b82f6', fontSize: 24, marginBottom: 12 }}>
            {post?.category?.name}
          </div>
          <div style={{ color: 'white', fontSize: 48, fontFamily: 'Inter', lineHeight: 1.2 }}>
            {post?.title}
          </div>
          <div style={{ color: '#9ca3af', fontSize: 20, marginTop: 16 }}>
            {post?.author?.name} &middot; {new Date(post?.publishedAt).toLocaleDateString()}
          </div>
        </div>
      </div>
    ),
    {
      ...size,
      fonts: [{ name: 'Inter', data: await interBold, style: 'normal', weight: 700 }],
    }
  )
}
```

### 1.3 robots.txt and Sitemap File Conventions

```typescript
// app/robots.ts
import type { MetadataRoute } from 'next'

export default function robots(): MetadataRoute.Robots {
  return {
    rules: [
      {
        userAgent: '*',
        allow: '/',
        disallow: ['/api/', '/dashboard/', '/admin/', '/onboarding/'],
      },
      {
        userAgent: 'GPTBot',
        disallow: ['/'],
      },
    ],
    sitemap: 'https://yoursaas.com/sitemap.xml',
  }
}
```

### 1.4 React Helmet for Client-Side React (Non-Next.js)

For traditional React SPAs or React Router applications:

```typescript
// src/components/SEOHead.tsx
import { Helmet } from 'react-helmet-async'

interface SEOProps {
  title: string
  description: string
  canonical?: string
  ogImage?: string
  ogType?: string
  article?: {
    publishedTime: string
    modifiedTime: string
    author: string
    tags: string[]
  }
  noindex?: boolean
}

export function SEOHead({
  title,
  description,
  canonical,
  ogImage = '/default-og.png',
  ogType = 'website',
  article,
  noindex = false,
}: SEOProps) {
  const siteUrl = 'https://yoursaas.com'
  const fullTitle = `${title} | YourSaaS`
  const fullCanonical = canonical ? `${siteUrl}${canonical}` : undefined

  return (
    <Helmet>
      <title>{fullTitle}</title>
      <meta name="description" content={description} />
      {noindex && <meta name="robots" content="noindex, nofollow" />}
      {fullCanonical && <link rel="canonical" href={fullCanonical} />}

      {/* Open Graph */}
      <meta property="og:type" content={ogType} />
      <meta property="og:title" content={fullTitle} />
      <meta property="og:description" content={description} />
      <meta property="og:image" content={`${siteUrl}${ogImage}`} />
      <meta property="og:image:width" content="1200" />
      <meta property="og:image:height" content="630" />
      {fullCanonical && <meta property="og:url" content={fullCanonical} />}
      <meta property="og:site_name" content="YourSaaS" />

      {/* Article-specific */}
      {article && (
        <>
          <meta property="article:published_time" content={article.publishedTime} />
          <meta property="article:modified_time" content={article.modifiedTime} />
          <meta property="article:author" content={article.author} />
          {article.tags.map((tag) => (
            <meta key={tag} property="article:tag" content={tag} />
          ))}
        </>
      )}

      {/* Twitter */}
      <meta name="twitter:card" content="summary_large_image" />
      <meta name="twitter:title" content={fullTitle} />
      <meta name="twitter:description" content={description} />
      <meta name="twitter:image" content={`${siteUrl}${ogImage}`} />

      {/* JSON-LD */}
      <script type="application/ld+json">
        {JSON.stringify({
          '@context': 'https://schema.org',
          '@type': ogType === 'article' ? 'Article' : 'WebPage',
          name: title,
          description,
          url: fullCanonical,
          ...(article && {
            datePublished: article.publishedTime,
            dateModified: article.modifiedTime,
            author: { '@type': 'Person', name: article.author },
          }),
        })}
      </script>
    </Helmet>
  )
}
```

**App setup with HelmetProvider:**

```typescript
// src/App.tsx
import { HelmetProvider } from 'react-helmet-async'
import { BrowserRouter } from 'react-router-dom'

export default function App() {
  return (
    <HelmetProvider>
      <BrowserRouter>
        {/* routes */}
      </BrowserRouter>
    </HelmetProvider>
  )
}
```

---

## 2. SEO for Vue and Nuxt Applications

### 2.1 Nuxt 3 SEO Configuration

**Global SEO defaults in nuxt.config.ts:**

```typescript
// nuxt.config.ts
export default defineNuxtConfig({
  app: {
    head: {
      charset: 'utf-8',
      viewport: 'width=device-width, initial-scale=1',
      htmlAttrs: { lang: 'en' },
      titleTemplate: '%s | YourSaaS',
      link: [
        { rel: 'icon', type: 'image/x-icon', href: '/favicon.ico' },
        { rel: 'apple-touch-icon', sizes: '180x180', href: '/apple-touch-icon.png' },
      ],
      meta: [
        { name: 'theme-color', content: '#3b82f6' },
        { name: 'format-detection', content: 'telephone=no' },
      ],
    },
  },

  site: {
    url: 'https://yoursaas.com',
    name: 'YourSaaS',
  },

  modules: [
    '@nuxtjs/sitemap',
    '@nuxtjs/robots',
    'nuxt-schema-org',
    'nuxt-og-image',
  ],

  sitemap: {
    sources: ['/api/__sitemap__/urls'],
    exclude: ['/dashboard/**', '/admin/**', '/onboarding/**'],
  },

  robots: {
    groups: [
      {
        userAgent: '*',
        allow: '/',
        disallow: ['/dashboard/', '/admin/', '/api/'],
      },
      {
        userAgent: 'GPTBot',
        disallow: '/',
      },
    ],
  },

  ogImage: {
    defaults: {
      width: 1200,
      height: 630,
      component: 'OgImageDefault',
    },
  },
})
```

### 2.2 Page-Level SEO with Composables

```vue
<!-- pages/blog/[slug].vue -->
<script setup lang="ts">
const route = useRoute()
const { data: post } = await useFetch(`/api/posts/${route.params.slug}`)

if (!post.value) {
  throw createError({ statusCode: 404, message: 'Post not found' })
}

// Type-safe meta tags with useSeoMeta
useSeoMeta({
  title: () => post.value?.title,
  description: () => post.value?.excerpt,
  ogTitle: () => post.value?.title,
  ogDescription: () => post.value?.excerpt,
  ogImage: () => post.value?.coverImage,
  ogType: 'article',
  ogUrl: () => `https://yoursaas.com/blog/${route.params.slug}`,
  articlePublishedTime: () => post.value?.publishedAt,
  articleModifiedTime: () => post.value?.updatedAt,
  articleAuthor: () => [post.value?.author?.name],
  articleTag: () => post.value?.tags,
  twitterCard: 'summary_large_image',
  twitterTitle: () => post.value?.title,
  twitterDescription: () => post.value?.excerpt,
  twitterImage: () => post.value?.coverImage,
})

// Additional head elements with useHead
useHead({
  link: [
    {
      rel: 'canonical',
      href: `https://yoursaas.com/blog/${route.params.slug}`,
    },
  ],
})

// Structured data with nuxt-schema-org
useSchemaOrg([
  defineArticle({
    headline: post.value?.title,
    description: post.value?.excerpt,
    image: post.value?.coverImage,
    datePublished: post.value?.publishedAt,
    dateModified: post.value?.updatedAt,
    author: {
      name: post.value?.author?.name,
      url: post.value?.author?.profileUrl,
    },
  }),
])
</script>

<template>
  <article v-if="post">
    <h1>{{ post.title }}</h1>
    <time :datetime="post.publishedAt">
      {{ new Date(post.publishedAt).toLocaleDateString() }}
    </time>
    <div v-html="post.content" />
  </article>
</template>
```

### 2.3 Vue Router Meta for Plain Vue Apps

```typescript
// src/router/index.ts
import { createRouter, createWebHistory } from 'vue-router'

const router = createRouter({
  history: createWebHistory(),
  routes: [
    {
      path: '/',
      component: () => import('@/views/Home.vue'),
      meta: {
        title: 'Home',
        description: 'AI-powered project management for modern teams.',
        ogImage: '/og-home.png',
      },
    },
    {
      path: '/pricing',
      component: () => import('@/views/Pricing.vue'),
      meta: {
        title: 'Pricing',
        description: 'Simple, transparent pricing for teams of all sizes.',
        ogImage: '/og-pricing.png',
      },
    },
  ],
})

// Update document head on every navigation
router.afterEach((to) => {
  const meta = to.meta
  const baseTitle = 'YourSaaS'

  document.title = meta.title ? `${meta.title} | ${baseTitle}` : baseTitle

  const setMeta = (name: string, content: string | undefined) => {
    if (!content) return
    let el = document.querySelector(`meta[property="${name}"], meta[name="${name}"]`)
    if (!el) {
      el = document.createElement('meta')
      el.setAttribute(name.startsWith('og:') ? 'property' : 'name', name)
      document.head.appendChild(el)
    }
    el.setAttribute('content', content)
  }

  setMeta('description', meta.description as string)
  setMeta('og:title', `${meta.title} | ${baseTitle}`)
  setMeta('og:description', meta.description as string)
  setMeta('og:image', meta.ogImage as string)

  // Update canonical
  let canonical = document.querySelector('link[rel="canonical"]')
  if (!canonical) {
    canonical = document.createElement('link')
    canonical.setAttribute('rel', 'canonical')
    document.head.appendChild(canonical)
  }
  canonical.setAttribute('href', `https://yoursaas.com${to.path}`)
})

export default router
```

---

## 3. WordPress SEO Setup

### 3.1 Theme-Level SEO Functions

```php
<?php
// functions.php - Theme SEO configuration

// Remove WordPress default meta generator tag
remove_action('wp_head', 'wp_generator');

// Add comprehensive SEO meta tags
function saas_seo_meta_tags() {
    global $post;

    $site_name = get_bloginfo('name');
    $site_url = home_url('/');

    // Defaults
    $title = get_bloginfo('name') . ' - ' . get_bloginfo('description');
    $description = get_bloginfo('description');
    $canonical = $site_url;
    $og_type = 'website';
    $og_image = get_template_directory_uri() . '/assets/images/og-default.png';

    if (is_single() || is_page()) {
        $title = get_the_title() . ' | ' . $site_name;
        $description = has_excerpt($post->ID)
            ? wp_strip_all_tags(get_the_excerpt($post->ID))
            : wp_trim_words(wp_strip_all_tags($post->post_content), 30);
        $canonical = get_permalink($post->ID);
        $og_type = is_single() ? 'article' : 'website';

        if (has_post_thumbnail($post->ID)) {
            $og_image = get_the_post_thumbnail_url($post->ID, 'large');
        }
    } elseif (is_category() || is_tag() || is_tax()) {
        $term = get_queried_object();
        $title = $term->name . ' | ' . $site_name;
        $description = $term->description ?: "Browse {$term->name} articles on {$site_name}";
        $canonical = get_term_link($term);
    } elseif (is_archive()) {
        $title = get_the_archive_title() . ' | ' . $site_name;
        $canonical = get_post_type_archive_link(get_post_type());
    }

    $description = mb_substr($description, 0, 160);
    ?>

    <meta name="description" content="<?php echo esc_attr($description); ?>">
    <link rel="canonical" href="<?php echo esc_url($canonical); ?>">

    <!-- Open Graph -->
    <meta property="og:type" content="<?php echo esc_attr($og_type); ?>">
    <meta property="og:title" content="<?php echo esc_attr($title); ?>">
    <meta property="og:description" content="<?php echo esc_attr($description); ?>">
    <meta property="og:url" content="<?php echo esc_url($canonical); ?>">
    <meta property="og:site_name" content="<?php echo esc_attr($site_name); ?>">
    <meta property="og:image" content="<?php echo esc_url($og_image); ?>">
    <meta property="og:image:width" content="1200">
    <meta property="og:image:height" content="630">

    <?php if (is_single()): ?>
    <meta property="article:published_time" content="<?php echo get_the_date('c'); ?>">
    <meta property="article:modified_time" content="<?php echo get_the_modified_date('c'); ?>">
    <meta property="article:author" content="<?php echo get_the_author_meta('display_name'); ?>">
    <?php
        $tags = get_the_tags();
        if ($tags) {
            foreach ($tags as $tag) {
                echo '<meta property="article:tag" content="' . esc_attr($tag->name) . '">' . "\n";
            }
        }
    endif; ?>

    <!-- Twitter Card -->
    <meta name="twitter:card" content="summary_large_image">
    <meta name="twitter:title" content="<?php echo esc_attr($title); ?>">
    <meta name="twitter:description" content="<?php echo esc_attr($description); ?>">
    <meta name="twitter:image" content="<?php echo esc_url($og_image); ?>">

    <?php
}
add_action('wp_head', 'saas_seo_meta_tags', 1);

// JSON-LD Structured Data
function saas_structured_data() {
    global $post;

    // Organization schema on every page
    $org_schema = [
        '@context' => 'https://schema.org',
        '@type' => 'Organization',
        'name' => get_bloginfo('name'),
        'url' => home_url('/'),
        'logo' => get_template_directory_uri() . '/assets/images/logo.png',
        'sameAs' => [
            'https://twitter.com/yoursaas',
            'https://linkedin.com/company/yoursaas',
            'https://github.com/yoursaas',
        ],
    ];

    echo '<script type="application/ld+json">' . wp_json_encode($org_schema) . '</script>' . "\n";

    // Article schema for blog posts
    if (is_single()) {
        $article_schema = [
            '@context' => 'https://schema.org',
            '@type' => 'Article',
            'headline' => get_the_title(),
            'description' => has_excerpt() ? wp_strip_all_tags(get_the_excerpt()) : '',
            'image' => get_the_post_thumbnail_url($post->ID, 'large'),
            'datePublished' => get_the_date('c'),
            'dateModified' => get_the_modified_date('c'),
            'author' => [
                '@type' => 'Person',
                'name' => get_the_author(),
            ],
            'publisher' => [
                '@type' => 'Organization',
                'name' => get_bloginfo('name'),
                'logo' => [
                    '@type' => 'ImageObject',
                    'url' => get_template_directory_uri() . '/assets/images/logo.png',
                ],
            ],
            'mainEntityOfPage' => [
                '@type' => 'WebPage',
                '@id' => get_permalink(),
            ],
        ];

        echo '<script type="application/ld+json">' . wp_json_encode($article_schema) . '</script>' . "\n";
    }
}
add_action('wp_head', 'saas_structured_data', 2);

// Custom rewrite rules for clean URLs
function saas_rewrite_rules() {
    add_rewrite_rule(
        '^docs/([^/]+)/?$',
        'index.php?post_type=documentation&name=$matches[1]',
        'top'
    );
    add_rewrite_rule(
        '^changelog/page/([0-9]+)/?$',
        'index.php?post_type=changelog&paged=$matches[1]',
        'top'
    );
}
add_action('init', 'saas_rewrite_rules');
```

### 3.2 WordPress XML Sitemap Customization

```php
<?php
// Customize the built-in WordPress sitemap (WP 5.5+)
function saas_customize_sitemap($args, $post_type) {
    // Exclude private post types from sitemap
    if (in_array($post_type, ['internal_notes', 'draft_docs'])) {
        $args = false;
    }
    return $args;
}
add_filter('wp_sitemaps_post_types_query_args', 'saas_customize_sitemap', 10, 2);

// Add lastmod to sitemap entries
function saas_sitemap_entry($entry, $post_type, $post) {
    $entry['lastmod'] = $post->post_modified_gmt . '+00:00';
    return $entry;
}
add_filter('wp_sitemaps_posts_entry', 'saas_sitemap_entry', 10, 3);

// Remove author and taxonomy sitemaps if not needed
add_filter('wp_sitemaps_add_provider', function($provider, $name) {
    if ($name === 'users') return false;
    return $provider;
}, 10, 2);
```

---

## 4. Headless CMS SEO

### 4.1 Next.js with Contentful

```typescript
// lib/contentful.ts
import { createClient, Entry } from 'contentful'

const client = createClient({
  space: process.env.CONTENTFUL_SPACE_ID!,
  accessToken: process.env.CONTENTFUL_ACCESS_TOKEN!,
})

export interface BlogPostFields {
  title: string
  slug: string
  excerpt: string
  body: any
  coverImage: { fields: { file: { url: string } } }
  author: { fields: { name: string; bio: string; avatar: any } }
  category: { fields: { name: string; slug: string } }
  tags: string[]
  publishedDate: string
  seoTitle?: string
  seoDescription?: string
  seoImage?: { fields: { file: { url: string } } }
}

export async function getPost(slug: string) {
  const entries = await client.getEntries<BlogPostFields>({
    content_type: 'blogPost',
    'fields.slug': slug,
    limit: 1,
    include: 3,
  })
  return entries.items[0] || null
}

export async function getAllPostSlugs(): Promise<string[]> {
  const entries = await client.getEntries<BlogPostFields>({
    content_type: 'blogPost',
    select: ['fields.slug'],
    limit: 1000,
    order: ['-fields.publishedDate'],
  })
  return entries.items.map((item) => item.fields.slug)
}
```

```typescript
// app/blog/[slug]/page.tsx
import { getPost, getAllPostSlugs } from '@/lib/contentful'
import { Metadata } from 'next'
import { notFound } from 'next/navigation'

export async function generateStaticParams() {
  const slugs = await getAllPostSlugs()
  return slugs.map((slug) => ({ slug }))
}

export async function generateMetadata(
  { params }: { params: Promise<{ slug: string }> }
): Promise<Metadata> {
  const { slug } = await params
  const post = await getPost(slug)
  if (!post) return {}

  const { fields } = post
  const ogImage = fields.seoImage?.fields.file.url
    || fields.coverImage?.fields.file.url

  return {
    title: fields.seoTitle || fields.title,
    description: fields.seoDescription || fields.excerpt,
    openGraph: {
      title: fields.seoTitle || fields.title,
      description: fields.seoDescription || fields.excerpt,
      type: 'article',
      publishedTime: fields.publishedDate,
      images: ogImage ? [`https:${ogImage}?w=1200&h=630&fit=fill`] : [],
    },
    alternates: {
      canonical: `https://yoursaas.com/blog/${slug}`,
    },
  }
}

export default async function BlogPostPage(
  { params }: { params: Promise<{ slug: string }> }
) {
  const { slug } = await params
  const post = await getPost(slug)
  if (!post) notFound()

  // render post...
}
```

### 4.2 Strapi Headless CMS SEO Component

```typescript
// lib/strapi.ts
const STRAPI_URL = process.env.STRAPI_URL || 'http://localhost:1337'

interface StrapiSEO {
  metaTitle: string
  metaDescription: string
  shareImage?: { url: string }
  canonicalURL?: string
  metaRobots?: string
  structuredData?: Record<string, any>
  keywords?: string
}

interface StrapiArticle {
  id: number
  title: string
  slug: string
  content: string
  seo: StrapiSEO
  publishedAt: string
  updatedAt: string
  author: { name: string }
  cover: { url: string; alternativeText: string }
}

export async function getArticle(slug: string): Promise<StrapiArticle | null> {
  const res = await fetch(
    `${STRAPI_URL}/api/articles?filters[slug][$eq]=${slug}&populate=*`,
    {
      headers: { Authorization: `Bearer ${process.env.STRAPI_TOKEN}` },
      next: { revalidate: 60 },
    }
  )
  const json = await res.json()
  return json.data?.[0] || null
}

// Reusable SEO component for Strapi data
export function buildMetadataFromStrapi(
  article: StrapiArticle,
  basePath: string
): Metadata {
  const seo = article.seo
  return {
    title: seo?.metaTitle || article.title,
    description: seo?.metaDescription,
    keywords: seo?.keywords,
    robots: seo?.metaRobots || 'index, follow',
    openGraph: {
      title: seo?.metaTitle || article.title,
      description: seo?.metaDescription,
      images: seo?.shareImage
        ? [`${STRAPI_URL}${seo.shareImage.url}`]
        : article.cover
        ? [`${STRAPI_URL}${article.cover.url}`]
        : [],
      type: 'article',
      publishedTime: article.publishedAt,
      modifiedTime: article.updatedAt,
    },
    alternates: {
      canonical: seo?.canonicalURL || `https://yoursaas.com${basePath}/${article.slug}`,
    },
  }
}
```

---

## 5. API-Driven SEO

### 5.1 SEO Metadata API Endpoint

```typescript
// app/api/seo/[...path]/route.ts
import { NextRequest, NextResponse } from 'next/server'
import { db } from '@/lib/db'

interface SEOData {
  title: string
  description: string
  canonical: string
  ogImage: string
  structuredData: Record<string, any>
  robots: string
  hreflang: Record<string, string>
}

const seoDefaults: Partial<SEOData> = {
  robots: 'index, follow',
  ogImage: 'https://yoursaas.com/og-default.png',
}

export async function GET(
  request: NextRequest,
  { params }: { params: Promise<{ path: string[] }> }
) {
  const { path } = await params
  const fullPath = '/' + path.join('/')

  // Check for page-specific SEO overrides in database
  const seoOverride = await db.query.seoMetadata.findFirst({
    where: (seo, { eq }) => eq(seo.path, fullPath),
  })

  if (seoOverride) {
    return NextResponse.json({
      ...seoDefaults,
      ...seoOverride,
    })
  }

  // Dynamic route matching for content types
  const blogMatch = fullPath.match(/^\/blog\/([^/]+)$/)
  if (blogMatch) {
    const post = await db.query.posts.findFirst({
      where: (posts, { eq }) => eq(posts.slug, blogMatch[1]),
      with: { author: true },
    })

    if (post) {
      return NextResponse.json({
        title: `${post.title} | YourSaaS Blog`,
        description: post.excerpt,
        canonical: `https://yoursaas.com/blog/${post.slug}`,
        ogImage: post.coverImage || seoDefaults.ogImage,
        robots: post.draft ? 'noindex, nofollow' : 'index, follow',
        structuredData: {
          '@context': 'https://schema.org',
          '@type': 'BlogPosting',
          headline: post.title,
          datePublished: post.publishedAt,
          dateModified: post.updatedAt,
          author: { '@type': 'Person', name: post.author.name },
        },
        hreflang: {},
      } satisfies SEOData)
    }
  }

  // Fallback
  return NextResponse.json({
    ...seoDefaults,
    title: 'YourSaaS',
    description: 'AI-powered project management for modern teams.',
    canonical: `https://yoursaas.com${fullPath}`,
    structuredData: {},
    hreflang: {},
  })
}
```

### 5.2 Prerender API for Search Engine Bots

```typescript
// middleware.ts - Detect bots and serve pre-rendered HTML
import { NextRequest, NextResponse } from 'next/server'

const BOT_USER_AGENTS = [
  'googlebot', 'bingbot', 'slurp', 'duckduckbot', 'baiduspider',
  'yandexbot', 'facebot', 'twitterbot', 'linkedinbot',
  'whatsapp', 'telegrambot', 'slackbot',
]

export function middleware(request: NextRequest) {
  const userAgent = request.headers.get('user-agent')?.toLowerCase() || ''
  const isBot = BOT_USER_AGENTS.some((bot) => userAgent.includes(bot))

  if (isBot && process.env.PRERENDER_TOKEN) {
    // Proxy to prerender service for fully rendered HTML
    const prerenderUrl = `https://service.prerender.io/${request.url}`
    return NextResponse.rewrite(prerenderUrl, {
      headers: {
        'X-Prerender-Token': process.env.PRERENDER_TOKEN,
      },
    })
  }

  return NextResponse.next()
}

export const config = {
  matcher: ['/((?!api|_next|static|favicon.ico).*)'],
}
```

---

## 6. Server-Side Rendering Implementation

### 6.1 Next.js App Router SSR with Streaming

```typescript
// app/products/[id]/page.tsx
import { Suspense } from 'react'
import { ProductDetails } from '@/components/ProductDetails'
import { RelatedProducts } from '@/components/RelatedProducts'
import { ProductReviews } from '@/components/ProductReviews'

// Force dynamic rendering for personalized or frequently changing data
export const dynamic = 'force-dynamic'

// Or configure revalidation for ISR
// export const revalidate = 60

export default async function ProductPage({
  params,
}: {
  params: Promise<{ id: string }>
}) {
  const { id } = await params

  return (
    <div>
      {/* Critical content rendered server-side, not streamed */}
      <ProductDetails id={id} />

      {/* Non-critical content streamed with Suspense boundaries */}
      <Suspense fallback={<div>Loading reviews...</div>}>
        <ProductReviews productId={id} />
      </Suspense>

      <Suspense fallback={<div>Loading related products...</div>}>
        <RelatedProducts productId={id} />
      </Suspense>
    </div>
  )
}
```

### 6.2 Express.js SSR for React

```typescript
// server/index.ts
import express from 'express'
import { renderToPipeableStream } from 'react-dom/server'
import { StaticRouter } from 'react-router-dom/server'
import { HelmetProvider, HelmetServerState } from 'react-helmet-async'
import App from '../src/App'

const app = express()

app.use(express.static('build/client'))

app.get('*', async (req, res) => {
  const helmetContext: { helmet?: HelmetServerState } = {}

  const { pipe } = renderToPipeableStream(
    <HelmetProvider context={helmetContext}>
      <StaticRouter location={req.url}>
        <App />
      </StaticRouter>
    </HelmetProvider>,
    {
      bootstrapScripts: ['/client.js'],
      onShellReady() {
        const { helmet } = helmetContext

        res.setHeader('Content-Type', 'text/html')
        res.write(`<!DOCTYPE html>
<html ${helmet?.htmlAttributes.toString()}>
<head>
  ${helmet?.title.toString()}
  ${helmet?.meta.toString()}
  ${helmet?.link.toString()}
  ${helmet?.script.toString()}
</head>
<body ${helmet?.bodyAttributes.toString()}>
<div id="root">`)

        pipe(res)

        res.write(`</div>
<script src="/client.js"></script>
</body>
</html>`)
      },
      onError(error) {
        console.error('SSR Error:', error)
        res.status(500).send('Internal Server Error')
      },
    }
  )
})

app.listen(3000, () => console.log('Server running on port 3000'))
```

---

## 7. Meta Tag Management in SPAs

### 7.1 Universal Meta Tag Manager (Framework-Agnostic)

```typescript
// lib/meta-manager.ts
interface MetaConfig {
  title: string
  description: string
  canonical?: string
  ogImage?: string
  ogType?: string
  robots?: string
  jsonLd?: Record<string, any>[]
  hreflang?: Record<string, string>
}

class MetaManager {
  private siteTitle = 'YourSaaS'
  private siteUrl = 'https://yoursaas.com'
  private managedElements: HTMLElement[] = []

  update(config: MetaConfig): void {
    // Clear previously managed elements
    this.managedElements.forEach((el) => el.remove())
    this.managedElements = []

    // Title
    document.title = `${config.title} | ${this.siteTitle}`

    // Standard meta tags
    this.setMeta('name', 'description', config.description)
    this.setMeta('name', 'robots', config.robots || 'index, follow')

    // Canonical
    if (config.canonical) {
      this.setLink('canonical', `${this.siteUrl}${config.canonical}`)
    }

    // Open Graph
    this.setMeta('property', 'og:title', `${config.title} | ${this.siteTitle}`)
    this.setMeta('property', 'og:description', config.description)
    this.setMeta('property', 'og:type', config.ogType || 'website')
    this.setMeta('property', 'og:url', `${this.siteUrl}${config.canonical || ''}`)
    this.setMeta('property', 'og:site_name', this.siteTitle)
    if (config.ogImage) {
      this.setMeta('property', 'og:image', config.ogImage)
      this.setMeta('property', 'og:image:width', '1200')
      this.setMeta('property', 'og:image:height', '630')
    }

    // Twitter Card
    this.setMeta('name', 'twitter:card', 'summary_large_image')
    this.setMeta('name', 'twitter:title', `${config.title} | ${this.siteTitle}`)
    this.setMeta('name', 'twitter:description', config.description)
    if (config.ogImage) {
      this.setMeta('name', 'twitter:image', config.ogImage)
    }

    // Hreflang
    if (config.hreflang) {
      Object.entries(config.hreflang).forEach(([lang, url]) => {
        this.setLink('alternate', url, lang)
      })
    }

    // JSON-LD structured data
    this.clearJsonLd()
    if (config.jsonLd) {
      config.jsonLd.forEach((data) => this.addJsonLd(data))
    }
  }

  private setMeta(attrType: string, name: string, content: string): void {
    let el = document.querySelector(`meta[${attrType}="${name}"]`) as HTMLMetaElement
    if (!el) {
      el = document.createElement('meta')
      el.setAttribute(attrType, name)
      document.head.appendChild(el)
      this.managedElements.push(el)
    }
    el.setAttribute('content', content)
  }

  private setLink(rel: string, href: string, hreflang?: string): void {
    const selector = hreflang
      ? `link[rel="${rel}"][hreflang="${hreflang}"]`
      : `link[rel="${rel}"]`
    let el = document.querySelector(selector) as HTMLLinkElement
    if (!el) {
      el = document.createElement('link')
      el.rel = rel
      if (hreflang) el.hreflang = hreflang
      document.head.appendChild(el)
      this.managedElements.push(el)
    }
    el.href = href
  }

  private clearJsonLd(): void {
    document.querySelectorAll('script[type="application/ld+json"][data-managed]')
      .forEach((el) => el.remove())
  }

  private addJsonLd(data: Record<string, any>): void {
    const script = document.createElement('script')
    script.type = 'application/ld+json'
    script.setAttribute('data-managed', 'true')
    script.textContent = JSON.stringify(data)
    document.head.appendChild(script)
    this.managedElements.push(script)
  }
}

export const metaManager = new MetaManager()
```

---

## 8. Dynamic Sitemap Generation

### 8.1 Next.js Dynamic Sitemap

```typescript
// app/sitemap.ts
import type { MetadataRoute } from 'next'
import { db } from '@/lib/db'

export default async function sitemap(): Promise<MetadataRoute.Sitemap> {
  const baseUrl = 'https://yoursaas.com'

  // Static pages
  const staticPages: MetadataRoute.Sitemap = [
    { url: baseUrl, lastModified: new Date(), changeFrequency: 'weekly', priority: 1.0 },
    { url: `${baseUrl}/pricing`, lastModified: new Date(), changeFrequency: 'monthly', priority: 0.9 },
    { url: `${baseUrl}/features`, lastModified: new Date(), changeFrequency: 'monthly', priority: 0.8 },
    { url: `${baseUrl}/about`, lastModified: new Date(), changeFrequency: 'monthly', priority: 0.5 },
    { url: `${baseUrl}/contact`, lastModified: new Date(), changeFrequency: 'yearly', priority: 0.4 },
    { url: `${baseUrl}/blog`, lastModified: new Date(), changeFrequency: 'daily', priority: 0.8 },
  ]

  // Dynamic blog posts
  const posts = await db.query.posts.findMany({
    where: (posts, { eq }) => eq(posts.status, 'published'),
    columns: { slug: true, updatedAt: true },
    orderBy: (posts, { desc }) => [desc(posts.updatedAt)],
  })

  const blogPages: MetadataRoute.Sitemap = posts.map((post) => ({
    url: `${baseUrl}/blog/${post.slug}`,
    lastModified: post.updatedAt,
    changeFrequency: 'weekly' as const,
    priority: 0.7,
  }))

  // Documentation pages
  const docs = await db.query.documentation.findMany({
    where: (docs, { eq }) => eq(docs.published, true),
    columns: { slug: true, updatedAt: true },
  })

  const docPages: MetadataRoute.Sitemap = docs.map((doc) => ({
    url: `${baseUrl}/docs/${doc.slug}`,
    lastModified: doc.updatedAt,
    changeFrequency: 'weekly' as const,
    priority: 0.6,
  }))

  return [...staticPages, ...blogPages, ...docPages]
}
```

### 8.2 Multi-Sitemap for Large Sites (Next.js generateSitemaps)

```typescript
// app/sitemap.ts
import type { MetadataRoute } from 'next'
import { db } from '@/lib/db'

const URLS_PER_SITEMAP = 50000

// Next.js will call this to generate sitemap index
export async function generateSitemaps() {
  const totalPosts = await db.query.posts.findMany({
    where: (posts, { eq }) => eq(posts.status, 'published'),
    columns: { id: true },
  })

  const numberOfSitemaps = Math.ceil(totalPosts.length / URLS_PER_SITEMAP)

  return Array.from({ length: numberOfSitemaps }, (_, i) => ({ id: i }))
}

export default async function sitemap(
  { id }: { id: number }
): Promise<MetadataRoute.Sitemap> {
  const baseUrl = 'https://yoursaas.com'
  const offset = id * URLS_PER_SITEMAP

  const posts = await db.query.posts.findMany({
    where: (posts, { eq }) => eq(posts.status, 'published'),
    columns: { slug: true, updatedAt: true },
    limit: URLS_PER_SITEMAP,
    offset,
    orderBy: (posts, { asc }) => [asc(posts.id)],
  })

  return posts.map((post) => ({
    url: `${baseUrl}/blog/${post.slug}`,
    lastModified: post.updatedAt,
    changeFrequency: 'weekly',
    priority: 0.7,
  }))
}
```

### 8.3 Express.js Sitemap Generator

```typescript
// server/sitemap.ts
import { SitemapStream, streamToPromise } from 'sitemap'
import { Readable } from 'stream'
import express from 'express'
import { db } from './db'

const router = express.Router()

router.get('/sitemap.xml', async (req, res) => {
  try {
    const stream = new SitemapStream({ hostname: 'https://yoursaas.com' })

    // Static pages
    const staticUrls = [
      { url: '/', changefreq: 'weekly', priority: 1.0 },
      { url: '/pricing', changefreq: 'monthly', priority: 0.9 },
      { url: '/features', changefreq: 'monthly', priority: 0.8 },
      { url: '/blog', changefreq: 'daily', priority: 0.8 },
    ]

    // Dynamic pages from database
    const posts = await db.posts.findAll({
      where: { status: 'published' },
      attributes: ['slug', 'updatedAt'],
    })

    const dynamicUrls = posts.map((post: any) => ({
      url: `/blog/${post.slug}`,
      lastmod: post.updatedAt.toISOString(),
      changefreq: 'weekly' as const,
      priority: 0.7,
    }))

    const allUrls = [...staticUrls, ...dynamicUrls]

    // Convert to readable stream and pipe
    const readable = Readable.from(allUrls)
    readable.pipe(stream)

    const data = await streamToPromise(stream)

    res.header('Content-Type', 'application/xml')
    res.header('Cache-Control', 'public, max-age=3600, s-maxage=3600')
    res.send(data.toString())
  } catch (error) {
    console.error('Sitemap generation error:', error)
    res.status(500).send('Error generating sitemap')
  }
})

// Sitemap index for large sites
router.get('/sitemap-index.xml', async (req, res) => {
  const sitemaps = [
    'https://yoursaas.com/sitemap-pages.xml',
    'https://yoursaas.com/sitemap-blog.xml',
    'https://yoursaas.com/sitemap-docs.xml',
    'https://yoursaas.com/sitemap-changelog.xml',
  ]

  const xml = `<?xml version="1.0" encoding="UTF-8"?>
<sitemapindex xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
  ${sitemaps.map((url) => `<sitemap><loc>${url}</loc><lastmod>${new Date().toISOString()}</lastmod></sitemap>`).join('\n  ')}
</sitemapindex>`

  res.header('Content-Type', 'application/xml')
  res.send(xml)
})

export default router
```

### 8.4 Nuxt Sitemap with Dynamic API Source

```typescript
// server/api/__sitemap__/urls.ts (Nuxt 3)
import { defineSitemapEventHandler } from '#imports'

export default defineSitemapEventHandler(async () => {
  const [posts, docs, changelog] = await Promise.all([
    $fetch('/api/posts?status=published&fields=slug,updatedAt'),
    $fetch('/api/docs?published=true&fields=slug,updatedAt'),
    $fetch('/api/changelog?fields=slug,updatedAt'),
  ])

  return [
    ...posts.map((post: any) => ({
      loc: `/blog/${post.slug}`,
      lastmod: post.updatedAt,
      changefreq: 'weekly',
      priority: 0.7,
    })),
    ...docs.map((doc: any) => ({
      loc: `/docs/${doc.slug}`,
      lastmod: doc.updatedAt,
      changefreq: 'weekly',
      priority: 0.6,
    })),
    ...changelog.map((entry: any) => ({
      loc: `/changelog/${entry.slug}`,
      lastmod: entry.updatedAt,
      changefreq: 'monthly',
      priority: 0.4,
    })),
  ]
})
```

---

## 9. Structured Data Implementation

### 9.1 SaaS Product Schema (JSON-LD)

```typescript
// components/StructuredData.tsx
interface SaaSProductSchemaProps {
  name: string
  description: string
  url: string
  logoUrl: string
  screenshotUrl: string
  pricing: {
    planName: string
    price: number
    currency: string
    billingPeriod: 'month' | 'year'
  }[]
  rating?: { value: number; count: number }
  features: string[]
}

export function SaaSProductSchema({
  name, description, url, logoUrl, screenshotUrl,
  pricing, rating, features,
}: SaaSProductSchemaProps) {
  const schema = {
    '@context': 'https://schema.org',
    '@type': 'SoftwareApplication',
    name,
    description,
    url,
    applicationCategory: 'BusinessApplication',
    operatingSystem: 'Web',
    image: screenshotUrl,
    offers: pricing.map((plan) => ({
      '@type': 'Offer',
      name: plan.planName,
      price: plan.price,
      priceCurrency: plan.currency,
      priceValidUntil: new Date(
        Date.now() + 365 * 24 * 60 * 60 * 1000
      ).toISOString().split('T')[0],
      availability: 'https://schema.org/InStock',
      billingIncrement: plan.billingPeriod === 'month' ? 'P1M' : 'P1Y',
    })),
    ...(rating && {
      aggregateRating: {
        '@type': 'AggregateRating',
        ratingValue: rating.value,
        reviewCount: rating.count,
        bestRating: 5,
        worstRating: 1,
      },
    }),
    featureList: features.join(', '),
    provider: {
      '@type': 'Organization',
      name,
      url,
      logo: logoUrl,
    },
  }

  return (
    <script
      type="application/ld+json"
      dangerouslySetInnerHTML={{ __html: JSON.stringify(schema) }}
    />
  )
}
```

### 9.2 FAQ Schema

```typescript
// components/FAQSchema.tsx
interface FAQ {
  question: string
  answer: string
}

export function FAQSchema({ faqs }: { faqs: FAQ[] }) {
  const schema = {
    '@context': 'https://schema.org',
    '@type': 'FAQPage',
    mainEntity: faqs.map((faq) => ({
      '@type': 'Question',
      name: faq.question,
      acceptedAnswer: {
        '@type': 'Answer',
        text: faq.answer,
      },
    })),
  }

  return (
    <script
      type="application/ld+json"
      dangerouslySetInnerHTML={{ __html: JSON.stringify(schema) }}
    />
  )
}

// Usage in a pricing page
export default function PricingPage() {
  const faqs = [
    {
      question: 'Can I try YourSaaS for free?',
      answer: 'Yes, we offer a 14-day free trial with full access to all features. No credit card required.',
    },
    {
      question: 'How does billing work?',
      answer: 'We offer monthly and annual billing. Annual plans save you 20%. You can upgrade, downgrade, or cancel at any time.',
    },
    {
      question: 'Is there an enterprise plan?',
      answer: 'Yes, our Enterprise plan includes custom integrations, dedicated support, SSO, and SLAs. Contact our sales team for pricing.',
    },
  ]

  return (
    <>
      <FAQSchema faqs={faqs} />
      {/* page content */}
    </>
  )
}
```

### 9.3 Breadcrumb Schema

```typescript
// components/BreadcrumbSchema.tsx
interface BreadcrumbItem {
  name: string
  url: string
}

export function BreadcrumbSchema({ items }: { items: BreadcrumbItem[] }) {
  const schema = {
    '@context': 'https://schema.org',
    '@type': 'BreadcrumbList',
    itemListElement: items.map((item, index) => ({
      '@type': 'ListItem',
      position: index + 1,
      name: item.name,
      item: item.url,
    })),
  }

  return (
    <script
      type="application/ld+json"
      dangerouslySetInnerHTML={{ __html: JSON.stringify(schema) }}
    />
  )
}

// Usage
<BreadcrumbSchema
  items={[
    { name: 'Home', url: 'https://yoursaas.com' },
    { name: 'Blog', url: 'https://yoursaas.com/blog' },
    { name: 'Technical SEO Guide', url: 'https://yoursaas.com/blog/technical-seo' },
  ]}
/>
```

### 9.4 HowTo Schema for Documentation Pages

```typescript
// components/HowToSchema.tsx
interface HowToStep {
  name: string
  text: string
  image?: string
  url?: string
}

export function HowToSchema({
  title,
  description,
  totalTime,
  steps,
}: {
  title: string
  description: string
  totalTime: string // ISO 8601 duration, e.g. "PT15M"
  steps: HowToStep[]
}) {
  const schema = {
    '@context': 'https://schema.org',
    '@type': 'HowTo',
    name: title,
    description,
    totalTime,
    step: steps.map((step, index) => ({
      '@type': 'HowToStep',
      position: index + 1,
      name: step.name,
      text: step.text,
      ...(step.image && { image: step.image }),
      ...(step.url && { url: step.url }),
    })),
  }

  return (
    <script
      type="application/ld+json"
      dangerouslySetInnerHTML={{ __html: JSON.stringify(schema) }}
    />
  )
}
```

### 9.5 Organization and WebSite Schema (Global)

```typescript
// components/GlobalSchema.tsx
export function GlobalSchema() {
  const orgSchema = {
    '@context': 'https://schema.org',
    '@type': 'Organization',
    '@id': 'https://yoursaas.com/#organization',
    name: 'YourSaaS',
    url: 'https://yoursaas.com',
    logo: {
      '@type': 'ImageObject',
      url: 'https://yoursaas.com/logo.png',
      width: 512,
      height: 512,
    },
    sameAs: [
      'https://twitter.com/yoursaas',
      'https://linkedin.com/company/yoursaas',
      'https://github.com/yoursaas',
    ],
    contactPoint: {
      '@type': 'ContactPoint',
      telephone: '+1-555-0123',
      contactType: 'customer service',
      availableLanguage: ['English', 'Spanish'],
    },
  }

  const websiteSchema = {
    '@context': 'https://schema.org',
    '@type': 'WebSite',
    '@id': 'https://yoursaas.com/#website',
    name: 'YourSaaS',
    url: 'https://yoursaas.com',
    publisher: { '@id': 'https://yoursaas.com/#organization' },
    potentialAction: {
      '@type': 'SearchAction',
      target: {
        '@type': 'EntryPoint',
        urlTemplate: 'https://yoursaas.com/search?q={search_term_string}',
      },
      'query-input': 'required name=search_term_string',
    },
  }

  return (
    <>
      <script
        type="application/ld+json"
        dangerouslySetInnerHTML={{ __html: JSON.stringify(orgSchema) }}
      />
      <script
        type="application/ld+json"
        dangerouslySetInnerHTML={{ __html: JSON.stringify(websiteSchema) }}
      />
    </>
  )
}
```

---

## 10. Redirect Management

### 10.1 Next.js Redirect Configuration

```typescript
// next.config.ts
import type { NextConfig } from 'next'

const nextConfig: NextConfig = {
  async redirects() {
    return [
      // Permanent redirects (301) for old URLs
      {
        source: '/blog/old-post-slug',
        destination: '/blog/new-post-slug',
        permanent: true,
      },
      // Pattern-based redirects with regex
      {
        source: '/docs/v1/:path*',
        destination: '/docs/:path*',
        permanent: true,
      },
      // Trailing slash normalization
      {
        source: '/:path+/',
        destination: '/:path+',
        permanent: true,
      },
      // Language-based redirect
      {
        source: '/:path*',
        has: [{ type: 'header', key: 'accept-language', value: '(?:es.*)' }],
        destination: '/es/:path*',
        permanent: false,
      },
      // Query parameter redirect
      {
        source: '/search',
        has: [{ type: 'query', key: 'category', value: 'blog' }],
        destination: '/blog',
        permanent: true,
      },
    ]
  },

  async rewrites() {
    return {
      beforeFiles: [
        // Rewrite /blog to a CMS without changing URL
        {
          source: '/blog/:slug',
          destination: `${process.env.CMS_URL}/posts/:slug`,
        },
      ],
    }
  },
}

export default nextConfig
```

### 10.2 Database-Driven Redirect Middleware

```typescript
// middleware.ts
import { NextRequest, NextResponse } from 'next/server'

// In-memory cache of redirects (refresh periodically)
let redirectCache: Map<string, { destination: string; permanent: boolean }> | null = null
let cacheTimestamp = 0
const CACHE_TTL = 5 * 60 * 1000 // 5 minutes

async function getRedirects() {
  const now = Date.now()
  if (redirectCache && now - cacheTimestamp < CACHE_TTL) {
    return redirectCache
  }

  try {
    const res = await fetch(`${process.env.NEXT_PUBLIC_API_URL}/api/redirects`, {
      headers: { Authorization: `Bearer ${process.env.INTERNAL_API_KEY}` },
    })
    const data = await res.json()

    redirectCache = new Map(
      data.map((r: any) => [r.source, { destination: r.destination, permanent: r.permanent }])
    )
    cacheTimestamp = now
  } catch {
    // Return existing cache or empty map on failure
    if (!redirectCache) redirectCache = new Map()
  }

  return redirectCache
}

export async function middleware(request: NextRequest) {
  const path = request.nextUrl.pathname
  const redirects = await getRedirects()
  const redirect = redirects.get(path)

  if (redirect) {
    const url = new URL(redirect.destination, request.url)
    return NextResponse.redirect(url, redirect.permanent ? 308 : 307)
  }

  return NextResponse.next()
}

export const config = {
  matcher: ['/((?!_next|api|static|favicon.ico).*)'],
}
```

### 10.3 Nginx Redirect Configuration

```nginx
# /etc/nginx/conf.d/redirects.conf

server {
    listen 80;
    server_name yoursaas.com www.yoursaas.com;
    return 301 https://yoursaas.com$request_uri;
}

server {
    listen 443 ssl http2;
    server_name www.yoursaas.com;
    return 301 https://yoursaas.com$request_uri;
}

server {
    listen 443 ssl http2;
    server_name yoursaas.com;

    # Trailing slash removal
    rewrite ^/(.*)/$ /$1 permanent;

    # Old URL patterns
    location ~ ^/blog/category/(.+)$ {
        return 301 /blog?category=$1;
    }

    # Old documentation versioned paths
    location ~ ^/docs/v[0-9]+/(.+)$ {
        return 301 /docs/$1;
    }

    # Map file for bulk redirects (managed via deploy)
    map $request_uri $redirect_uri {
        include /etc/nginx/redirects.map;
    }

    if ($redirect_uri) {
        return 301 $redirect_uri;
    }

    location / {
        proxy_pass http://localhost:3000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
```

---

## 11. 404 Handling and Error Pages

### 11.1 Next.js Custom 404 with SEO Recovery

```typescript
// app/not-found.tsx
import type { Metadata } from 'next'
import Link from 'next/link'
import { db } from '@/lib/db'

export const metadata: Metadata = {
  title: 'Page Not Found',
  description: 'The page you are looking for does not exist.',
  robots: { index: false, follow: true },
}

async function getSuggestedPages(path: string) {
  // Find similar content based on the URL segments
  const segments = path.split('/').filter(Boolean)
  const searchTerms = segments.join(' ')

  const suggestions = await db.query.posts.findMany({
    where: (posts, { or, ilike }) =>
      or(
        ...segments.map((seg) => ilike(posts.title, `%${seg}%`)),
        ...segments.map((seg) => ilike(posts.slug, `%${seg}%`))
      ),
    limit: 5,
    columns: { title: true, slug: true, excerpt: true },
  })

  return suggestions
}

export default async function NotFound() {
  const suggestions = await getSuggestedPages('')

  return (
    <div className="min-h-screen flex items-center justify-center px-4">
      <div className="max-w-lg text-center">
        <h1 className="text-6xl font-bold text-gray-900">404</h1>
        <h2 className="mt-4 text-xl text-gray-600">Page not found</h2>
        <p className="mt-2 text-gray-500">
          The page you are looking for might have been moved or no longer exists.
        </p>

        {suggestions.length > 0 && (
          <div className="mt-8 text-left">
            <h3 className="text-lg font-semibold">You might be looking for:</h3>
            <ul className="mt-3 space-y-2">
              {suggestions.map((page) => (
                <li key={page.slug}>
                  <Link
                    href={`/blog/${page.slug}`}
                    className="text-blue-600 hover:underline"
                  >
                    {page.title}
                  </Link>
                  <p className="text-sm text-gray-500">{page.excerpt}</p>
                </li>
              ))}
            </ul>
          </div>
        )}

        <div className="mt-8 space-x-4">
          <Link href="/" className="px-6 py-3 bg-blue-600 text-white rounded-lg">
            Go Home
          </Link>
          <Link href="/blog" className="px-6 py-3 border rounded-lg">
            Browse Blog
          </Link>
        </div>
      </div>
    </div>
  )
}
```

### 11.2 404 Monitoring and Alerting

```typescript
// app/api/log-404/route.ts
import { NextRequest, NextResponse } from 'next/server'
import { db } from '@/lib/db'

export async function POST(request: NextRequest) {
  const { path, referrer, userAgent } = await request.json()

  // Log the 404 hit
  await db.insert(notFoundLog).values({
    path,
    referrer: referrer || null,
    userAgent: userAgent || null,
    timestamp: new Date(),
  })

  // Check if this is a frequent 404 that needs a redirect
  const hitCount = await db
    .select({ count: sql`count(*)` })
    .from(notFoundLog)
    .where(
      and(
        eq(notFoundLog.path, path),
        gte(notFoundLog.timestamp, new Date(Date.now() - 24 * 60 * 60 * 1000))
      )
    )

  if (Number(hitCount[0].count) >= 10) {
    // Alert the team about a high-frequency 404
    await fetch(process.env.SLACK_WEBHOOK_URL!, {
      method: 'POST',
      body: JSON.stringify({
        text: `High-frequency 404 detected: ${path} (${hitCount[0].count} hits in 24h). Referrer: ${referrer || 'direct'}`,
      }),
    })
  }

  return NextResponse.json({ ok: true })
}
```

---

## 12. Pagination Implementation

### 12.1 SEO-Friendly Pagination with Next.js

```typescript
// app/blog/page.tsx
import type { Metadata } from 'next'
import Link from 'next/link'
import { db } from '@/lib/db'

const POSTS_PER_PAGE = 12

interface Props {
  searchParams: Promise<{ page?: string }>
}

export async function generateMetadata({ searchParams }: Props): Promise<Metadata> {
  const { page } = await searchParams
  const currentPage = Number(page) || 1

  return {
    title: currentPage > 1 ? `Blog - Page ${currentPage}` : 'Blog',
    description: 'Latest articles on product management, engineering, and team collaboration.',
    alternates: {
      canonical: currentPage === 1
        ? 'https://yoursaas.com/blog'
        : `https://yoursaas.com/blog?page=${currentPage}`,
    },
    robots: currentPage > 5 ? { index: false, follow: true } : undefined,
  }
}

export default async function BlogIndex({ searchParams }: Props) {
  const { page } = await searchParams
  const currentPage = Number(page) || 1
  const offset = (currentPage - 1) * POSTS_PER_PAGE

  const [posts, totalCount] = await Promise.all([
    db.query.posts.findMany({
      where: (posts, { eq }) => eq(posts.status, 'published'),
      limit: POSTS_PER_PAGE,
      offset,
      orderBy: (posts, { desc }) => [desc(posts.publishedAt)],
    }),
    db
      .select({ count: sql`count(*)` })
      .from(postsTable)
      .where(eq(postsTable.status, 'published')),
  ])

  const totalPages = Math.ceil(Number(totalCount[0].count) / POSTS_PER_PAGE)

  return (
    <>
      {/* Pagination link tags for crawlers */}
      <head>
        {currentPage > 1 && (
          <link
            rel="prev"
            href={
              currentPage === 2
                ? '/blog'
                : `/blog?page=${currentPage - 1}`
            }
          />
        )}
        {currentPage < totalPages && (
          <link rel="next" href={`/blog?page=${currentPage + 1}`} />
        )}
      </head>

      <div>
        <h1>{currentPage > 1 ? `Blog - Page ${currentPage}` : 'Blog'}</h1>

        <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
          {posts.map((post) => (
            <article key={post.slug}>
              <Link href={`/blog/${post.slug}`}>
                <h2>{post.title}</h2>
              </Link>
              <p>{post.excerpt}</p>
            </article>
          ))}
        </div>

        {/* Pagination navigation with visible links for crawlers */}
        <nav aria-label="Blog pagination" className="flex gap-2 mt-8">
          {currentPage > 1 && (
            <Link
              href={currentPage === 2 ? '/blog' : `/blog?page=${currentPage - 1}`}
              rel="prev"
            >
              Previous
            </Link>
          )}

          {Array.from({ length: totalPages }, (_, i) => i + 1).map((pageNum) => (
            <Link
              key={pageNum}
              href={pageNum === 1 ? '/blog' : `/blog?page=${pageNum}`}
              className={pageNum === currentPage ? 'font-bold' : ''}
              aria-current={pageNum === currentPage ? 'page' : undefined}
            >
              {pageNum}
            </Link>
          ))}

          {currentPage < totalPages && (
            <Link href={`/blog?page=${currentPage + 1}`} rel="next">
              Next
            </Link>
          )}
        </nav>
      </div>
    </>
  )
}
```

---

## 13. Infinite Scroll SEO

### 13.1 Hybrid Approach: Pagination for Bots, Infinite Scroll for Users

```typescript
// components/InfiniteScrollBlog.tsx
'use client'

import { useEffect, useRef, useState, useCallback } from 'react'
import { useSearchParams, useRouter } from 'next/navigation'

interface Post {
  slug: string
  title: string
  excerpt: string
}

interface Props {
  initialPosts: Post[]
  totalPages: number
  currentPage: number
}

export function InfiniteScrollBlog({ initialPosts, totalPages, currentPage }: Props) {
  const [posts, setPosts] = useState<Post[]>(initialPosts)
  const [page, setPage] = useState(currentPage)
  const [loading, setLoading] = useState(false)
  const observerRef = useRef<HTMLDivElement>(null)
  const router = useRouter()

  const loadMore = useCallback(async () => {
    if (loading || page >= totalPages) return
    setLoading(true)

    const nextPage = page + 1
    const res = await fetch(`/api/posts?page=${nextPage}&limit=12`)
    const data = await res.json()

    setPosts((prev) => [...prev, ...data.posts])
    setPage(nextPage)
    setLoading(false)

    // Update URL without full navigation (for sharing and history)
    window.history.replaceState(null, '', `/blog?page=${nextPage}`)
  }, [page, totalPages, loading])

  // Intersection Observer for infinite scroll trigger
  useEffect(() => {
    const observer = new IntersectionObserver(
      (entries) => {
        if (entries[0].isIntersecting) {
          loadMore()
        }
      },
      { rootMargin: '200px' }
    )

    if (observerRef.current) observer.observe(observerRef.current)

    return () => observer.disconnect()
  }, [loadMore])

  return (
    <div>
      <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
        {posts.map((post) => (
          <article key={post.slug}>
            <a href={`/blog/${post.slug}`}>
              <h2>{post.title}</h2>
            </a>
            <p>{post.excerpt}</p>
          </article>
        ))}
      </div>

      {/* Loading trigger for infinite scroll */}
      {page < totalPages && (
        <div ref={observerRef} className="py-8 text-center">
          {loading ? <span>Loading more posts...</span> : null}
        </div>
      )}

      {/*
        Hidden pagination links for search engine crawlers.
        Bots do not execute JavaScript, so they will follow these
        links to discover all paginated content.
      */}
      <noscript>
        <nav aria-label="Pagination">
          {Array.from({ length: totalPages }, (_, i) => (
            <a key={i + 1} href={`/blog?page=${i + 1}`}>
              Page {i + 1}
            </a>
          ))}
        </nav>
      </noscript>

      {/* Also render crawlable links even with JS, hidden visually */}
      <nav
        aria-label="Page navigation"
        className="sr-only"
      >
        {Array.from({ length: totalPages }, (_, i) => (
          <a key={i + 1} href={`/blog?page=${i + 1}`}>
            Page {i + 1}
          </a>
        ))}
      </nav>
    </div>
  )
}
```

The server component that wraps this:

```typescript
// app/blog/page.tsx (server component)
import { InfiniteScrollBlog } from '@/components/InfiniteScrollBlog'
import { db } from '@/lib/db'

const POSTS_PER_PAGE = 12

export default async function BlogPage({
  searchParams,
}: {
  searchParams: Promise<{ page?: string }>
}) {
  const { page } = await searchParams
  const currentPage = Number(page) || 1

  const [posts, totalCount] = await Promise.all([
    db.query.posts.findMany({
      where: (posts, { eq }) => eq(posts.status, 'published'),
      limit: POSTS_PER_PAGE,
      offset: (currentPage - 1) * POSTS_PER_PAGE,
      orderBy: (posts, { desc }) => [desc(posts.publishedAt)],
    }),
    db.select({ count: sql`count(*)` }).from(postsTable).where(eq(postsTable.status, 'published')),
  ])

  const totalPages = Math.ceil(Number(totalCount[0].count) / POSTS_PER_PAGE)

  return (
    <InfiniteScrollBlog
      initialPosts={posts}
      totalPages={totalPages}
      currentPage={currentPage}
    />
  )
}
```

---

## 14. Image Optimization Pipeline

### 14.1 Next.js Image Component Configuration

```typescript
// next.config.ts
import type { NextConfig } from 'next'

const nextConfig: NextConfig = {
  images: {
    formats: ['image/avif', 'image/webp'],
    deviceSizes: [640, 750, 828, 1080, 1200, 1920, 2048],
    imageSizes: [16, 32, 48, 64, 96, 128, 256, 384],
    minimumCacheTTL: 60 * 60 * 24 * 30, // 30 days
    remotePatterns: [
      {
        protocol: 'https',
        hostname: 'images.ctfassets.net',
        pathname: '/**',
      },
      {
        protocol: 'https',
        hostname: 'cdn.yoursaas.com',
        pathname: '/uploads/**',
      },
    ],
  },
}

export default nextConfig
```

### 14.2 Responsive, SEO-Optimized Image Component

```typescript
// components/OptimizedImage.tsx
import Image from 'next/image'

interface OptimizedImageProps {
  src: string
  alt: string
  width: number
  height: number
  priority?: boolean
  caption?: string
  className?: string
  sizes?: string
}

export function OptimizedImage({
  src, alt, width, height,
  priority = false, caption, className,
  sizes = '(max-width: 640px) 100vw, (max-width: 1024px) 50vw, 33vw',
}: OptimizedImageProps) {
  return (
    <figure className={className}>
      <Image
        src={src}
        alt={alt}
        width={width}
        height={height}
        priority={priority}
        sizes={sizes}
        quality={85}
        placeholder="blur"
        blurDataURL={`data:image/svg+xml;base64,${toBase64(shimmer(width, height))}`}
        style={{
          width: '100%',
          height: 'auto',
          objectFit: 'cover',
        }}
      />
      {caption && (
        <figcaption className="text-sm text-gray-500 mt-2 text-center">
          {caption}
        </figcaption>
      )}
    </figure>
  )
}

// Shimmer placeholder generator
function shimmer(w: number, h: number): string {
  return `
<svg width="${w}" height="${h}" xmlns="http://www.w3.org/2000/svg">
  <defs>
    <linearGradient id="g">
      <stop stop-color="#f6f7f8" offset="0%"/>
      <stop stop-color="#edeef1" offset="50%"/>
      <stop stop-color="#f6f7f8" offset="100%"/>
    </linearGradient>
  </defs>
  <rect width="${w}" height="${h}" fill="url(#g)"/>
</svg>`
}

function toBase64(str: string): string {
  return typeof window === 'undefined'
    ? Buffer.from(str).toString('base64')
    : window.btoa(str)
}
```

### 14.3 Server-Side Image Processing Pipeline

```typescript
// lib/image-pipeline.ts
import sharp from 'sharp'
import { S3Client, PutObjectCommand } from '@aws-sdk/client-s3'
import crypto from 'crypto'

const s3 = new S3Client({ region: process.env.AWS_REGION })

interface ProcessedImage {
  original: string
  webp: string
  avif: string
  thumbnail: string
  blurDataURL: string
  width: number
  height: number
}

const SIZES = [
  { suffix: 'sm', width: 640 },
  { suffix: 'md', width: 1024 },
  { suffix: 'lg', width: 1920 },
]

export async function processAndUploadImage(
  buffer: Buffer,
  filename: string
): Promise<ProcessedImage> {
  const hash = crypto.createHash('md5').update(buffer).digest('hex').slice(0, 8)
  const baseName = filename.replace(/\.[^.]+$/, '')
  const baseKey = `images/${baseName}-${hash}`

  const metadata = await sharp(buffer).metadata()
  const { width = 1200, height = 800 } = metadata

  // Generate blur placeholder
  const blurBuffer = await sharp(buffer)
    .resize(10, 10, { fit: 'inside' })
    .blur()
    .toBuffer()
  const blurDataURL = `data:image/jpeg;base64,${blurBuffer.toString('base64')}`

  // Generate responsive variants in WebP and AVIF
  const uploads: Promise<void>[] = []

  for (const size of SIZES) {
    // WebP variant
    const webpBuffer = await sharp(buffer)
      .resize(size.width, undefined, { withoutEnlargement: true })
      .webp({ quality: 80, effort: 4 })
      .toBuffer()

    uploads.push(
      s3.send(new PutObjectCommand({
        Bucket: process.env.S3_BUCKET!,
        Key: `${baseKey}-${size.suffix}.webp`,
        Body: webpBuffer,
        ContentType: 'image/webp',
        CacheControl: 'public, max-age=31536000, immutable',
      })).then(() => undefined)
    )

    // AVIF variant
    const avifBuffer = await sharp(buffer)
      .resize(size.width, undefined, { withoutEnlargement: true })
      .avif({ quality: 65, effort: 4 })
      .toBuffer()

    uploads.push(
      s3.send(new PutObjectCommand({
        Bucket: process.env.S3_BUCKET!,
        Key: `${baseKey}-${size.suffix}.avif`,
        Body: avifBuffer,
        ContentType: 'image/avif',
        CacheControl: 'public, max-age=31536000, immutable',
      })).then(() => undefined)
    )
  }

  // Original in optimized JPEG as fallback
  const jpegBuffer = await sharp(buffer)
    .resize(1920, undefined, { withoutEnlargement: true })
    .jpeg({ quality: 85, mozjpeg: true })
    .toBuffer()

  uploads.push(
    s3.send(new PutObjectCommand({
      Bucket: process.env.S3_BUCKET!,
      Key: `${baseKey}.jpg`,
      Body: jpegBuffer,
      ContentType: 'image/jpeg',
      CacheControl: 'public, max-age=31536000, immutable',
    })).then(() => undefined)
  )

  // Thumbnail for social cards
  const thumbBuffer = await sharp(buffer)
    .resize(400, 300, { fit: 'cover' })
    .jpeg({ quality: 80 })
    .toBuffer()

  uploads.push(
    s3.send(new PutObjectCommand({
      Bucket: process.env.S3_BUCKET!,
      Key: `${baseKey}-thumb.jpg`,
      Body: thumbBuffer,
      ContentType: 'image/jpeg',
      CacheControl: 'public, max-age=31536000, immutable',
    })).then(() => undefined)
  )

  await Promise.all(uploads)

  const cdnBase = `https://cdn.yoursaas.com/${baseKey}`

  return {
    original: `${cdnBase}.jpg`,
    webp: `${cdnBase}-lg.webp`,
    avif: `${cdnBase}-lg.avif`,
    thumbnail: `${cdnBase}-thumb.jpg`,
    blurDataURL,
    width,
    height,
  }
}
```

---

## 15. CDN Configuration for SEO

### 15.1 CloudFront Distribution with SEO Headers

```typescript
// cdk/cdn-stack.ts (AWS CDK)
import * as cdk from 'aws-cdk-lib'
import * as cloudfront from 'aws-cdk-lib/aws-cloudfront'
import * as origins from 'aws-cdk-lib/aws-cloudfront-origins'
import * as s3 from 'aws-cdk-lib/aws-s3'

export class CDNStack extends cdk.Stack {
  constructor(scope: cdk.App, id: string) {
    super(scope, id)

    const bucket = new s3.Bucket(this, 'StaticAssets', {
      bucketName: 'yoursaas-static',
    })

    // Response headers policy for SEO
    const responseHeadersPolicy = new cloudfront.ResponseHeadersPolicy(
      this, 'SEOHeaders', {
        responseHeadersPolicyName: 'SEOResponseHeaders',
        securityHeadersBehavior: {
          strictTransportSecurity: {
            accessControlMaxAge: cdk.Duration.days(365),
            includeSubdomains: true,
            preload: true,
            override: true,
          },
          contentTypeOptions: { override: true },
          frameOptions: {
            frameOption: cloudfront.HeadersFrameOption.SAMEORIGIN,
            override: true,
          },
          xssProtection: { protection: true, modeBlock: true, override: true },
        },
        customHeadersBehavior: {
          customHeaders: [
            {
              header: 'X-Robots-Tag',
              value: 'all',
              override: false,
            },
            {
              header: 'Cache-Control',
              value: 'public, max-age=31536000, immutable',
              override: false,
            },
          ],
        },
      }
    )

    // Cache policy for static assets
    const staticCachePolicy = new cloudfront.CachePolicy(this, 'StaticCache', {
      cachePolicyName: 'StaticAssetsCachePolicy',
      defaultTtl: cdk.Duration.days(365),
      maxTtl: cdk.Duration.days(365),
      minTtl: cdk.Duration.days(1),
      enableAcceptEncodingGzip: true,
      enableAcceptEncodingBrotli: true,
    })

    // Cache policy for HTML pages (shorter TTL for fresh content)
    const htmlCachePolicy = new cloudfront.CachePolicy(this, 'HTMLCache', {
      cachePolicyName: 'HTMLCachePolicy',
      defaultTtl: cdk.Duration.minutes(5),
      maxTtl: cdk.Duration.hours(1),
      minTtl: cdk.Duration.seconds(0),
      enableAcceptEncodingGzip: true,
      enableAcceptEncodingBrotli: true,
      headerBehavior: cloudfront.CacheHeaderBehavior.allowList(
        'Accept-Language',
        'CloudFront-Is-Mobile-Viewer',
      ),
    })

    const distribution = new cloudfront.Distribution(this, 'CDN', {
      defaultBehavior: {
        origin: new origins.HttpOrigin('yoursaas.com', {
          protocolPolicy: cloudfront.OriginProtocolPolicy.HTTPS_ONLY,
        }),
        viewerProtocolPolicy: cloudfront.ViewerProtocolPolicy.REDIRECT_TO_HTTPS,
        cachePolicy: htmlCachePolicy,
        responseHeadersPolicy,
        compress: true,
      },
      additionalBehaviors: {
        '/_next/static/*': {
          origin: new origins.S3Origin(bucket),
          viewerProtocolPolicy: cloudfront.ViewerProtocolPolicy.REDIRECT_TO_HTTPS,
          cachePolicy: staticCachePolicy,
          responseHeadersPolicy,
          compress: true,
        },
        '/images/*': {
          origin: new origins.S3Origin(bucket),
          viewerProtocolPolicy: cloudfront.ViewerProtocolPolicy.REDIRECT_TO_HTTPS,
          cachePolicy: staticCachePolicy,
          responseHeadersPolicy,
          compress: true,
        },
      },
    })
  }
}
```

### 15.2 Vercel Edge Config for SEO Headers

```typescript
// vercel.json
{
  "headers": [
    {
      "source": "/(.*)",
      "headers": [
        {
          "key": "X-Content-Type-Options",
          "value": "nosniff"
        },
        {
          "key": "X-Frame-Options",
          "value": "SAMEORIGIN"
        },
        {
          "key": "Strict-Transport-Security",
          "value": "max-age=63072000; includeSubDomains; preload"
        },
        {
          "key": "Referrer-Policy",
          "value": "strict-origin-when-cross-origin"
        }
      ]
    },
    {
      "source": "/_next/static/(.*)",
      "headers": [
        {
          "key": "Cache-Control",
          "value": "public, max-age=31536000, immutable"
        }
      ]
    },
    {
      "source": "/images/(.*)",
      "headers": [
        {
          "key": "Cache-Control",
          "value": "public, max-age=31536000, immutable"
        }
      ]
    },
    {
      "source": "/sitemap.xml",
      "headers": [
        {
          "key": "Cache-Control",
          "value": "public, max-age=3600, s-maxage=3600, stale-while-revalidate=86400"
        },
        {
          "key": "Content-Type",
          "value": "application/xml"
        }
      ]
    },
    {
      "source": "/robots.txt",
      "headers": [
        {
          "key": "Cache-Control",
          "value": "public, max-age=86400"
        }
      ]
    }
  ]
}
```

### 15.3 Nginx CDN Layer with Bot Detection

```nginx
# /etc/nginx/conf.d/cdn-seo.conf

# Map for bot detection
map $http_user_agent $is_bot {
    default                          0;
    "~*googlebot"                    1;
    "~*bingbot"                      1;
    "~*slurp"                        1;
    "~*duckduckbot"                  1;
    "~*baiduspider"                  1;
    "~*yandexbot"                    1;
    "~*facebot"                      1;
    "~*twitterbot"                   1;
    "~*linkedinbot"                  1;
}

# Proxy cache path for pre-rendered pages
proxy_cache_path /var/cache/nginx/seo
    levels=1:2
    keys_zone=seo_cache:10m
    max_size=1g
    inactive=24h
    use_temp_path=off;

server {
    listen 443 ssl http2;
    server_name yoursaas.com;

    # Brotli compression
    brotli on;
    brotli_types text/html text/css application/javascript application/json
                 image/svg+xml application/xml;
    brotli_comp_level 4;

    # Gzip fallback
    gzip on;
    gzip_types text/html text/css application/javascript application/json
               image/svg+xml application/xml;
    gzip_min_length 256;

    # Static assets with immutable caching
    location ~* \.(js|css|png|jpg|jpeg|gif|svg|ico|webp|avif|woff2|woff|ttf)$ {
        expires max;
        add_header Cache-Control "public, max-age=31536000, immutable";
        add_header Vary "Accept-Encoding";
        access_log off;
    }

    # HTML pages - shorter cache, vary on bot status
    location / {
        # Cache pre-rendered pages for bots
        proxy_cache seo_cache;
        proxy_cache_key "$scheme$request_method$host$request_uri$is_bot";
        proxy_cache_valid 200 5m;
        proxy_cache_valid 404 1m;
        proxy_cache_use_stale error timeout updating;
        add_header X-Cache-Status $upstream_cache_status;

        # Different cache TTL for bots (longer, since they see static HTML)
        if ($is_bot) {
            proxy_cache_valid 200 1h;
        }

        proxy_pass http://localhost:3000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_set_header X-Is-Bot $is_bot;

        # Security headers
        add_header Strict-Transport-Security "max-age=63072000; includeSubDomains; preload" always;
        add_header X-Content-Type-Options "nosniff" always;
        add_header X-Frame-Options "SAMEORIGIN" always;
        add_header Referrer-Policy "strict-origin-when-cross-origin" always;
    }

    # Sitemaps and robots.txt - moderate caching
    location ~* ^/(sitemap.*\.xml|robots\.txt)$ {
        proxy_pass http://localhost:3000;
        proxy_cache seo_cache;
        proxy_cache_valid 200 1h;
        add_header Cache-Control "public, max-age=3600, s-maxage=3600";
    }
}
```

---

## Quick Reference: SEO Checklist by Framework

| Concern | Next.js App Router | Nuxt 3 | WordPress | Plain React SPA |
|---|---|---|---|---|
| **Meta tags** | `metadata` export / `generateMetadata` | `useSeoMeta()` / `useHead()` | `wp_head` action hook | `react-helmet-async` |
| **Canonical URLs** | `alternates.canonical` in metadata | `useHead({ link })` | `<link rel="canonical">` in theme | Helmet `<link>` |
| **Structured data** | `<script type="application/ld+json">` in component | `nuxt-schema-org` module | `wp_head` + `wp_json_encode` | Helmet `<script>` |
| **Sitemap** | `app/sitemap.ts` file convention | `@nuxtjs/sitemap` module | Built-in WP sitemap or plugin | `sitemap` npm package + express route |
| **robots.txt** | `app/robots.ts` file convention | `@nuxtjs/robots` module | Settings > Reading or theme | Express static file |
| **OG images** | `opengraph-image.tsx` + `ImageResponse` | `nuxt-og-image` module | `wp_head` meta tags | Manual meta tags |
| **SSR** | Built-in (RSC / `force-dynamic`) | Built-in (universal mode) | Native PHP rendering | Express + `renderToPipeableStream` |
| **Image optimization** | `next/image` component | `nuxt-image` module | Built-in responsive images (WP 5.5+) | Manual with `sharp` |
| **Redirects** | `next.config.ts` redirects + middleware | `routeRules` in config | `.htaccess` or plugin | Express middleware |
| **404 pages** | `app/not-found.tsx` | `error.vue` with statusCode check | `404.php` template | React Router catch-all |

---

## Performance and SEO Metrics to Monitor

After implementing these technical SEO patterns, track these key metrics:

1. **Core Web Vitals**: LCP < 2.5s, INP < 200ms, CLS < 0.1
2. **Crawl budget**: Monitor pages crawled per day in Google Search Console
3. **Index coverage**: Track indexed vs submitted pages
4. **Structured data errors**: Use the Rich Results Test and Search Console reports
5. **404 frequency**: Monitor with the 404 logging system described in Section 11
6. **Sitemap health**: Verify all URLs return 200 status codes
7. **Redirect chains**: Ensure no redirect chains longer than 2 hops
8. **Page speed**: Measure TTFB, FCP, and TTI across key landing pages
9. **Mobile usability**: Check mobile-friendliness in Search Console
10. **Canonical consistency**: Audit that canonical tags match the indexed URL

---

## Summary

This guide covers the full spectrum of technical SEO implementation for modern SaaS applications. The key principles that apply across all frameworks:

- **Server-render critical content** so search engine crawlers receive fully formed HTML with meta tags, structured data, and content without needing to execute JavaScript.
- **Use framework-native metadata APIs** rather than fighting the framework. Next.js has `generateMetadata`, Nuxt has `useSeoMeta`, and WordPress has action hooks. Use them.
- **Generate sitemaps dynamically** from your database so new content is automatically discoverable. For large sites, use sitemap indexes with multiple sitemap files.
- **Implement structured data** with JSON-LD to enhance search result presentation. Start with Organization, WebSite, Article, FAQ, and SoftwareApplication schemas.
- **Manage redirects at the edge** when possible (CDN, middleware) for speed, and keep a database-backed system for content team self-service.
- **Optimize images aggressively** with modern formats (AVIF, WebP), responsive sizing, lazy loading, and blur placeholders to improve both Core Web Vitals and user experience.
- **Configure your CDN** with proper cache headers, compression, and security headers. Cache static assets immutably and HTML content with short TTLs and stale-while-revalidate patterns.
