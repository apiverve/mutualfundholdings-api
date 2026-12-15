declare module '@apiverve/mutualfundholdings' {
  export interface mutualfundholdingsOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface mutualfundholdingsResponse {
    status: string;
    error: string | null;
    data: MutualFundHoldingsData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface MutualFundHoldingsData {
      ticker:              null | string;
      fundName:            null | string;
      registrantName:      null | string;
      cik:                 number | null;
      seriesID:            null | string;
      lei:                 null | string;
      shareClassTickers:   (null | string)[];
      reportDate:          Date | null;
      fiscalYearEnd:       Date | null;
      filingDate:          Date | null;
      formType:            null | string;
      totalNetAssets:      number | null;
      totalAssets:         number | null;
      totalLiabilities:    number | null;
      holdingsCount:       number | null;
      holdingsReturned:    number | null;
      topTenConcentration: number | null;
      assetAllocation:     AssetAllocation[];
      countryAllocation:   CountryAllocation[];
      holdings:            Holding[];
      filingURL:           null | string;
  }
  
  interface AssetAllocation {
      assetType:          null | string;
      assetTypeCode:      null | string;
      percentOfNetAssets: number | null;
  }
  
  interface CountryAllocation {
      country:            null | string;
      percentOfNetAssets: number | null;
  }
  
  interface Holding {
      name:               null | string;
      title:              null | string;
      ticker:             null;
      cusip:              null | string;
      isin:               null | string;
      lei:                null | string;
      assetType:          null | string;
      assetTypeCode:      null | string;
      value:              number | null;
      percentOfNetAssets: number | null;
      quantity:           number | null;
      quantityUnit:       null | string;
      currency:           null | string;
      country:            null | string;
      position:           null | string;
      maturityDate:       null;
      couponRate:         null;
  }

  export default class mutualfundholdingsWrapper {
    constructor(options: mutualfundholdingsOptions);

    execute(callback: (error: any, data: mutualfundholdingsResponse | null) => void): Promise<mutualfundholdingsResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: mutualfundholdingsResponse | null) => void): Promise<mutualfundholdingsResponse>;
    execute(query?: Record<string, any>): Promise<mutualfundholdingsResponse>;
  }
}
