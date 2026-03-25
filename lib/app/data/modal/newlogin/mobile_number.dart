// To parse this JSON data, do
//
//     final mobileNumber = mobileNumberFromJson(jsonString);

import 'dart:convert';

MobileNumber mobileNumberFromJson(String str) =>
    MobileNumber.fromJson(json.decode(str));

String mobileNumberToJson(MobileNumber data) => json.encode(data.toJson());

class MobileNumber {
  bool? success;
  String? msg;

  MobileNumber({
    this.success,
    this.msg,
  });

  factory MobileNumber.fromJson(Map<String, dynamic> json) => MobileNumber(
        success: json["success"],
        msg: json["msg"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "msg": msg,
      };
}
