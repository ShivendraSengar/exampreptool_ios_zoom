// To parse this JSON data, do
//
//     final generateOtpRespnse = generateOtpRespnseFromJson(jsonString);

import 'dart:convert';

GenerateOtpRespnse generateOtpRespnseFromJson(String str) =>
    GenerateOtpRespnse.fromJson(json.decode(str));

String generateOtpRespnseToJson(GenerateOtpRespnse data) =>
    json.encode(data.toJson());

class GenerateOtpRespnse {
  bool? success;
  String? msg;

  GenerateOtpRespnse({
    this.success,
    this.msg,
  });

  factory GenerateOtpRespnse.fromJson(Map<String, dynamic> json) =>
      GenerateOtpRespnse(
        success: json["success"],
        msg: json["msg"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "msg": msg,
      };
}
