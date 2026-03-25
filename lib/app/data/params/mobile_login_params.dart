// To parse this JSON data, do
//
//     final mobileLoginParams = mobileLoginParamsFromJson(jsonString);

import 'dart:convert';

MobileLoginParams mobileLoginParamsFromJson(String str) =>
    MobileLoginParams.fromJson(json.decode(str));

String mobileLoginParamsToJson(MobileLoginParams data) =>
    json.encode(data.toJson());

class MobileLoginParams {
  String? mobile;
  String? otp;

  MobileLoginParams({
    this.mobile,
    this.otp,
  });

  factory MobileLoginParams.fromJson(Map<String, dynamic> json) =>
      MobileLoginParams(
        mobile: json["mobile"],
        otp: json["otp"],
      );

  Map<String, dynamic> toJson() => {
        "mobile": mobile,
        "otp": otp,
      };
}
