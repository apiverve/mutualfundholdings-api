# Mutual Fund Holdings API

Mutual Fund Holdings returns the portfolio a mutual fund reported to the SEC on Form N-PORT: net assets, every position with its value, weight, CUSIP, ISIN, quantity and asset type, coupon and maturity for bonds, plus asset and country allocation and top-10 concentration. Look up by any share class ticker or the SEC series id.

[![npm version](https://img.shields.io/npm/v/@apiverve/mutualfundholdings.svg)](https://www.npmjs.com/package/@apiverve/mutualfundholdings)

This is a JavaScript wrapper for the [Mutual Fund Holdings API](https://apiverve.com/marketplace/mutualfundholdings?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Installation

Using npm:
```shell
npm install @apiverve/mutualfundholdings
```

Using yarn:
```shell
yarn add @apiverve/mutualfundholdings
```

---

## Configuration

Before using the Mutual Fund Holdings API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Quick Start

[Get started with the Quick Start Guide](https://docs.apiverve.com/quickstart?utm_source=npm&utm_medium=referral&utm_content=readme)

The Mutual Fund Holdings API documentation is found here: [https://docs.apiverve.com/ref/mutualfundholdings](https://docs.apiverve.com/ref/mutualfundholdings?utm_source=npm&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```javascript
const mutualfundholdingsAPI = require('@apiverve/mutualfundholdings');
const api = new mutualfundholdingsAPI({
    api_key: '[YOUR_API_KEY]'
});
```

---

## Usage

---

### Perform Request

Using the API is simple. All you have to do is make a request. The API will return a response with the data you requested.

```javascript
var query = {
  ticker: "VFIAX",
  seriesId: "S000002839",
  cik: "884394",
  limit: 25,
  assetType: "EC"
};

api.execute(query, function (error, data) {
    if (error) {
        return console.error(error);
    } else {
        console.log(data);
    }
});
```

---

### Using Promises

You can also use promises to make requests. The API returns a promise that you can use to handle the response.

```javascript
var query = {
  ticker: "VFIAX",
  seriesId: "S000002839",
  cik: "884394",
  limit: 25,
  assetType: "EC"
};

api.execute(query)
    .then(data => {
        console.log(data);
    })
    .catch(error => {
        console.error(error);
    });
```

---

### Using Async/Await

You can also use async/await to make requests. The API returns a promise that you can use to handle the response.

```javascript
async function makeRequest() {
    var query = {
  ticker: "VFIAX",
  seriesId: "S000002839",
  cik: "884394",
  limit: 25,
  assetType: "EC"
};

    try {
        const data = await api.execute(query);
        console.log(data);
    } catch (error) {
        console.error(error);
    }
}
```

---

## Example Response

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

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## Updates

Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=npm&utm_medium=referral&utm_content=readme) and [Privacy Policy](https://apiverve.com/privacy?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
