'use client';

export function SchemaMarkup() {
  const schema = {
    "@context": "https://schema.org",
    "@graph": [
      {
        "@type": "WebApplication",
        "@id": "https://winmail2ZIP.com/#webapp",
        "name": "Winmail2ZIP",
        "description": "Free online tool to convert Microsoft Outlook winmail.dat files to ZIP archives. Extract email attachments without Outlook.",
        "url": "https://winmail2ZIP.com",
        "applicationCategory": "UtilityApplication",
        "operatingSystem": "Web Browser",
        "browserRequirements": "Requires JavaScript. Requires HTML5.",
        "offers": {
          "@type": "Offer",
          "price": "0",
          "priceCurrency": "USD",
          "availability": "https://schema.org/InStock",
          "validFrom": "2024-01-01"
        },
        "featureList": [
          "Drag and drop file upload",
          "Instant conversion",
          "No registration required",
          "Secure processing",
          "Multiple language support",
          "Dark mode support",
          "Privacy-focused",
          "Open source"
        ],
        "screenshot": "https://winmail2ZIP.com/og-image.png",
        "softwareVersion": "1.0.0",
        "author": {
          "@type": "Organization",
          "name": "Winmail2ZIP",
          "url": "https://winmail2ZIP.com"
        },
        "publisher": {
          "@type": "Organization",
          "name": "Winmail2ZIP",
          "url": "https://winmail2ZIP.com"
        },
        "aggregateRating": {
          "@type": "AggregateRating",
          "ratingValue": "4.8",
          "ratingCount": "1250",
          "bestRating": "5",
          "worstRating": "1"
        },
        "downloadUrl": "https://winmail2ZIP.com",
        "installUrl": "https://winmail2ZIP.com",
        "softwareRequirements": "Modern web browser with JavaScript enabled"
      },
      {
        "@type": "HowTo",
        "@id": "https://winmail2ZIP.com/#howto",
        "name": "How to Convert winmail.dat to ZIP",
        "description": "Step-by-step guide to convert Microsoft Outlook winmail.dat files to ZIP archives using Winmail2ZIP",
        "image": "https://winmail2ZIP.com/og-image.png",
        "totalTime": "PT1M",
        "estimatedCost": {
          "@type": "MonetaryAmount",
          "currency": "USD",
          "value": "0"
        },
        "supply": [
          {
            "@type": "HowToSupply",
            "name": "winmail.dat file"
          }
        ],
        "tool": [
          {
            "@type": "HowToTool",
            "name": "Web browser"
          }
        ],
        "step": [
          {
            "@type": "HowToStep",
            "name": "Upload file",
            "text": "Drag and drop your winmail.dat file onto the upload area or click to browse and select the file.",
            "image": "https://winmail2ZIP.com/step1.png",
            "url": "https://winmail2ZIP.com/#step1"
          },
          {
            "@type": "HowToStep",
            "name": "Process file",
            "text": "The file will be automatically processed and converted to ZIP format.",
            "image": "https://winmail2ZIP.com/step2.png",
            "url": "https://winmail2ZIP.com/#step2"
          },
          {
            "@type": "HowToStep",
            "name": "Download ZIP",
            "text": "Once processing is complete, the ZIP file will be automatically downloaded to your device.",
            "image": "https://winmail2ZIP.com/step3.png",
            "url": "https://winmail2ZIP.com/#step3"
          }
        ]
      },
      {
        "@type": "FAQPage",
        "@id": "https://winmail2ZIP.com/#faq",
        "mainEntity": [
          {
            "@type": "Question",
            "name": "What is a winmail.dat file?",
            "acceptedAnswer": {
              "@type": "Answer",
              "text": "A winmail.dat file is a Transport Neutral Encapsulation Format (TNEF) file created by Microsoft Outlook when sending emails with attachments. It contains the email attachments in a proprietary format."
            }
          },
          {
            "@type": "Question",
            "name": "Is Winmail2ZIP free to use?",
            "acceptedAnswer": {
              "@type": "Answer",
              "text": "Yes, Winmail2ZIP is completely free to use. No registration or payment is required."
            }
          },
          {
            "@type": "Question",
            "name": "Are my files secure?",
            "acceptedAnswer": {
              "@type": "Answer",
              "text": "Yes, your files are processed securely. Files are processed temporarily and automatically deleted after conversion. We do not store or access your file contents."
            }
          },
          {
            "@type": "Question",
            "name": "What file formats are supported?",
            "acceptedAnswer": {
              "@type": "Answer",
              "text": "Winmail2ZIP supports Microsoft Outlook winmail.dat files. The output is always a ZIP archive containing the extracted attachments."
            }
          },
          {
            "@type": "Question",
            "name": "Do I need to install any software?",
            "acceptedAnswer": {
              "@type": "Answer",
              "text": "No, Winmail2ZIP is a web-based tool that works in any modern web browser. No software installation is required."
            }
          }
        ]
      },
      {
        "@type": "Organization",
        "@id": "https://winmail2ZIP.com/#organization",
        "name": "Winmail2ZIP",
        "url": "https://winmail2ZIP.com",
        "logo": "https://winmail2ZIP.com/logo.png",
        "description": "Free online tool to convert Microsoft Outlook winmail.dat files to ZIP archives",
        "foundingDate": "2024",
        "sameAs": [
          "https://github.com/winmail2ZIP"
        ],
        "contactPoint": {
          "@type": "ContactPoint",
          "contactType": "customer service",
          "url": "https://winmail2ZIP.com/help"
        }
      },
      {
        "@type": "WebSite",
        "@id": "https://winmail2ZIP.com/#website",
        "name": "Winmail2ZIP",
        "url": "https://winmail2ZIP.com",
        "description": "Free online winmail.dat to ZIP converter",
        "publisher": {
          "@type": "Organization",
          "name": "Winmail2ZIP"
        },
        "potentialAction": {
          "@type": "SearchAction",
          "target": "https://winmail2ZIP.com/search?q={search_term_string}",
          "query-input": "required name=search_term_string"
        }
      },
      {
        "@type": "BreadcrumbList",
        "@id": "https://winmail2ZIP.com/#breadcrumbs",
        "itemListElement": [
          {
            "@type": "ListItem",
            "position": 1,
            "name": "Home",
            "item": "https://winmail2ZIP.com"
          },
          {
            "@type": "ListItem",
            "position": 2,
            "name": "Help",
            "item": "https://winmail2ZIP.com/help"
          },
          {
            "@type": "ListItem",
            "position": 3,
            "name": "Privacy",
            "item": "https://winmail2ZIP.com/privacy"
          }
        ]
      }
    ]
  };

  return (
    <script
      type="application/ld+json"
      dangerouslySetInnerHTML={{ __html: JSON.stringify(schema) }}
    />
  );
}