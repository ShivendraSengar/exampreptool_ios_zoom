import 'dart:io';

import 'package:exam_prep_tool/app/data/modal/change_password.dart';
import 'package:exam_prep_tool/app/data/modal/delete_account_modal.dart';
import 'package:exam_prep_tool/app/data/modal/login_response/login_response.dart';
import 'package:exam_prep_tool/app/data/modal/newlogin/generate_otp_response.dart';
import 'package:exam_prep_tool/app/data/modal/newlogin/google_verify.dart';
import 'package:exam_prep_tool/app/data/modal/newlogin/mibile_login_response.dart';
import 'package:exam_prep_tool/app/data/modal/newlogin/mobile_number.dart';
import 'package:exam_prep_tool/app/data/modal/newlogin/mobile_otp_verify.dart';
import 'package:exam_prep_tool/app/data/modal/newlogin/regenerate_otp_response.dart';
import 'package:exam_prep_tool/app/data/modal/newlogin/user_update_response.dart';
import 'package:exam_prep_tool/app/data/modal/newlogin/verify_email_otp_response.dart';
import 'package:exam_prep_tool/app/data/modal/one_device_login.dart';
import 'package:exam_prep_tool/app/data/modal/otp_response/otp_response.dart';
import 'package:exam_prep_tool/app/data/modal/signup/forget_password_response.dart';
import 'package:exam_prep_tool/app/data/modal/signup/send_otp_response.dart';
import 'package:exam_prep_tool/app/data/params/changepass_params.dart';
import 'package:exam_prep_tool/app/data/params/forgetpassparams.dart';
import 'package:exam_prep_tool/app/data/params/generate_otp_params.dart';
import 'package:exam_prep_tool/app/data/params/google_verify_params.dart';
import 'package:exam_prep_tool/app/data/params/loginparams.dart';
import 'package:exam_prep_tool/app/data/params/mobile_login_params.dart';
import 'package:exam_prep_tool/app/data/params/mobile_num-params.dart';
import 'package:exam_prep_tool/app/data/params/mobile_otp_verfyparams.dart';
import 'package:exam_prep_tool/app/data/params/otpparams.dart';
import 'package:exam_prep_tool/app/data/params/regenerate_otp_params.dart';
import 'package:exam_prep_tool/app/data/params/send_otp_params.dart';
import 'package:exam_prep_tool/app/data/params/signup_params.dart';
import 'package:exam_prep_tool/app/data/modal/signup/signup_response.dart';
import 'package:exam_prep_tool/app/data/params/user_update_params.dart';
import 'package:exam_prep_tool/app/data/params/verify_email_optparams.dart';
import 'package:exam_prep_tool/app/data/repositry/login_repo.dart';
import 'package:exam_prep_tool/app/utils/utils.dart';
import 'package:dio/dio.dart';

class LoginRepoImpl implements LoginRepo {
  @override
  Future<DataState<LoginResponse>> auth(Loginparams param) async {
    try {
      var httpresponse = await CommonRepository.getApiService().auth(param);
      if (httpresponse.response.statusCode == HttpStatus.ok) {
        print("asss${httpresponse.data.toJson()}");
        return DataSuccess(httpresponse.data);
      }
      return DataFailed(DioError(
          requestOptions: httpresponse.response.requestOptions,
          error: httpresponse.response.statusMessage,
          response: httpresponse.response,
          type: DioErrorType.cancel));
    } on DioError catch (e) {
      return DataFailed(e);
    }
  }

  @override
  Future<DataState<SignupResponse>> signup(SignupParams param) async {
    try {
      final httpresponse = await CommonRepository.getApiService().signup(param);
      if (httpresponse.response.statusCode == HttpStatus.ok) {
        return DataSuccess(httpresponse.data);
      }
      return DataFailed(DioError(
          requestOptions: httpresponse.response.requestOptions,
          error: httpresponse.response.statusMessage,
          response: httpresponse.response,
          type: DioErrorType.cancel));
    } on DioError catch (e) {
      return DataFailed(e);
    }
  }

