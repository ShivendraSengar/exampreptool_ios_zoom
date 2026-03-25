// To parse this JSON data, do
//
//     final mobileOtpVerifyResponse = mobileOtpVerifyResponseFromJson(jsonString);

import 'dart:convert';

MobileOtpVerifyResponse mobileOtpVerifyResponseFromJson(String str) =>
    MobileOtpVerifyResponse.fromJson(json.decode(str));

String mobileOtpVerifyResponseToJson(MobileOtpVerifyResponse data) =>
    json.encode(data.toJson());

class MobileOtpVerifyResponse {
  bool? success;
  String? msg;
  UserData? userData;

  MobileOtpVerifyResponse({
    this.success,
    this.msg,
    this.userData,
  });

  factory MobileOtpVerifyResponse.fromJson(Map<String, dynamic> json) =>
      MobileOtpVerifyResponse(
        success: json["success"],
        msg: json["msg"],
        userData: json["userData"] == null
            ? null
            : UserData.fromJson(json["userData"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "msg": msg,
        "userData": userData?.toJson(),
      };
}

class UserData {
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

  UserData({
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
  });

  factory UserData.fromJson(Map<String, dynamic> json) => UserData(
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
      };
}
