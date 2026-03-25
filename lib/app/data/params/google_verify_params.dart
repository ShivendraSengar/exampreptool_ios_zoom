// To parse this JSON data, do
//
//     final googleVerifyParams = googleVerifyParamsFromJson(jsonString);

import 'dart:convert';

GoogleVerifyParams googleVerifyParamsFromJson(String str) =>
    GoogleVerifyParams.fromJson(json.decode(str));

String googleVerifyParamsToJson(GoogleVerifyParams data) =>
    json.encode(data.toJson());

class GoogleVerifyParams {
  String? email;

  GoogleVerifyParams({
    this.email,
  });

  factory GoogleVerifyParams.fromJson(Map<String, dynamic> json) =>
      GoogleVerifyParams(
        email: json["email"],
      );

  Map<String, dynamic> toJson() => {
        "email": email,
      };
}
