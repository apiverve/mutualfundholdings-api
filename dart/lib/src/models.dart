/// Response models for the Mutual Fund Holdings API.

/// API Response wrapper.
class MutualfundholdingsResponse {
  final String status;
  final dynamic error;
  final MutualfundholdingsData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  MutualfundholdingsResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory MutualfundholdingsResponse.fromJson(Map<String, dynamic> json) => MutualfundholdingsResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? MutualfundholdingsData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Mutual Fund Holdings API.

class MutualfundholdingsData {
  String? ticker;
  String? fundName;
  String? registrantName;
  num? cik;
  String? seriesId;
  String? lei;
  List<String>? shareClassTickers;
  String? reportDate;
  String? fiscalYearEnd;
  String? filingDate;
  String? formType;
  num? totalNetAssets;
  num? totalAssets;
  num? totalLiabilities;
  num? holdingsCount;
  num? holdingsReturned;
  num? topTenConcentration;
  List<MutualfundholdingsDataAssetallocationItem>? assetAllocation;
  List<MutualfundholdingsDataCountryallocationItem>? countryAllocation;
  List<MutualfundholdingsDataHoldingsItem>? holdings;
  String? filingUrl;

  MutualfundholdingsData({
    this.ticker,
    this.fundName,
    this.registrantName,
    this.cik,
    this.seriesId,
    this.lei,
    this.shareClassTickers,
    this.reportDate,
    this.fiscalYearEnd,
    this.filingDate,
    this.formType,
    this.totalNetAssets,
    this.totalAssets,
    this.totalLiabilities,
    this.holdingsCount,
    this.holdingsReturned,
    this.topTenConcentration,
    this.assetAllocation,
    this.countryAllocation,
    this.holdings,
    this.filingUrl,
  });

  factory MutualfundholdingsData.fromJson(Map<String, dynamic> json) => MutualfundholdingsData(
      ticker: json['ticker'],
      fundName: json['fundName'],
      registrantName: json['registrantName'],
      cik: json['cik'],
      seriesId: json['seriesId'],
      lei: json['lei'],
      shareClassTickers: (json['shareClassTickers'] as List?)?.cast<String>(),
      reportDate: json['reportDate'],
      fiscalYearEnd: json['fiscalYearEnd'],
      filingDate: json['filingDate'],
      formType: json['formType'],
      totalNetAssets: json['totalNetAssets'],
      totalAssets: json['totalAssets'],
      totalLiabilities: json['totalLiabilities'],
      holdingsCount: json['holdingsCount'],
      holdingsReturned: json['holdingsReturned'],
      topTenConcentration: json['topTenConcentration'],
      assetAllocation: (json['assetAllocation'] as List?)?.map((e) => MutualfundholdingsDataAssetallocationItem.fromJson(e)).toList(),
      countryAllocation: (json['countryAllocation'] as List?)?.map((e) => MutualfundholdingsDataCountryallocationItem.fromJson(e)).toList(),
      holdings: (json['holdings'] as List?)?.map((e) => MutualfundholdingsDataHoldingsItem.fromJson(e)).toList(),
      filingUrl: json['filingUrl'],
    );
}

class MutualfundholdingsDataAssetallocationItem {
  String? assetType;
  String? assetTypeCode;
  num? percentOfNetAssets;

  MutualfundholdingsDataAssetallocationItem({
    this.assetType,
    this.assetTypeCode,
    this.percentOfNetAssets,
  });

  factory MutualfundholdingsDataAssetallocationItem.fromJson(Map<String, dynamic> json) => MutualfundholdingsDataAssetallocationItem(
      assetType: json['assetType'],
      assetTypeCode: json['assetTypeCode'],
      percentOfNetAssets: json['percentOfNetAssets'],
    );
}

class MutualfundholdingsDataCountryallocationItem {
  String? country;
  num? percentOfNetAssets;

  MutualfundholdingsDataCountryallocationItem({
    this.country,
    this.percentOfNetAssets,
  });

  factory MutualfundholdingsDataCountryallocationItem.fromJson(Map<String, dynamic> json) => MutualfundholdingsDataCountryallocationItem(
      country: json['country'],
      percentOfNetAssets: json['percentOfNetAssets'],
    );
}

class MutualfundholdingsDataHoldingsItem {
  String? name;
  String? title;
  dynamic ticker;
  String? cusip;
  String? isin;
  String? lei;
  String? assetType;
  String? assetTypeCode;
  num? value;
  num? percentOfNetAssets;
  num? quantity;
  String? quantityUnit;
  String? currency;
  String? country;
  String? position;
  dynamic maturityDate;
  dynamic couponRate;

  MutualfundholdingsDataHoldingsItem({
    this.name,
    this.title,
    this.ticker,
    this.cusip,
    this.isin,
    this.lei,
    this.assetType,
    this.assetTypeCode,
    this.value,
    this.percentOfNetAssets,
    this.quantity,
    this.quantityUnit,
    this.currency,
    this.country,
    this.position,
    this.maturityDate,
    this.couponRate,
  });

  factory MutualfundholdingsDataHoldingsItem.fromJson(Map<String, dynamic> json) => MutualfundholdingsDataHoldingsItem(
      name: json['name'],
      title: json['title'],
      ticker: json['ticker'],
      cusip: json['cusip'],
      isin: json['isin'],
      lei: json['lei'],
      assetType: json['assetType'],
      assetTypeCode: json['assetTypeCode'],
      value: json['value'],
      percentOfNetAssets: json['percentOfNetAssets'],
      quantity: json['quantity'],
      quantityUnit: json['quantityUnit'],
      currency: json['currency'],
      country: json['country'],
      position: json['position'],
      maturityDate: json['maturityDate'],
      couponRate: json['couponRate'],
    );
}

class MutualfundholdingsRequest {
  String? ticker;
  String? seriesId;
  String? cik;
  int? limit;
  String? assetType;

  MutualfundholdingsRequest({
    this.ticker,
    this.seriesId,
    this.cik,
    this.limit,
    this.assetType,
  });

  Map<String, dynamic> toJson() => {
      if (ticker != null) 'ticker': ticker,
      if (seriesId != null) 'seriesId': seriesId,
      if (cik != null) 'cik': cik,
      if (limit != null) 'limit': limit,
      if (assetType != null) 'assetType': assetType,
    };
}
