// To parse this JSON data, do
//
//     final regenerateOtpResponse = regenerateOtpResponseFromJson(jsonString);

import 'dart:convert';

RegenerateOtpResponse regenerateOtpResponseFromJson(String str) =>
    RegenerateOtpResponse.fromJson(json.decode(str));

String regenerateOtpResponseToJson(RegenerateOtpResponse data) =>
    json.encode(data.toJson());

class RegenerateOtpResponse {
  bool? success;
  String? msg;

  RegenerateOtpResponse({
    this.success,
    this.msg,
  });

  factory RegenerateOtpResponse.fromJson(Map<String, dynamic> json) =>
      RegenerateOtpResponse(
        success: json["success"],
        msg: json["msg"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "msg": msg,
      };
}
