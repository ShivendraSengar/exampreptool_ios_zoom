// To parse this JSON data, do
//
//     final mobileOtpVerifyParams = mobileOtpVerifyParamsFromJson(jsonString);

import 'dart:convert';

MobileOtpVerifyParams mobileOtpVerifyParamsFromJson(String str) =>
    MobileOtpVerifyParams.fromJson(json.decode(str));

String mobileOtpVerifyParamsToJson(MobileOtpVerifyParams data) =>
    json.encode(data.toJson());

class MobileOtpVerifyParams {
  String? mobile;
  String? otp;

  MobileOtpVerifyParams({
    this.mobile,
    this.otp,
  });

  factory MobileOtpVerifyParams.fromJson(Map<String, dynamic> json) =>
      MobileOtpVerifyParams(
        mobile: json["mobile"],
        otp: json["otp"],
      );

  Map<String, dynamic> toJson() => {
        "mobile": mobile,
        "otp": otp,
      };
}
