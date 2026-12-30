<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=vinatis-scraper"><img src="images/banner.png" alt="Vinatis Scraper API by Piloterr – scrape Vinatis data as JSON" width="100%"></a>
</p>

# Vinatis Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=vinatis-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Vinatis Scraper API** lets you extract public data from Vinatis as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Vinatis Product API** — Read one Vinatis wine page: price in euros, vintage, appellation, producer, grapes, stock, food pairing and description as JSON.
- **Vinatis Search API** — Search Vinatis wines by keyword or listing URL and get prices in euros, vintage, appellation, producer, score and pagination as JSON.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Vinatis Product API](#vinatis-product-api) | `/v2/vinatis/product` | 100 | Read one Vinatis wine page |
| [Vinatis Search API](#vinatis-search-api) | `/v2/vinatis/search` | 100 | Search Vinatis wines by keyword or listing URL and get prices in euros, vintage, appellation, producer, score and pagination as JSON. |

## Table of contents

- [How it works](#how-it-works)
- [Vinatis Product API](#vinatis-product-api)
- [Vinatis Search API](#vinatis-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=vinatis-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Vinatis Product API

Read one Vinatis wine page: price in euros, vintage, appellation, producer, grapes, stock, food pairing and description as JSON.

`GET | POST https://api.piloterr.com/v2/vinatis/product` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of a wine page on www.vinatis.com, starting with the wine number of four digits or more and its name. |
| `return_page_source` | boolean | — | Return the fetched HTML instead of the parsed wine. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/vinatis/product",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.vinatis.com/86093-bordeaux-clairet-2025-chateau-thieuley",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type VinatisProduct = {
  id?: string;
  url?: string;
  name?: string;
  color?: string;
  image?: string;
  price?: number;
  stock?: number;
  grapes?: string;
  rating?: number;
  region?: string;
  alcohol?: number;
  country?: string;
  summary?: string;
  vintage?: number;
  currency?: string;
  in_stock?: boolean;
  producer?: string;
  volume_l?: number;
  appellation?: string;
  description?: string;
  food_pairing?: string;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.vinatis.com/86093-bordeaux-clairet-2025-chateau-thieuley",
});

const response = await fetch(`https://api.piloterr.com/v2/vinatis/product?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as VinatisProduct;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/vinatis/product
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.vinatis.com/86093-bordeaux-clairet-2025-chateau-thieuley"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "86093",
  "url": "https://www.vinatis.com/86093-bordeaux-clairet-2025-chateau-thieuley",
  "name": "Bordeaux Clairet 2025 - Château Thieuley",
  "color": "Rosé",
  "image": "https://www.vinatis.com/113016-fine_default/bordeaux-clairet-2025-chateau-thieuley.png",
  "price": 9.8,
  "stock": 206,
  "grapes": "70% Merlot, 30% Cabernet-Sauvignon",
  "rating": 16.7,
  "region": "Bordeaux",
  "alcohol": 13.5,
  "country": "France",
  "summary": "Découvrez ce délicieux Clairet éclatant de fraîcheur.",
  "vintage": 2025,
  "currency": "EUR",
  "in_stock": true,
  "producer": "Château Thieuley",
  "volume_l": 0.75,
  "appellation": "Bordeaux Clairet",
  "description": "A mi-chemin entre le rosé et le rouge léger, ce magnifique clairet à la robe rouge cerise offre un nez très intense de fruits rouges (fra…",
  "food_pairing": "Poissons grillés (thon), viandes grillées, cuisine exotique et épicée",
  "price_display": "9,80 €"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Vinatis wine number. |
| `url` | string | URL of the wine page. |
| `name` | string | Name of the wine. |
| `color` | string | Color in French, such as Rouge, Blanc or Rosé. |
| `image` | string | URL of the bottle picture. |
| `price` | number | Price in euros. |
| `stock` | integer | Quantity available as published by the site. |
| `grapes` | string | Grape varieties with their share. |
| `rating` | number | Score out of 20. Some wines carry 0. |
| `region` | string | Wine region. |
| `alcohol` | number | Alcohol by volume, in percent. |
| `country` | string | Country of origin. |
| `summary` | string | Short sales line. |
| `vintage` | integer | Vintage year, or null. |
| `currency` | string | Always EUR. |
| `in_stock` | boolean | True when the quantity available is above zero. |
| `producer` | string | Producer name. |
| `volume_l` | number | Bottle size in litres. |
| `appellation` | string | Appellation of the wine. |
| `description` | string | Description of the wine as plain text. |
| `food_pairing` | string | Suggested dishes, or null. |
| `price_display` | string | Price formatted in French style. |

## Vinatis Search API

Search Vinatis wines by keyword or listing URL and get prices in euros, vintage, appellation, producer, score and pagination as JSON.

`GET | POST https://api.piloterr.com/v2/vinatis/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A keyword, or a search or category URL on www.vinatis.com. A wine page URL with a number of four digits or more is refused. |
| `page` | number | — | Result page, from 1. It replaces any page number present in a URL. |
| `return_page_source` | boolean | — | Return the fetched HTML instead of the parsed wines. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/vinatis/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "bordeaux",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type VinatisSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    color?: string;
    image?: string;
    price?: number;
    rating?: number;
    region?: string;
    alcohol?: number;
    summary?: string;
    vintage?: number;
    currency?: string;
    producer?: string;
    volume_l?: number;
    appellation?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "bordeaux",
});

const response = await fetch(`https://api.piloterr.com/v2/vinatis/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as VinatisSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/vinatis/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "bordeaux"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "86093",
      "url": "https://www.vinatis.com/86093-bordeaux-clairet-2025-chateau-thieuley",
      "name": "Bordeaux Clairet 2025 - Château Thieuley",
      "color": "Rosé",
      "image": "https://www.vinatis.com/113016-fine_default/bordeaux-clairet-2025-chateau-thieuley.png",
      "price": 9.8,
      "rating": 16.7,
      "region": "Bordeaux",
      "alcohol": 13.5,
      "summary": "Découvrez ce délicieux Clairet éclatant de fraîcheur.",
      "vintage": 2025,
      "currency": "EUR",
      "producer": "Château Thieuley",
      "volume_l": 0.75,
      "appellation": "Bordeaux Clairet",
      "price_display": "9,80 €"
    },
    {
      "id": "78642",
      "url": "https://www.vinatis.com/78642-bordeaux-rouge-2023-les-barricailleurs",
      "name": "Bordeaux Rouge 2023 - Les Barricailleurs",
      "color": "Rouge",
      "image": "https://www.vinatis.com/105870-fine_default/bordeaux-rouge-2023-les-barricailleurs.png",
      "price": 5.3,
      "rating": 15.6,
      "region": "Bordeaux",
      "alcohol": 13.5,
      "summary": "Découvrez le Bordeaux Les Barricailleurs, un vin fruité qui rend hommage aux anciens dockers !",
      "vintage": 2023,
      "currency": "EUR",
      "producer": "Les Barricailleurs",
      "volume_l": 0.75,
      "appellation": "Bordeaux",
      "price_display": "5,30 €"
    }
  ],
  "pagination": {
    "next": "https://www.vinatis.com/recherche?search_query=bordeaux&page=2",
    "page": 1,
    "per_page": 30,
    "total_pages": 24,
    "total_results": 704
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Wines of the page: id, name, url, price, price_display, currency, vintage, appellation, region, color, producer, volume_l, alcohol, rating, image, summary. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].color` | string |  |
| `results[].image` | string |  |
| `results[].price` | number |  |
| `results[].rating` | number |  |
| `results[].region` | string |  |
| `results[].alcohol` | number |  |
| `results[].summary` | string |  |
| `results[].vintage` | integer |  |
| `results[].currency` | string |  |
| `results[].producer` | string |  |
| `results[].volume_l` | number |  |
| `results[].appellation` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | page, per_page, total_results, total_pages and next, the URL of the following page or null. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Product | Search |
|---|---|---|
| cURL (Bash) | [`product`](examples/curl/product.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`product`](examples/php/product.php) | [`search`](examples/php/search.php) |
| C# | [`product`](examples/csharp/Product.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`product`](examples/go/product.go) | [`search`](examples/go/search.go) |
| Java | [`product`](examples/java/ProductExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`product`](examples/ruby/product.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`product`](examples/nodejs/product.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Vinatis plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=vinatis-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Vinatis?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/vinatis/product` **100**, `/v2/vinatis/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=vinatis-scraper) for plans.

### What data does the Vinatis API return?

Each endpoint returns structured JSON: **Vinatis Product** — `id`, `url`, `name`, `color`, `image`, `price`; **Vinatis Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].color`, `results[].image`.

### How do I paginate Vinatis results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Can I get the raw HTML instead of JSON?

Yes. Set `return_page_source=true` and the response becomes `{"result": "..."}` with the page source.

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

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=vinatis-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=vinatis-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=vinatis-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=vinatis-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Vinatis is a trademark of its respective owner. This repository is not affiliated with or endorsed by Vinatis. Examples are released under the MIT license.</sub>
