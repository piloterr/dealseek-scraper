<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="DealSeek Scraper API by Piloterr – scrape DealSeek data as JSON" width="100%"></a>
</p>

# DealSeek Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr DealSeek Scraper API** lets you extract public data from DealSeek as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **DealSeek Deal API** — Fetch one DealSeek deal as a flat object, with the current price and the date the offer stays valid when the page publishes it.
- **DealSeek Search API** — List current DealSeek deals for a keyword or a listing URL, with the price printed on each card.

Use it for price monitoring, assortment tracking, competitor analysis, product research or catalog enrichment.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [DealSeek Deal API](#dealseek-deal-api) | `/v2/dealseek/deal` | 200 | Fetch one DealSeek deal as a flat object, with the current price and the date the offer stays valid when the page publishes it. |
| [DealSeek Search API](#dealseek-search-api) | `/v2/dealseek/search` | 100 | List current DealSeek deals for a keyword or a listing URL, with the price printed on each card. |

## Table of contents

- [How it works](#how-it-works)
- [DealSeek Deal API](#dealseek-deal-api)
- [DealSeek Search API](#dealseek-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## DealSeek Deal API

Fetch one DealSeek deal as a flat object, with the current price and the date the offer stays valid when the page publishes it.

`GET | POST https://api.piloterr.com/v2/dealseek/deal` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Deal URL or ASIN. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/dealseek/deal",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://dealseek.com/dp/B0GWFGPMQ4",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type DealseekDeal = {
  id?: string;
  url?: string;
  name?: string;
  badge?: string;
  image?: string;
  price?: number;
  currency?: string;
  seller_name?: string;
  price_display?: string;
  original_price?: number;
  discount_percent?: number;
  price_valid_until?: string;
  original_price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://dealseek.com/dp/B0GWFGPMQ4",
});

const response = await fetch(`https://api.piloterr.com/v2/dealseek/deal?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as DealseekDeal;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/dealseek/deal
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://dealseek.com/dp/B0GWFGPMQ4"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "B0GWFGPMQ4",
  "url": "https://dealseek.com/dp/B0GWFGPMQ4",
  "name": "Microsoft Surface Laptop (2026), 13.8-inch Premium Performance Laptop, Snapdragon X2 Elite Processor, Touchscreen Display, 16GB RAM, 512G…",
  "badge": "Baisse de prix",
  "image": "https://m.media-amazon.com/images/I/61cQWWKZt+L._AC_SL1500_.jpg",
  "price": 1091.54,
  "currency": "USD",
  "seller_name": "example",
  "price_display": "$1,091.54",
  "original_price": 1599.99,
  "discount_percent": 36,
  "price_valid_until": "2026-12-20",
  "original_price_display": "$1599.99"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `url` | string |  |
| `name` | string |  |
| `badge` | string |  |
| `image` | string |  |
| `price` | number |  |
| `currency` | string |  |
| `seller_name` | string |  |
| `price_display` | string |  |
| `original_price` | number |  |
| `discount_percent` | integer |  |
| `price_valid_until` | string |  |
| `original_price_display` | string |  |

## DealSeek Search API

List current DealSeek deals for a keyword or a listing URL, with the price printed on each card.

`GET | POST https://api.piloterr.com/v2/dealseek/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword or a DealSeek listing URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/dealseek/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "laptop",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type DealseekSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    badge?: string;
    image?: string;
    price?: number;
    seller_name?: string;
    price_display?: string;
    original_price?: number;
    discount_percent?: number;
    original_price_display?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: unknown;
    total_results?: unknown;
  };
};

const params = new URLSearchParams({
  "query": "laptop",
});

const response = await fetch(`https://api.piloterr.com/v2/dealseek/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as DealseekSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/dealseek/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "laptop"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "B0HNN7T1YF",
      "url": "https://dealseek.com/dp/B0HNN7T1YF",
      "name": "NOTODD Ordinateur Portable 14 Pouces Win11 Pro PC Portable | Core i3 8Go RAM 256Go SSD Soutien Extension 1TB(TF 512Go)1920x1080 Laptop 5G…",
      "badge": "Baisse de prix",
      "image": "https://m.media-amazon.com/images/I/71Tbst2824L.SL100_.jpg",
      "price": 259.99,
      "seller_name": "example",
      "price_display": "259,99 €",
      "original_price": 999,
      "discount_percent": 74,
      "original_price_display": "999,00 €"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 1,
    "total_pages": null,
    "total_results": null
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].badge` | string |  |
| `results[].image` | string |  |
| `results[].price` | number |  |
| `results[].seller_name` | string |  |
| `results[].price_display` | string |  |
| `results[].original_price` | integer |  |
| `results[].discount_percent` | integer |  |
| `results[].original_price_display` | string |  |
| `pagination` | object |  |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | null |  |
| `pagination.total_results` | null |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Deal | Search |
|---|---|---|
| cURL (Bash) | [`deal`](examples/curl/deal.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`deal`](examples/php/deal.php) | [`search`](examples/php/search.php) |
| C# | [`deal`](examples/csharp/Deal.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`deal`](examples/go/deal.go) | [`search`](examples/go/search.go) |
| Java | [`deal`](examples/java/DealExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`deal`](examples/ruby/deal.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`deal`](examples/nodejs/deal.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Price monitoring** — Track prices, promotions and availability over time to react to competitors.
- **Assortment & catalog tracking** — Follow new products, delisted items and category changes.
- **Competitor analysis** — Benchmark ranges, brands and positioning across retailers.
- **Product research** — Spot best-sellers and trends from search results.
- **Catalog enrichment** — Pull titles, images and attributes into your PIM or marketplace listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — DealSeek plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape DealSeek?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/dealseek/deal` **200**, `/v2/dealseek/search` **100**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the DealSeek API return?

Each endpoint returns structured JSON: **DealSeek Deal** — `id`, `url`, `name`, `badge`, `image`, `price`; **DealSeek Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].badge`, `results[].image`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [About You Scraper API](https://github.com/piloterr/aboutyou-scraper)
- [Action Scraper API](https://github.com/piloterr/action-scraper)
- [Adidas Scraper API](https://github.com/piloterr/adidas-scraper)
- [Aeromotors Scraper API](https://github.com/piloterr/aeromotors-scraper)
- [Aldi Scraper API](https://github.com/piloterr/aldi-scraper)
- [Alibaba Scraper API](https://github.com/piloterr/alibaba-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>DealSeek is a trademark of its respective owner. This repository is not affiliated with or endorsed by DealSeek. Examples are released under the MIT license.</sub>
