// To parse this JSON data, do
//
//     final mobileNumberParams = mobileNumberParamsFromJson(jsonString);

import 'dart:convert';

MobileNumberParams mobileNumberParamsFromJson(String str) =>
    MobileNumberParams.fromJson(json.decode(str));

String mobileNumberParamsToJson(MobileNumberParams data) =>
    json.encode(data.toJson());

class MobileNumberParams {
  String? mobile;

  MobileNumberParams({
    this.mobile,
  });

  factory MobileNumberParams.fromJson(Map<String, dynamic> json) =>
      MobileNumberParams(
        mobile: json["mobile"],
      );

  Map<String, dynamic> toJson() => {
        "mobile": mobile,
      };
}
