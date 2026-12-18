# Rebuild static index.html from partials (SEO: content must be in initial HTML)
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

function Read-Partial([string]$Name) {
  $raw = Get-Content -Raw -Encoding UTF8 (Join-Path $PSScriptRoot $Name)
  $startMark = "<!-- partial:start -->"
  $endMark = "<!-- partial:end -->"
  $start = $raw.IndexOf($startMark)
  $end = $raw.IndexOf($endMark)
  if ($start -ge 0 -and $end -gt $start) {
    $start += $startMark.Length
    return $raw.Substring($start, $end - $start).Trim()
  }
  return $raw
}

$header = Read-Partial "header.html"
$about = Read-Partial "about.html"
$product = Read-Partial "product.html"
$footer = Read-Partial "footer.html"

$templateHead = @'
<!DOCTYPE html>
<html lang="fa" dir="rtl">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <link rel="preload" as="image" href="productnum1.webp" fetchpriority="high">
  <title>خرید رنگ موی سگ و گربه بروکلین | رنگ موی گیاهی و ایمن حیوانات</title>
  <meta name="description" content="خرید رنگ موی سگ و گربه بروکلین؛ رنگ موی گیاهی و ایمن حیوانات، بدون آمونیاک و با پیگمنت Food-Grade. آموزش، نمونه کار و قیمت روز از فروشگاه رسمی.">
  <meta name="robots" content="index,follow">
  <link rel="canonical" href="https://www.brooklynpetcolor.ir/">
  <meta property="og:type" content="website">
  <meta property="og:locale" content="fa_IR">
  <meta property="og:site_name" content="Brooklyn Pet Dye">
  <meta property="og:title" content="خرید رنگ موی سگ و گربه بروکلین | رنگ موی گیاهی و ایمن حیوانات">
  <meta property="og:description" content="رنگ موی گیاهی و ایمن حیوانات بروکلین برای سگ و گربه. بدون آمونیاک، مناسب سالن گرومینگ و استفاده خانگی.">
  <meta property="og:url" content="https://www.brooklynpetcolor.ir/">
  <meta property="og:image" content="https://www.brooklynpetcolor.ir/productnum1.png">
  <meta name="twitter:card" content="summary_large_image">
  <meta name="twitter:title" content="خرید رنگ موی سگ و گربه بروکلین | رنگ موی گیاهی و ایمن حیوانات">
  <meta name="twitter:description" content="رنگ موی گیاهی و ایمن حیوانات بروکلین برای سگ و گربه. بدون آمونیاک، مناسب سالن گرومینگ و استفاده خانگی.">
  <meta name="twitter:image" content="https://www.brooklynpetcolor.ir/productnum1.png">
  <link rel="icon" href="favicon.ico" sizes="any">
  <link rel="icon" type="image/png" sizes="32x32" href="favicon-32.png">
  <link rel="apple-touch-icon" sizes="180x180" href="apple-touch-icon.png">
  <link rel="manifest" href="site.webmanifest">
  <meta name="theme-color" content="#F4C430">
  <meta name="msapplication-TileColor" content="#F4C430">
  <meta name="msapplication-TileImage" content="BrooklynIcon.png">
  <script async src="https://www.googletagmanager.com/gtag/js?id=G-GHZB36CMJ7"></script>
  <script src="analytics.js" defer></script>
  <link rel="stylesheet" href="offer-popup.css" media="print" onload="this.media='all'">
  <noscript><link rel="stylesheet" href="offer-popup.css"></noscript>
  <script type="application/ld+json">
  {
    "@context": "https://schema.org",
    "@graph": [
      {
        "@type": "Organization",
        "@id": "https://www.brooklynpetcolor.ir/#organization",
        "name": "Brooklyn Pet Dye",
        "url": "https://www.brooklynpetcolor.ir/",
        "logo": "https://www.brooklynpetcolor.ir/BrooklynIcon.png",
        "email": "info@rangpet.com",
        "telephone": "+989384958682"
      },
      {
        "@type": "WebSite",
        "@id": "https://www.brooklynpetcolor.ir/#website",
        "url": "https://www.brooklynpetcolor.ir/",
        "name": "Brooklyn Pet Dye",
        "inLanguage": "fa-IR",
        "publisher": { "@id": "https://www.brooklynpetcolor.ir/#organization" }
      },
      {
        "@type": "Product",
        "@id": "https://www.brooklynpetcolor.ir/#product",
        "name": "رنگ موی حیوانات Brooklyn Pet Dye",
        "image": "https://www.brooklynpetcolor.ir/productnum1.png",
        "description": "رنگ موی گیاهی و ایمن مخصوص سگ و گربه Brooklyn؛ بدون آمونیاک، با پیگمنت‌های Food-Grade.",
        "brand": { "@type": "Brand", "name": "Brooklyn" },
        "offers": {
          "@type": "Offer",
          "url": "https://www.brooklynpetcolor.ir/",
          "priceCurrency": "IRR",
          "price": "16500000",
          "priceValidUntil": "2027-12-31",
          "availability": "https://schema.org/InStock",
          "seller": { "@id": "https://www.brooklynpetcolor.ir/#organization" }
        }
      }
    ]
  }
  </script>
  <style>
    img {
      max-width: 100%;
      height: auto;
      object-fit: contain;
    }
    #about, #product, #footer { scroll-margin-top: 96px; }
  </style>
</head>
<body>
'@

$tail = @'
<script src="header-nav.js" defer></script>
  <script src="offer-popup.js" defer></script>
</body>
</html>

'@

$out = $templateHead + "`n" + $header + "`n" + $about + "`n" + $product + "`n" + $footer + "`n" + $tail
[System.IO.File]::WriteAllText((Join-Path $PSScriptRoot "index.html"), $out, [System.Text.UTF8Encoding]::new($false))
Write-Host "Built index.html successfully."
