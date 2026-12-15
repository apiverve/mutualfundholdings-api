# Mutual Fund Holdings API - PHP Package

Mutual Fund Holdings returns the portfolio a mutual fund reported to the SEC on Form N-PORT: net assets, every position with its value, weight, CUSIP, ISIN, quantity and asset type, coupon and maturity for bonds, plus asset and country allocation and top-10 concentration. Look up by any share class ticker or the SEC series id.

## Installation

Install via Composer:

```bash
composer require apiverve/mutualfundholdings
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Mutualfundholdings\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute([
    'ticker' => 'VFIAX',
    'seriesId' => 'S000002839',
    'cik' => '884394',
    'limit' => 25,
    'assetType' => 'EC'
]);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Mutualfundholdings\Client;
use APIVerve\Mutualfundholdings\Exceptions\APIException;
use APIVerve\Mutualfundholdings\Exceptions\ValidationException;

try {
    $response = $client->execute(['ticker' => 'VFIAX', 'seriesId' => 'S000002839', 'cik' => '884394', 'limit' => 25, 'assetType' => 'EC']);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
```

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

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/mutualfundholdings?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/mutualfundholdings?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/mutualfundholdings?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
