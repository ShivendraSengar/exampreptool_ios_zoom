// To parse this JSON data, do
//
//     final googleVerifyEmailResponse = googleVerifyEmailResponseFromJson(jsonString);

import 'dart:convert';

GoogleVerifyEmailResponse googleVerifyEmailResponseFromJson(String str) =>
    GoogleVerifyEmailResponse.fromJson(json.decode(str));

String googleVerifyEmailResponseToJson(GoogleVerifyEmailResponse data) =>
    json.encode(data.toJson());

class GoogleVerifyEmailResponse {
  bool? success;
  String? msg;
  Data? data;
  int? maxConnectingTime;

  GoogleVerifyEmailResponse({
    this.success,
    this.msg,
    this.data,
    this.maxConnectingTime,
  });

  factory GoogleVerifyEmailResponse.fromJson(Map<String, dynamic> json) =>
      GoogleVerifyEmailResponse(
        success: json["success"],
        msg: json["msg"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
        maxConnectingTime: json["maxConnectingTime"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "msg": msg,
        "data": data?.toJson(),
        "maxConnectingTime": maxConnectingTime,
      };
}

class Data {
  String? id;
  String? referral;
  String? userType;
  String? name;
  String? email;
  String? token;
  String? mobile;
  String? eligible;
  String? isSubscribe;

  Data({
    this.id,
    this.referral,
    this.userType,
    this.name,
    this.email,
    this.token,
    this.mobile,
    this.eligible,
    this.isSubscribe,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["_id"],
        referral: json["referral"],
        userType: json["userType"],
        name: json["name"],
        email: json["email"],
        token: json["token"],
        mobile: json["mobile"],
        eligible: json["eligible"],
        isSubscribe: json["isSubscribe"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "referral": referral,
        "userType": userType,
        "name": name,
        "email": email,
        "token": token,
        "mobile": mobile,
        "eligible": eligible,
        "isSubscribe": isSubscribe,
      };
}
