// To parse this JSON data, do
//
//     final mobileLoginResponse = mobileLoginResponseFromJson(jsonString);

import 'dart:convert';

MobileLoginResponse mobileLoginResponseFromJson(String str) =>
    MobileLoginResponse.fromJson(json.decode(str));

String mobileLoginResponseToJson(MobileLoginResponse data) =>
    json.encode(data.toJson());

class MobileLoginResponse {
  bool? success;
  String? msg;
  MobileResponse? data;
  int? maxConnectingTime;

  MobileLoginResponse({
    this.success,
    this.msg,
    this.data,
    this.maxConnectingTime,
  });

  factory MobileLoginResponse.fromJson(Map<String, dynamic> json) =>
      MobileLoginResponse(
        success: json["success"],
        msg: json["msg"],
        data:
            json["data"] == null ? null : MobileResponse.fromJson(json["data"]),
        maxConnectingTime: json["maxConnectingTime"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "msg": msg,
        "data": data?.toJson(),
        "maxConnectingTime": maxConnectingTime,
      };
}

class MobileResponse {
  String? id;
  String? referral;
  String? exam;
  String? userType;
  String? name;
  String? email;
  String? branch;
  String? token;
  String? mobile;
  String? eligible;
  String? isSubscribe;
  String? device;

  MobileResponse({
    this.id,
    this.referral,
    this.exam,
    this.userType,
    this.name,
    this.email,
    this.branch,
    this.token,
    this.mobile,
    this.eligible,
    this.isSubscribe,
    this.device,
  });

  factory MobileResponse.fromJson(Map<String, dynamic> json) => MobileResponse(
        id: json["_id"],
        referral: json["referral"],
        exam: json["exam"],
        userType: json["userType"],
        name: json["name"],
        email: json["email"],
        branch: json["branch"],
        token: json["token"],
        mobile: json["mobile"],
        eligible: json["eligible"],
        isSubscribe: json["isSubscribe"],
        device: json["device"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "referral": referral,
        "exam": exam,
        "userType": userType,
        "name": name,
        "email": email,
        "branch": branch,
        "token": token,
        "mobile": mobile,
        "eligible": eligible,
        "isSubscribe": isSubscribe,
        "device": device,
      };
}
