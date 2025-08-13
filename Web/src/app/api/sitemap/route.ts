import { NextRequest, NextResponse } from 'next/server';

export async function GET(_request: NextRequest) {
  const baseUrl = 'https://winmail2ZIP.com';
  const currentDate = new Date().toISOString().split('T')[0];

  const sitemap = `<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9"
        xmlns:xhtml="http://www.w3.org/1999/xhtml">
  
  <!-- Homepage -->
  <url>
    <loc>${baseUrl}/</loc>
    <lastmod>${currentDate}</lastmod>
    <changefreq>weekly</changefreq>
    <priority>1.0</priority>
    <xhtml:link rel="alternate" hreflang="en" href="${baseUrl}/" />
    <xhtml:link rel="alternate" hreflang="es" href="${baseUrl}/" />
    <xhtml:link rel="alternate" hreflang="zh" href="${baseUrl}/" />
    <xhtml:link rel="alternate" hreflang="hi" href="${baseUrl}/" />
    <xhtml:link rel="alternate" hreflang="ar" href="${baseUrl}/" />
    <xhtml:link rel="alternate" hreflang="pt" href="${baseUrl}/" />
    <xhtml:link rel="alternate" hreflang="bn" href="${baseUrl}/" />
    <xhtml:link rel="alternate" hreflang="ru" href="${baseUrl}/" />
    <xhtml:link rel="alternate" hreflang="ja" href="${baseUrl}/" />
    <xhtml:link rel="alternate" hreflang="de" href="${baseUrl}/" />
    <xhtml:link rel="alternate" hreflang="x-default" href="${baseUrl}/" />
  </url>
  
  <!-- Help Page -->
  <url>
    <loc>${baseUrl}/help</loc>
    <lastmod>${currentDate}</lastmod>
    <changefreq>monthly</changefreq>
    <priority>0.8</priority>
    <xhtml:link rel="alternate" hreflang="en" href="${baseUrl}/help" />
    <xhtml:link rel="alternate" hreflang="es" href="${baseUrl}/help" />
    <xhtml:link rel="alternate" hreflang="zh" href="${baseUrl}/help" />
    <xhtml:link rel="alternate" hreflang="hi" href="${baseUrl}/help" />
    <xhtml:link rel="alternate" hreflang="ar" href="${baseUrl}/help" />
    <xhtml:link rel="alternate" hreflang="pt" href="${baseUrl}/help" />
    <xhtml:link rel="alternate" hreflang="bn" href="${baseUrl}/help" />
    <xhtml:link rel="alternate" hreflang="ru" href="${baseUrl}/help" />
    <xhtml:link rel="alternate" hreflang="ja" href="${baseUrl}/help" />
    <xhtml:link rel="alternate" hreflang="de" href="${baseUrl}/help" />
    <xhtml:link rel="alternate" hreflang="x-default" href="${baseUrl}/help" />
  </url>
  
  <!-- Privacy Page -->
  <url>
    <loc>${baseUrl}/privacy</loc>
    <lastmod>${currentDate}</lastmod>
    <changefreq>monthly</changefreq>
    <priority>0.6</priority>
    <xhtml:link rel="alternate" hreflang="en" href="${baseUrl}/privacy" />
    <xhtml:link rel="alternate" hreflang="es" href="${baseUrl}/privacy" />
    <xhtml:link rel="alternate" hreflang="zh" href="${baseUrl}/privacy" />
    <xhtml:link rel="alternate" hreflang="hi" href="${baseUrl}/privacy" />
    <xhtml:link rel="alternate" hreflang="ar" href="${baseUrl}/privacy" />
    <xhtml:link rel="alternate" hreflang="pt" href="${baseUrl}/privacy" />
    <xhtml:link rel="alternate" hreflang="bn" href="${baseUrl}/privacy" />
    <xhtml:link rel="alternate" hreflang="ru" href="${baseUrl}/privacy" />
    <xhtml:link rel="alternate" hreflang="ja" href="${baseUrl}/privacy" />
    <xhtml:link rel="alternate" hreflang="de" href="${baseUrl}/privacy" />
    <xhtml:link rel="alternate" hreflang="x-default" href="${baseUrl}/privacy" />
  </url>
  
  <!-- API Health Check -->
  <url>
    <loc>${baseUrl}/api/health</loc>
    <lastmod>${currentDate}</lastmod>
    <changefreq>daily</changefreq>
    <priority>0.1</priority>
  </url>
  
</urlset>`;

  return new NextResponse(sitemap, {
    headers: {
      'Content-Type': 'application/xml',
      'Cache-Control': 'public, max-age=3600, s-maxage=86400',
    },
  });
}
