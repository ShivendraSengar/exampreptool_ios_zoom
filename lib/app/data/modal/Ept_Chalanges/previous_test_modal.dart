// To parse this JSON data, do
//
//     final previousTestResponsemodal = previousTestResponsemodalFromJson(jsonString);

import 'dart:convert';

PreviousTestResponsemodal previousTestResponsemodalFromJson(String str) =>
    PreviousTestResponsemodal.fromJson(json.decode(str));

String previousTestResponsemodalToJson(PreviousTestResponsemodal data) =>
    json.encode(data.toJson());

class PreviousTestResponsemodal {
  int? code;
  bool? success;
  String? message;
  List<PreviousTest>? data;

  PreviousTestResponsemodal({
    this.code,
    this.success,
    this.message,
    this.data,
  });

  factory PreviousTestResponsemodal.fromJson(Map<String, dynamic> json) =>
      PreviousTestResponsemodal(
        code: json["code"],
        success: json["success"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<PreviousTest>.from(
                json["data"]!.map((x) => PreviousTest.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "code": code,
        "success": success,
        "message": message,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class PreviousTest {
  String? id;
  String? testName;
  String? testType;
  List<CourseId>? courseId;
  List<String>? subject;
  List<String>? questionType;
  String? questionSubType;
  List<Question>? questions;
  String? title;
  int? totalMarks;
  TimeData? timeData;
  String? status;
  String? hide;
  String? download;
  int? priority;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  String? attempted;
  TimeData? ansTimeData;

  PreviousTest({
    this.id,
    this.testName,
    this.testType,
    this.courseId,
    this.subject,
    this.questionType,
    this.questionSubType,
    this.questions,
    this.title,
    this.totalMarks,
    this.timeData,
    this.status,
    this.hide,
    this.download,
    this.priority,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.attempted,
    this.ansTimeData,
  });

  factory PreviousTest.fromJson(Map<String, dynamic> json) => PreviousTest(
        id: json["_id"],
        testName: json["testName"],
        testType: json["testType"],
        courseId: json["courseId"] == null
            ? []
            : List<CourseId>.from(
                json["courseId"]!.map((x) => CourseId.fromJson(x))),
        subject: json["subject"] == null
            ? []
            : List<String>.from(json["subject"]!.map((x) => x)),
        questionType: json["questionType"] == null
            ? []
            : List<String>.from(json["questionType"]!.map((x) => x)),
        questionSubType: json["questionSubType"],
        questions: json["questions"] == null
            ? []
            : List<Question>.from(
                json["questions"]!.map((x) => Question.fromJson(x))),
        title: json["title"],
        totalMarks: json["totalMarks"],
        timeData: json["timeData"] == null
            ? null
            : TimeData.fromJson(json["timeData"]),
        status: json["status"],
        hide: json["hide"],
        download: json["download"],
        priority: json["priority"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        attempted: json["attempted"],
        ansTimeData: json["ansTimeData"] == null
            ? null
            : TimeData.fromJson(json["ansTimeData"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "testName": testName,
        "testType": testType,
        "courseId": courseId == null
            ? []
            : List<dynamic>.from(courseId!.map((x) => x.toJson())),
        "subject":
            subject == null ? [] : List<dynamic>.from(subject!.map((x) => x)),
        "questionType": questionType == null
            ? []
            : List<dynamic>.from(questionType!.map((x) => x)),
        "questionSubType": questionSubType,
        "questions": questions == null
            ? []
            : List<dynamic>.from(questions!.map((x) => x.toJson())),
        "title": title,
        "totalMarks": totalMarks,
        "timeData": timeData?.toJson(),
        "status": status,
        "hide": hide,
        "download": download,
        "priority": priority,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "attempted": attempted,
        "ansTimeData": ansTimeData?.toJson(),
      };
}

class TimeData {
  String? rawStartDate;
  DateTime? startTimeString;
  double? usedTime;
  int? duration;
  DateTime? endTimeString;

  TimeData({
    this.rawStartDate,
    this.startTimeString,
    this.usedTime,
    this.duration,
    this.endTimeString,
  });

  factory TimeData.fromJson(Map<String, dynamic> json) => TimeData(
        rawStartDate: json["rawStartDate"],
        startTimeString: json["startTimeString"] == null
            ? null
            : DateTime.parse(json["startTimeString"]),
        usedTime: json["usedTime"]?.toDouble(),
        duration: json["duration"],
        endTimeString: json["endTimeString"] == null
            ? null
            : DateTime.parse(json["endTimeString"]),
      );

  Map<String, dynamic> toJson() => {
        "rawStartDate": rawStartDate,
        "startTimeString": startTimeString?.toIso8601String(),
        "usedTime": usedTime,
        "duration": duration,
        "endTimeString": endTimeString?.toIso8601String(),
      };
}

class CourseId {
  String? id;
  String? name;
  String? cost;
  String? courseType;

  CourseId({
    this.id,
    this.name,
    this.cost,
    this.courseType,
  });

  factory CourseId.fromJson(Map<String, dynamic> json) => CourseId(
        id: json["_id"],
        name: json["name"],
        cost: json["cost"],
        courseType: json["courseType"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "name": name,
        "cost": cost,
        "courseType": courseType,
      };
}

class Question {
  String? id;
  String? question;
  String? questionImage;
  String? type;
  List<Option>? options;
  Explanation? explanation;
  String? subject;
  String? title;
  int? marks;
  double? negativeMarks;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;
  String? questionId;

  Question({
    this.id,
    this.question,
    this.questionImage,
    this.type,
    this.options,
    this.explanation,
    this.subject,
    this.title,
    this.marks,
    this.negativeMarks,
    this.createdAt,
    this.updatedAt,
    this.v,
    this.questionId,
  });

  factory Question.fromJson(Map<String, dynamic> json) => Question(
        id: json["_id"],
        question: json["question"],
        questionImage: json["questionImage"],
        type: json["type"],
        options: json["options"] == null
            ? []
            : List<Option>.from(
                json["options"]!.map((x) => Option.fromJson(x))),
        explanation: json["explanation"] == null
            ? null
            : Explanation.fromJson(json["explanation"]),
        subject: json["subject"],
        title: json["title"],
        marks: json["marks"],
        negativeMarks: json["negativeMarks"]?.toDouble(),
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        questionId: json["questionId"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "question": question,
        "questionImage": questionImage,
        "type": type,
        "options": options == null
            ? []
            : List<dynamic>.from(options!.map((x) => x.toJson())),
        "explanation": explanation?.toJson(),
        "subject": subject,
        "title": title,
        "marks": marks,
        "negativeMarks": negativeMarks,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "questionId": questionId,
      };
}

class Explanation {
  String? text;
  String? image;
  String? video;

  Explanation({
    this.text,
    this.image,
    this.video,
  });

  factory Explanation.fromJson(Map<String, dynamic> json) => Explanation(
        text: json["text"],
        image: json["image"],
        video: json["video"],
      );

  Map<String, dynamic> toJson() => {
        "text": text,
        "image": image,
        "video": video,
      };
}

class Option {
  String? option;
  int? optionType;
  String? optionImage;
  String? id;

  Option({
    this.option,
    this.optionType,
    this.optionImage,
    this.id,
  });

  factory Option.fromJson(Map<String, dynamic> json) => Option(
        option: json["option"],
        optionType: json["optionType"],
        optionImage: json["optionImage"],
        id: json["_id"],
      );

  Map<String, dynamic> toJson() => {
        "option": option,
        "optionType": optionType,
        "optionImage": optionImage,
        "_id": id,
      };
}
