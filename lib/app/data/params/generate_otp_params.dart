// To parse this JSON data, do
//
//     final generateOtpParams = generateOtpParamsFromJson(jsonString);

import 'dart:convert';

GenerateOtpParams generateOtpParamsFromJson(String str) =>
    GenerateOtpParams.fromJson(json.decode(str));

String generateOtpParamsToJson(GenerateOtpParams data) =>
    json.encode(data.toJson());

class GenerateOtpParams {
  String? mobile;

  GenerateOtpParams({
    this.mobile,
  });

  factory GenerateOtpParams.fromJson(Map<String, dynamic> json) =>
      GenerateOtpParams(
        mobile: json["mobile"],
      );

  Map<String, dynamic> toJson() => {
        "mobile": mobile,
      };
}