  @override
  Future<DataState<OtpResponse>> otpverify(Otpparams param) async {
    try {
      final httpresponse =
          await CommonRepository.getApiService().otpverify(param);
      if (httpresponse.response.statusCode == HttpStatus.ok) {
        return DataSuccess(httpresponse.data);
      }
      return DataFailed(DioError(
          requestOptions: httpresponse.response.requestOptions,
          error: httpresponse.response.statusMessage,
          response: httpresponse.response,
          type: DioErrorType.cancel));
    } on DioError catch (e) {
      return DataFailed(e);
    }
  }

  @override
  Future<DataState<SendOtpResponse>> sendotprespo(SendOtpParams param) async {
    try {
      final httpresponse =
          await CommonRepository.getApiService().sendotprespo(param);
      if (httpresponse.response.statusCode == HttpStatus.ok) {
        return DataSuccess(httpresponse.data);
      }
      return DataFailed(DioError(
          requestOptions: httpresponse.response.requestOptions,
          error: httpresponse.response.statusMessage,
          response: httpresponse.response,
          type: DioErrorType.cancel));
    } on DioError catch (e) {
      return DataFailed(e);
    }
  }

  @override
  Future<DataState<ForgetpasswordResponse>> fogretpass(
      Forgetpassparams param) async {
    try {
      final httpresponse =
          await CommonRepository.getApiService().fogretpass(param);
      if (httpresponse.response.statusCode == HttpStatus.ok) {
        return DataSuccess(httpresponse.data);
      }
      return DataFailed(DioError(
          requestOptions: httpresponse.response.requestOptions,
          error: httpresponse.response.statusMessage,
          response: httpresponse.response,
          type: DioErrorType.cancel));
    } on DioError catch (e) {
      return DataFailed(e);
    }
  }

  @override
  Future<DataState<ChangePassword>> changepassword(
      ChangepassParams param, token) async {
    try {
      final httpresponse =
          await CommonRepository.getApiService().changepassword(token, param);
      if (httpresponse.response.statusCode == HttpStatus.ok) {
        return DataSuccess(httpresponse.data);
      }
      return DataFailed(DioError(
          requestOptions: httpresponse.response.requestOptions,
          error: httpresponse.response.statusMessage,
          response: httpresponse.response,
          type: DioErrorType.cancel));
    } on DioError catch (e) {
      return DataFailed(e);
    }
  }

  @override
  Future<DataState<CheckToken>> onedevicelogin(String token) async {
    try {
      final httpresponse =
          await CommonRepository.getApiService().onedevicelogin(token);
      if (httpresponse.response.statusCode == HttpStatus.ok) {
        return DataSuccess(httpresponse.data);
      }
      return DataFailed(DioError(
          requestOptions: httpresponse.response.requestOptions,
          response: httpresponse.response,
          error: httpresponse.response.statusMessage,
          type: DioErrorType.cancel));
    } on DioError catch (e) {
      return DataFailed(e);
    }
  }

// Delete Account

  @override
  Future<DataState<DeleteAccount>> deleteAccount(
      String token, String userid) async {
    try {
      final httpresponse =
          await CommonRepository.getApiService().deleteAccount(token, userid);
      if (httpresponse.response.statusCode == HttpStatus.ok) {
        return DataSuccess(httpresponse.data);
      }
      return DataFailed(DioError(
          requestOptions: httpresponse.response.requestOptions,
          response: httpresponse.response,
          error: httpresponse.response.statusMessage,
          type: DioErrorType.cancel));
    } on DioError catch (e) {
      return DataFailed(e);
    }
  }

  @override
  Future<DataState<MobileNumber>> mobileauth(MobileNumberParams param) async {
    try {
      var httpresponse =
          await CommonRepository.getApiService().mobileauth(param);
      if (httpresponse.response.statusCode == HttpStatus.ok) {
        print("asss${httpresponse.data.toJson()}");
        return DataSuccess(httpresponse.data);
      }
      return DataFailed(DioError(
          requestOptions: httpresponse.response.requestOptions,
          error: httpresponse.response.statusMessage,
          response: httpresponse.response,
          type: DioErrorType.cancel));
    } on DioError catch (e) {
      return DataFailed(e);
    }
  }

