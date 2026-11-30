/// Response models for the Text Styler API.

/// API Response wrapper.
class TextstylerResponse {
  final String status;
  final dynamic error;
  final TextstylerData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  TextstylerResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory TextstylerResponse.fromJson(Map<String, dynamic> json) => TextstylerResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? TextstylerData.fromJson(json['data']) : null,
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

/// Response data for the Text Styler API.

class TextstylerData {
  String? style;
  String? text;

  TextstylerData({
    this.style,
    this.text,
  });

  factory TextstylerData.fromJson(Map<String, dynamic> json) => TextstylerData(
      style: json['style'],
      text: json['text'],
    );
}

class TextstylerRequest {
  String text;
  String style;

  TextstylerRequest({
    required this.text,
    required this.style,
  });

  Map<String, dynamic> toJson() => {
      'text': text,
      'style': style,
    };
}
