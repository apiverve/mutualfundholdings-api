# [Mutual Fund Holdings API](https://apiverve.com/marketplace/mutualfundholdings?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)

Mutual Fund Holdings returns the portfolio a mutual fund reported to the SEC on Form N-PORT: net assets, every position with its value, weight, CUSIP, ISIN, quantity and asset type, coupon and maturity for bonds, plus asset and country allocation and top-10 concentration. Look up by any share class ticker or the SEC series id.

The Mutual Fund Holdings API provides a simple, reliable way to integrate mutual fund holdings functionality into your applications. Built for developers who need production-ready mutual fund holdings capabilities without the complexity of building from scratch.

**[View API Details →](https://apiverve.com/marketplace/mutualfundholdings?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![API Status](https://img.shields.io/badge/Status-Active-green.svg)](https://apiverve.com/marketplace/mutualfundholdings?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
[![Method](https://img.shields.io/badge/Method-GET-blue.svg)](#)
[![Platform](https://img.shields.io/badge/Platform-Multi--Platform-orange.svg)](#installation)

**Available on:**
[![npm](https://img.shields.io/badge/npm-CB3837?style=flat&logo=npm&logoColor=white)](https://www.npmjs.com/package/@apiverve/mutualfundholdings)
[![NuGet](https://img.shields.io/badge/NuGet-004880?style=flat&logo=nuget&logoColor=white)](https://www.nuget.org/packages/APIVerve.API.MutualFundHoldings)
[![PyPI](https://img.shields.io/badge/PyPI-3776AB?style=flat&logo=python&logoColor=white)](https://pypi.org/project/apiverve-mutualfundholdings/)
[![RubyGems](https://img.shields.io/badge/RubyGems-E9573F?style=flat&logo=rubygems&logoColor=white)](https://rubygems.org/gems/apiverve_mutualfundholdings)
[![Packagist](https://img.shields.io/badge/Packagist-F28D1A?style=flat&logo=packagist&logoColor=white)](https://packagist.org/packages/apiverve/mutualfundholdings)
[![Go](https://img.shields.io/badge/Go-00ADD8?style=flat&logo=go&logoColor=white)](#-go)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)](https://pub.dev/packages/apiverve_mutualfundholdings)
[![JitPack](https://img.shields.io/badge/JitPack-2E7D32?style=flat&logo=android&logoColor=white)](#-android-jitpack)

---

## Quick Start

### Using JavaScript

```javascript
async function callMutualFundHoldingsAPI() {
    try {
        const params = new URLSearchParams({
            ticker: 'VFIAX',
            seriesId: 'S000002839',
            cik: '884394'
        });

        const response = await fetch(`https://api.apiverve.com/v1/mutualfundholdings?${params}`, {
            method: 'GET',
            headers: {
                'x-api-key': 'YOUR_API_KEY_HERE'
            }
        });

        const data = await response.json();
        console.log(data);
    } catch (error) {
        console.error('Error:', error);
    }
}

callMutualFundHoldingsAPI();
```

### Using cURL

```bash
curl -X GET "https://api.apiverve.com/v1/mutualfundholdings?ticker=VFIAX&seriesId=S000002839&cik=884394" \
  -H "x-api-key: YOUR_API_KEY_HERE"
```

**Get your API key:** [https://apiverve.com](https://apiverve.com)

**📁 For more examples, see the [examples folder](./examples/)**

---

## Installation

Choose your preferred programming language:

### 📦 NPM (JavaScript/Node.js)

```bash
npm install @apiverve/mutualfundholdings
```

[**View NPM Package →**](https://www.npmjs.com/package/@apiverve/mutualfundholdings) | [**Package Code →**](./npm/)

---

### 🔷 NuGet (.NET/C#)

```bash
dotnet add package APIVerve.API.MutualFundHoldings
```

[**View NuGet Package →**](https://www.nuget.org/packages/APIVerve.API.MutualFundHoldings) | [**Package Code →**](./nuget/)

---

### 🐍 Python (PyPI)

```bash
pip install apiverve-mutualfundholdings
```

[**View PyPI Package →**](https://pypi.org/project/apiverve-mutualfundholdings/) | [**Package Code →**](./python/)

---

### 💎 Ruby (RubyGems)

```bash
gem install apiverve_mutualfundholdings
```

[**View RubyGems Package →**](https://rubygems.org/gems/apiverve_mutualfundholdings) | [**Package Code →**](./ruby/)

---

### 🐘 PHP (Packagist)

```bash
composer require apiverve/mutualfundholdings
```

[**View Packagist Package →**](https://packagist.org/packages/apiverve/mutualfundholdings) | [**Package Code →**](./php/)

---

### 🎯 Dart (pub.dev)

```bash
dart pub add apiverve_mutualfundholdings
```

[**View pub.dev Package →**](https://pub.dev/packages/apiverve_mutualfundholdings) | [**Package Code →**](./dart/)

---

### 🤖 Android (JitPack)

```gradle
implementation 'com.github.apiverve:mutualfundholdings-api:1.0.0'
```

[**Package Code →**](./android/)

---

### 🐹 Go

```bash
go get github.com/apiverve/mutualfundholdings-api/go
```

[**Package Code →**](./go/)

---

## Why Use This API?

| Feature | Benefit |
|---------|---------|
| **Multi-language SDKs** | Native packages for JavaScript, Python, C#, Go, and Android |
| **Simple Integration** | Single API key authentication, consistent response format |
| **Production Ready** | 99.9% uptime SLA, served from 24 global regions |
| **Comprehensive Docs** | Full examples, OpenAPI spec, and dedicated support |

---

## Documentation

- 🏠 **API Home:** [Mutual Fund Holdings API](https://apiverve.com/marketplace/mutualfundholdings?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 📚 **API Reference:** [docs.apiverve.com/ref/mutualfundholdings](https://docs.apiverve.com/ref/mutualfundholdings)
- 📖 **OpenAPI Spec:** [openapi.yaml](./openapi.yaml)
- 💡 **Examples:** [examples/](./examples/)

---

## What Can You Build?

The Mutual Fund Holdings API is commonly used for:

- **Web Applications** - Add mutual fund holdings features to your frontend or backend
- **Mobile Apps** - Native SDKs for Android development
- **Automation** - Integrate with n8n, Zapier, or custom workflows
- **SaaS Products** - Enhance your product with mutual fund holdings capabilities
- **Data Pipelines** - Process and analyze data at scale

---

## API Reference

### Authentication
All requests require an API key in the header:
```
x-api-key: YOUR_API_KEY_HERE
```

Get your API key: [https://apiverve.com](https://apiverve.com)

### Response Format

Every APIVerve endpoint returns the same envelope — check `status`, then read `data`:

```json
{
  "status": "ok",
  "error": null,
  "data": { ... }
}
```

### Example Response

A real response from the Mutual Fund Holdings API:

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "ticker": "CPOAX",
    "fundName": "Morgan Stanley Insight Fund",
    "registrantName": "Morgan Stanley Insight Fund",
    "cik": 1002427,
    "seriesId": "S000002337",
    "lei": "54930088ZHK6FN0CHD61",
    "shareClassTickers": [
      "CPOAX",
      "CPOCX",
      "CPODX",
      "MCRTX",
      "MSCMX",
      "MBIRX"
    ],
    "reportDate": "2026-09-30",
    "fiscalYearEnd": "2026-12-31",
    "filingDate": "2026-11-25",
    "formType": "NPORT-P",
    "totalNetAssets": 1121529231.3,
    "totalAssets": 1140974731.68,
    "totalLiabilities": 19445500.38,
    "holdingsCount": 44,
    "holdingsReturned": 5,
    "topTenConcentration": 60.5185,
    "assetAllocation": [
      {
        "assetType": "Equity (common)",
        "assetTypeCode": "EC",
        "percentOfNetAssets": 95.5287
      },
      {
        "assetType": "Short-term investment vehicle",
        "assetTypeCode": "STIV",
        "percentOfNetAssets": 3.3346
      },
      {
        "assetType": "Equity (preferred)",
        "assetTypeCode": "EP",
        "percentOfNetAssets": 2.533
      },
      {
        "assetType": "Repurchase agreement",
        "assetTypeCode": "RA",
        "percentOfNetAssets": 0.1648
      },
      {
        "assetType": "Derivative (foreign exchange)",
        "assetTypeCode": "DFE",
        "percentOfNetAssets": 0.0507
      },
      {
        "assetType": "Derivative (equity)",
        "assetTypeCode": "DE",
        "percentOfNetAssets": 0.0292
      }
    ],
    "countryAllocation": [
      {
        "country": "US",
        "percentOfNetAssets": 83.3309
      },
      {
        "country": "GB",
        "percentOfNetAssets": 7.8096
      },
      {
        "country": "CA",
        "percentOfNetAssets": 6.04
      },
      {
        "country": "BM",
        "percentOfNetAssets": 4.4607
      }
    ],
    "holdings": [
      {
        "name": "Cloudflare Inc",
        "title": "Cloudflare Inc",
        "ticker": null,
        "cusip": "18915M107",
        "isin": "US18915M1071",
        "lei": "5493007DY18BGNLDWU14",
        "assetType": "Equity (common)",
        "assetTypeCode": "EC",
        "value": 157341455.04,
        "percentOfNetAssets": 14.0292,
        "quantity": 453068,
        "quantityUnit": "shares",
        "currency": "USD",
        "country": "US",
        "position": "Long",
        "maturityDate": null,
        "couponRate": null
      },
      {
        "name": "Royalty Pharma PLC",
        "title": "Royalty Pharma PLC",
        "ticker": null,
        "cusip": null,
        "isin": "GB00BMVP7Y09",
        "lei": "549300FGFN7VOK8BZR03",
        "assetType": "Equity (common)",
        "assetTypeCode": "EC",
        "value": 87586804.72,
        "percentOfNetAssets": 7.8096,
        "quantity": 1500802,
        "quantityUnit": "shares",
        "currency": "USD",
        "country": "GB",
        "position": "Long",
        "maturityDate": null,
        "couponRate": null
      },
      {
        "name": "Tesla Inc",
        "title": "Tesla Inc",
        "ticker": null,
        "cusip": "88160R101",
        "isin": "US88160R1014",
        "lei": "54930043XZGB27CTOV49",
        "assetType": "Equity (common)",
        "assetTypeCode": "EC",
        "value": 61191597.03,
        "percentOfNetAssets": 5.4561,
        "quantity": 172463,
        "quantityUnit": "shares",
        "currency": "USD",
        "country": "US",
        "position": "Long",
        "maturityDate": null,
        "couponRate": null
      },
      {
        "name": "Affirm Holdings Inc",
        "title": "Affirm Holdings Inc",
        "ticker": null,
        "cusip": "00827B106",
        "isin": "US00827B1061",
        "lei": "529900LZI7FSF8IS2V41",
        "assetType": "Equity (common)",
        "assetTypeCode": "EC",
        "value": 60312276.01,
        "percentOfNetAssets": 5.3777,
        "quantity": 871187,
        "quantityUnit": "shares",
        "currency": "USD",
        "country": "US",
        "position": "Long",
        "maturityDate": null,
        "couponRate": null
      },
      {
        "name": "Space Exploration Technologies Corp",
        "title": "Space Exploration Technologies Corp",
        "ticker": null,
        "cusip": "84615Q103",
        "isin": "US84615Q1031",
        "lei": "549300B9WLO96RQCXP87",
        "assetType": "Equity (common)",
        "assetTypeCode": "EC",
        "value": 58560080.5,
        "percentOfNetAssets": 5.2214,
        "quantity": 388175,
        "quantityUnit": "shares",
        "currency": "USD",
        "country": "US",
        "position": "Long",
        "maturityDate": null,
        "couponRate": null
      }
    ],
    "filingUrl": "https://www.sec.gov/Archives/edgar/data/1002427/000141036826123243/"
  }
}
```

---

## Support & Community

- 🏠 **API Home**: [Mutual Fund Holdings API](https://apiverve.com/marketplace/mutualfundholdings?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 💬 **Support**: [https://apiverve.com/contact](https://apiverve.com/contact)
- 🐛 **Issues**: [GitHub Issues](../../issues)
- 📖 **Documentation**: [https://docs.apiverve.com](https://docs.apiverve.com)
- 🌐 **Website**: [https://apiverve.com](https://apiverve.com)

---

## Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

---

## Security

For security concerns, please review our [Security Policy](SECURITY.md).

---

## License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

---

## Acknowledgments

Built with ❤️ by [APIVerve](https://apiverve.com)

Copyright © 2026 APIVerve. All rights reserved.
