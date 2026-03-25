// To parse this JSON data, do
//
//     final getAnalysisModal = getAnalysisModalFromJson(jsonString);

import 'dart:convert';

GetAnalysisModal getAnalysisModalFromJson(String str) =>
    GetAnalysisModal.fromJson(json.decode(str));

String getAnalysisModalToJson(GetAnalysisModal data) =>
    json.encode(data.toJson());

class GetAnalysisModal {
  int? code;
  bool? success;
  String? message;
  Data? data;

  GetAnalysisModal({
    this.code,
    this.success,
    this.message,
    this.data,
  });

  factory GetAnalysisModal.fromJson(Map<String, dynamic> json) =>
      GetAnalysisModal(
        code: json["code"],
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "success": success,
        "message": message,
        "data": data?.toJson(),
      };
}

class Data {
  int? total;
  int? userRank;
  int? totalQuestions;
  int? attemptedQuestions;
  int? correctAnswers;
  int? wrongAnswers;

  Data({
    this.total,
    this.userRank,
    this.totalQuestions,
    this.attemptedQuestions,
    this.correctAnswers,
    this.wrongAnswers,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        total: json["total"],
        userRank: json["userRank"],
        totalQuestions: json["totalQuestions"],
        attemptedQuestions: json["attemptedQuestions"],
        correctAnswers: json["correctAnswers"],
        wrongAnswers: json["wrongAnswers"],
      );

  Map<String, dynamic> toJson() => {
        "total": total,
        "userRank": userRank,
        "totalQuestions": totalQuestions,
        "attemptedQuestions": attemptedQuestions,
        "correctAnswers": correctAnswers,
        "wrongAnswers": wrongAnswers,
      };
}

// https://devapi.exampreptool.com/api/testAnswer/rank?userId=65264c047c81192c260c24b8&subject=Computer%20Organization%20and%20Architechture
