using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.MutualFundHoldings
{
    /// <summary>
    /// Query options for the Mutual Fund Holdings API
    /// </summary>
    public class MutualFundHoldingsQueryOptions
    {
        /// <summary>
        /// The mutual fund ticker of any share class, e.g. VFIAX, FXAIX or CPOAX.
        /// </summary>
        [JsonProperty("ticker")]
        public string Ticker { get; set; }

        /// <summary>
        /// The SEC series id of the fund, S followed by 9 digits. Use it for funds without a ticker.
        /// </summary>
        [JsonProperty("seriesId")]
        public string SeriesId { get; set; }

        /// <summary>
        /// The SEC CIK of a single-fund registrant. A trust with several funds answers with its series ids.
        /// </summary>
        [JsonProperty("cik")]
        public string Cik { get; set; }

        /// <summary>
        /// Holdings to return, largest first, 1-1000. Paid plans default to 100; the Free plan returns the 10 largest.
        /// </summary>
        [JsonProperty("limit")]
        public int? Limit { get; set; }

        /// <summary>
        /// Only holdings of one N-PORT asset category: EC (common equity), EP (preferred), DBT (debt), STIV (short-term vehicles), RA (repos), LON (loans), ABS-MBS, DE, DIR, DFE and others.
        /// </summary>
        [JsonProperty("assetType")]
        public string AssetType { get; set; }
    }
}