  @override
  Future<DataState<MobileLoginResponse>> mobilelogin(
      MobileLoginParams param) async {
    try {
      var httpresponse =
          await CommonRepository.getApiService().mobilelogin(param);
      if (httpresponse.response.statusCode == HttpStatus.ok) {
        print("asss${httpresponse.data.toJson()}");
        return DataSuccess(httpresponse.data);
      }
      return DataFailed(DioError(
          requestOptions: httpresponse.response.requestOptions,
          error: httpresponse.response.statusMessage,
          response: httpresponse.response,
          type: DioErrorType.cancel));
    } on DioError catch (e) {
      return DataFailed(e);
    }
  }

  ////////////////////////google infoo
  @override
  Future<DataState<GoogleVerifyEmailResponse>> googleemailverify(
      GoogleVerifyParams param) async {
    try {
      var httpresponse =
          await CommonRepository.getApiService().googleemailverify(param);
      if (httpresponse.response.statusCode == HttpStatus.ok) {
        return DataSuccess(httpresponse.data);
      }
      return DataFailed(DioException(
          requestOptions: httpresponse.response.requestOptions,
          error: httpresponse.response.statusMessage,
          response: httpresponse.response,
          type: DioExceptionType.cancel));
    } on DioException catch (e) {
      return DataFailed(e);
    }
  }

  @override
  Future<DataState<MobileOtpVerifyResponse>> mobileotpverify(
      MobileOtpVerifyParams param) async {
    try {
      var httpresponse =
          await CommonRepository.getApiService().mobileotpverify(param);
      if (httpresponse.response.statusCode == HttpStatus.ok) {
        return DataSuccess(httpresponse.data);
      }
      return DataFailed(DioException(
          requestOptions: httpresponse.response.requestOptions,
          error: httpresponse.response.statusMessage,
          response: httpresponse.response,
          type: DioExceptionType.cancel));
    } on DioException catch (e) {
      return DataFailed(e);
    }
  }

  @override
  Future<DataState<GenerateOtpRespnse>> generateOtp(
      GenerateOtpParams param) async {
    try {
      var httpresponse =
          await CommonRepository.getApiService().generateOtp(param);
      if (httpresponse.response.statusCode == HttpStatus.ok) {
        return DataSuccess(httpresponse.data);
      }
      return DataFailed(DioException(
          requestOptions: httpresponse.response.requestOptions,
          error: httpresponse.response.statusMessage,
          response: httpresponse.response,
          type: DioExceptionType.cancel));
    } on DioException catch (e) {
      return DataFailed(e);
    }
  }

  @override
  Future<DataState<UserUpdateResponse>> updateEmail(
    token,
    UserUpdateparams param,
  ) async {
    try {
      final httpresponse = await CommonRepository.getApiService().updateEmail(
        token,
        param,
      );
      if (httpresponse.response.statusCode == HttpStatus.ok) {
        return DataSuccess(httpresponse.data);
      }
      return DataFailed(DioError(
          requestOptions: httpresponse.response.requestOptions,
          error: httpresponse.response.statusMessage,
          response: httpresponse.response,
          type: DioErrorType.cancel));
    } on DioError catch (e) {
      return DataFailed(e);
    }
  }

  @override
  Future<DataState<VerifyEmailOtpResponse>> verifyEmailOtp(
    token,
    VerifyEmailOtpParams param,
  ) async {
    try {
      final httpresponse =
          await CommonRepository.getApiService().verifyEmailOtp(
        token,
        param,
      );
      if (httpresponse.response.statusCode == HttpStatus.ok) {
        return DataSuccess(httpresponse.data);
      }
      return DataFailed(DioError(
          requestOptions: httpresponse.response.requestOptions,
          error: httpresponse.response.statusMessage,
          response: httpresponse.response,
          type: DioErrorType.cancel));
    } on DioError catch (e) {
      return DataFailed(e);
    }
  }

  @override
  Future<DataState<RegenerateOtpResponse>> regenerateOtp(
      RegenerateOtpParams param) async {
    try {
      final httpresponse = await CommonRepository.getApiService().regenerateOtp(
        param,
      );
      if (httpresponse.response.statusCode == HttpStatus.ok) {
        return DataSuccess(httpresponse.data);
      }
      return DataFailed(DioError(
          requestOptions: httpresponse.response.requestOptions,
          error: httpresponse.response.statusMessage,
          response: httpresponse.response,
          type: DioErrorType.cancel));
    } on DioError catch (e) {
      return DataFailed(e);
    }
  }
}
