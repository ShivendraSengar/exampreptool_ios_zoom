// To parse this JSON data, do
//
//     final regenerateOtpParams = regenerateOtpParamsFromJson(jsonString);

import 'dart:convert';

RegenerateOtpParams regenerateOtpParamsFromJson(String str) =>
    RegenerateOtpParams.fromJson(json.decode(str));

String regenerateOtpParamsToJson(RegenerateOtpParams data) =>
    json.encode(data.toJson());

class RegenerateOtpParams {
  String? mobile;

  RegenerateOtpParams({
    this.mobile,
  });

  factory RegenerateOtpParams.fromJson(Map<String, dynamic> json) =>
      RegenerateOtpParams(
        mobile: json["mobile"],
      );

  Map<String, dynamic> toJson() => {
        "mobile": mobile,
      };
}
