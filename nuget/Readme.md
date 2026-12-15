Mutual Fund Holdings API
============

Mutual Fund Holdings returns the portfolio a mutual fund reported to the SEC on Form N-PORT: net assets, every position with its value, weight, CUSIP, ISIN, quantity and asset type, coupon and maturity for bonds, plus asset and country allocation and top-10 concentration. Look up by any share class ticker or the SEC series id.


[![NuGet version](https://img.shields.io/nuget/v/APIVerve.API.MutualFundHoldings.svg)](https://www.nuget.org/packages/APIVerve.API.MutualFundHoldings)

This is a .NET wrapper for the [Mutual Fund Holdings API](https://apiverve.com/marketplace/mutualfundholdings?utm_source=nuget&utm_medium=referral&utm_content=readme)

---

## Installation

Using the .NET CLI:
```
dotnet add package APIVerve.API.MutualFundHoldings
```

Using the Package Manager:
```
nuget install APIVerve.API.MutualFundHoldings
```

Using the Package Manager Console:
```
Install-Package APIVerve.API.MutualFundHoldings
```

From within Visual Studio:

1. Open the Solution Explorer
2. Right-click on a project within your solution
3. Click on Manage NuGet Packages
4. Click on the Browse tab and search for "APIVerve.API.MutualFundHoldings"
5. Click on the APIVerve.API.MutualFundHoldings package, select the appropriate version in the right-tab and click Install

---

## Configuration

Before using the Mutual Fund Holdings API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=nuget&utm_medium=referral&utm_content=readme)

---

## Quick Start

Here's a simple example to get you started quickly:

```csharp
using System;
using APIVerve.API.MutualFundHoldings;

class Program
{
    static async Task Main(string[] args)
    {
        // Initialize the API client
        var apiClient = new MutualFundHoldingsAPIClient("[YOUR_API_KEY]");

        var queryOptions = new MutualFundHoldingsQueryOptions {
            Ticker = "VFIAX",
            SeriesId = "S000002839",
            Cik = "884394",
            Limit = 25,
            AssetType = "EC"
        };

        // Make the API call
        try
        {
            var response = await apiClient.ExecuteAsync(queryOptions);

            if (response.Error != null)
            {
                Console.WriteLine($"API Error: {response.Error}");
            }
            else
            {
                Console.WriteLine("Success!");
                // Access response data using the strongly-typed ResponseObj properties
                Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine($"Exception: {ex.Message}");
        }
    }
}
```

---

## Usage

The Mutual Fund Holdings API documentation is found here: [https://docs.apiverve.com/ref/mutualfundholdings](https://docs.apiverve.com/ref/mutualfundholdings?utm_source=nuget&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

###### Authentication
Mutual Fund Holdings API uses API Key-based authentication. When you create an instance of the API client, you can pass your API Key as a parameter.

```csharp
// Create an instance of the API client
var apiClient = new MutualFundHoldingsAPIClient("[YOUR_API_KEY]");
```

---

## Usage Examples

### Basic Usage (Async/Await Pattern - Recommended)

The modern async/await pattern provides the best performance and code readability:

```csharp
using System;
using System.Threading.Tasks;
using APIVerve.API.MutualFundHoldings;

public class Example
{
    public static async Task Main(string[] args)
    {
        var apiClient = new MutualFundHoldingsAPIClient("[YOUR_API_KEY]");

        var queryOptions = new MutualFundHoldingsQueryOptions {
            Ticker = "VFIAX",
            SeriesId = "S000002839",
            Cik = "884394",
            Limit = 25,
            AssetType = "EC"
        };

        var response = await apiClient.ExecuteAsync(queryOptions);

        if (response.Error != null)
        {
            Console.WriteLine($"Error: {response.Error}");
        }
        else
        {
            Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
        }
    }
}
```

### Synchronous Usage

If you need to use synchronous code, you can use the `Execute` method:

```csharp
using System;
using APIVerve.API.MutualFundHoldings;

public class Example
{
    public static void Main(string[] args)
    {
        var apiClient = new MutualFundHoldingsAPIClient("[YOUR_API_KEY]");

        var queryOptions = new MutualFundHoldingsQueryOptions {
            Ticker = "VFIAX",
            SeriesId = "S000002839",
            Cik = "884394",
            Limit = 25,
            AssetType = "EC"
        };

        var response = apiClient.Execute(queryOptions);

        if (response.Error != null)
        {
            Console.WriteLine($"Error: {response.Error}");
        }
        else
        {
            Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
        }
    }
}
```

---

## Error Handling

The API client provides comprehensive error handling. Here are some examples:

### Handling API Errors

```csharp
using System;
using System.Threading.Tasks;
using APIVerve.API.MutualFundHoldings;

public class Example
{
    public static async Task Main(string[] args)
    {
        var apiClient = new MutualFundHoldingsAPIClient("[YOUR_API_KEY]");

        var queryOptions = new MutualFundHoldingsQueryOptions {
            Ticker = "VFIAX",
            SeriesId = "S000002839",
            Cik = "884394",
            Limit = 25,
            AssetType = "EC"
        };

        try
        {
            var response = await apiClient.ExecuteAsync(queryOptions);

            // Check for API-level errors
            if (response.Error != null)
            {
                Console.WriteLine($"API Error: {response.Error}");
                Console.WriteLine($"Status: {response.Status}");
                return;
            }

            // Success - use the data
            Console.WriteLine("Request successful!");
            Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
        }
        catch (ArgumentException ex)
        {
            // Invalid API key or parameters
            Console.WriteLine($"Invalid argument: {ex.Message}");
        }
        catch (System.Net.Http.HttpRequestException ex)
        {
            // Network or HTTP errors
            Console.WriteLine($"Network error: {ex.Message}");
        }
        catch (Exception ex)
        {
            // Other errors
            Console.WriteLine($"Unexpected error: {ex.Message}");
        }
    }
}
```

### Comprehensive Error Handling with Retry Logic

```csharp
using System;
using System.Threading.Tasks;
using APIVerve.API.MutualFundHoldings;

public class Example
{
    public static async Task Main(string[] args)
    {
        var apiClient = new MutualFundHoldingsAPIClient("[YOUR_API_KEY]");

        // Configure retry behavior (max 3 retries)
        apiClient.SetMaxRetries(3);        // Retry up to 3 times (default: 0, max: 3)
        apiClient.SetRetryDelay(2000);     // Wait 2 seconds between retries

        var queryOptions = new MutualFundHoldingsQueryOptions {
            Ticker = "VFIAX",
            SeriesId = "S000002839",
            Cik = "884394",
            Limit = 25,
            AssetType = "EC"
        };

        try
        {
            var response = await apiClient.ExecuteAsync(queryOptions);

            if (response.Error != null)
            {
                Console.WriteLine($"API Error: {response.Error}");
            }
            else
            {
                Console.WriteLine("Success!");
                Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
            }
        }
        catch (Exception ex)
        {
            Console.WriteLine($"Failed after retries: {ex.Message}");
        }
    }
}
```

---

## Advanced Features

### Custom Headers

Add custom headers to your requests:

```csharp
var apiClient = new MutualFundHoldingsAPIClient("[YOUR_API_KEY]");

// Add custom headers
apiClient.AddCustomHeader("X-Custom-Header", "custom-value");
apiClient.AddCustomHeader("X-Request-ID", Guid.NewGuid().ToString());

var queryOptions = new MutualFundHoldingsQueryOptions {
    Ticker = "VFIAX",
    SeriesId = "S000002839",
    Cik = "884394",
    Limit = 25,
    AssetType = "EC"
};

var response = await apiClient.ExecuteAsync(queryOptions);

// Remove a header
apiClient.RemoveCustomHeader("X-Custom-Header");

// Clear all custom headers
apiClient.ClearCustomHeaders();
```

### Request Logging

Enable logging for debugging:

```csharp
var apiClient = new MutualFundHoldingsAPIClient("[YOUR_API_KEY]", isDebug: true);

// Or use a custom logger
apiClient.SetLogger(message =>
{
    Console.WriteLine($"[LOG] {DateTime.Now:yyyy-MM-dd HH:mm:ss} - {message}");
});

var queryOptions = new MutualFundHoldingsQueryOptions {
    Ticker = "VFIAX",
    SeriesId = "S000002839",
    Cik = "884394",
    Limit = 25,
    AssetType = "EC"
};

var response = await apiClient.ExecuteAsync(queryOptions);
```

### Retry Configuration

Customize retry behavior for failed requests:

```csharp
var apiClient = new MutualFundHoldingsAPIClient("[YOUR_API_KEY]");

// Set retry options
apiClient.SetMaxRetries(3);           // Retry up to 3 times (default: 0, max: 3)
apiClient.SetRetryDelay(1500);        // Wait 1.5 seconds between retries (default: 1000ms)

var queryOptions = new MutualFundHoldingsQueryOptions {
    Ticker = "VFIAX",
    SeriesId = "S000002839",
    Cik = "884394",
    Limit = 25,
    AssetType = "EC"
};

var response = await apiClient.ExecuteAsync(queryOptions);
```

### Dispose Pattern

The API client implements `IDisposable` for proper resource cleanup:

```csharp
var queryOptions = new MutualFundHoldingsQueryOptions {
    Ticker = "VFIAX",
    SeriesId = "S000002839",
    Cik = "884394",
    Limit = 25,
    AssetType = "EC"
};

using (var apiClient = new MutualFundHoldingsAPIClient("[YOUR_API_KEY]"))
{
    var response = await apiClient.ExecuteAsync(queryOptions);
    Console.WriteLine(Newtonsoft.Json.JsonConvert.SerializeObject(response, Newtonsoft.Json.Formatting.Indented));
}
// HttpClient is automatically disposed here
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

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=nuget&utm_medium=referral&utm_content=readme).

---

## Updates
Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=nuget&utm_medium=referral&utm_content=readme) and all legal documents and agreements.

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
