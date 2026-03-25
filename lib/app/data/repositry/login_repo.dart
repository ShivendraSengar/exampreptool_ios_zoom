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
import 'package:exam_prep_tool/app/utils/utils.dart';

abstract class LoginRepo {
  Future<DataState<LoginResponse>> auth(Loginparams param);
  Future<DataState<SignupResponse>> signup(SignupParams param);
  Future<DataState<OtpResponse>> otpverify(Otpparams param);
  Future<DataState<SendOtpResponse>> sendotprespo(SendOtpParams param);
  Future<DataState<ChangePassword>> changepassword(
      ChangepassParams param, String token);
  Future<DataState<ForgetpasswordResponse>> fogretpass(Forgetpassparams param);
  Future<DataState<CheckToken>> onedevicelogin(String token);
// Delet Account
  Future<DataState<DeleteAccount>> deleteAccount(String token, String userid);
// ///////////Moblile Login

  Future<DataState<MobileNumber>> mobileauth(MobileNumberParams param);
  Future<DataState<MobileLoginResponse>> mobilelogin(MobileLoginParams param);

  ////////////////google login

  Future<DataState<GoogleVerifyEmailResponse>> googleemailverify(
      GoogleVerifyParams param);
  // verifyotp
  Future<DataState<MobileOtpVerifyResponse>> mobileotpverify(
      MobileOtpVerifyParams param);
  Future<DataState<GenerateOtpRespnse>> generateOtp(GenerateOtpParams param);
// email verify, userupdate
  Future<DataState<UserUpdateResponse>> updateEmail(
    String token,
    UserUpdateparams param,
  );
  Future<DataState<VerifyEmailOtpResponse>> verifyEmailOtp(
    String token,
    VerifyEmailOtpParams param,
  );

  Future<DataState<RegenerateOtpResponse>> regenerateOtp(
    RegenerateOtpParams param,
  );
}
