// To parse this JSON data, do
//
//     final verifyEmailOtpParams = verifyEmailOtpParamsFromJson(jsonString);

import 'dart:convert';

VerifyEmailOtpParams verifyEmailOtpParamsFromJson(String str) =>
    VerifyEmailOtpParams.fromJson(json.decode(str));

String verifyEmailOtpParamsToJson(VerifyEmailOtpParams data) =>
    json.encode(data.toJson());

class VerifyEmailOtpParams {
  String? email;
  String? otp;

  VerifyEmailOtpParams({
    this.email,
    this.otp,
  });

  factory VerifyEmailOtpParams.fromJson(Map<String, dynamic> json) =>
      VerifyEmailOtpParams(
        email: json["email"],
        otp: json["otp"],
      );

  Map<String, dynamic> toJson() => {
        "email": email,
        "otp": otp,
      };
}
