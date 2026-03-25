import 'package:exam_prep_tool/app/data/modal/Ept_Chalanges/get_analysis_modal.dart';
import 'package:exam_prep_tool/app/data/modal/Ept_Chalanges/previous_test_modal.dart';
import 'package:exam_prep_tool/app/data/modal/Referralmodal/account_refferal_modal.dart';
import 'package:exam_prep_tool/app/data/modal/Referralmodal/check_referralcode_modal.dart';
import 'package:exam_prep_tool/app/data/modal/Referralmodal/subscription_referal_modal.dart';
import 'package:exam_prep_tool/app/data/modal/buycourses_modal.dart';
import 'package:exam_prep_tool/app/data/modal/categories_filterdata.dart';
import 'package:exam_prep_tool/app/data/modal/change_password.dart';
import 'package:exam_prep_tool/app/data/modal/circulam_lists/circulam_modal.dart';
import 'package:exam_prep_tool/app/data/modal/course.dart';
import 'package:exam_prep_tool/app/data/modal/courses_category.dart';
import 'package:exam_prep_tool/app/data/modal/delete_account_modal.dart';
import 'package:exam_prep_tool/app/data/modal/generateNewtoken/generate_new_token.dart';
import 'package:exam_prep_tool/app/data/modal/live_lectures_list.dart';
import 'package:exam_prep_tool/app/data/modal/newlogin/generate_otp_response.dart';
import 'package:exam_prep_tool/app/data/modal/newlogin/google_verify.dart';
import 'package:exam_prep_tool/app/data/modal/newlogin/mibile_login_response.dart';
import 'package:exam_prep_tool/app/data/modal/newlogin/mobile_number.dart';
import 'package:exam_prep_tool/app/data/modal/newlogin/mobile_otp_verify.dart';
import 'package:exam_prep_tool/app/data/modal/newlogin/regenerate_otp_response.dart';
import 'package:exam_prep_tool/app/data/modal/newlogin/user_update_response.dart';
import 'package:exam_prep_tool/app/data/modal/newlogin/verify_email_otp_response.dart';
import 'package:exam_prep_tool/app/data/modal/notes_filterlist/notes_fiterlist.dart';
import 'package:exam_prep_tool/app/data/modal/one_device_login.dart';
import 'package:exam_prep_tool/app/data/modal/profile/edit_profile.dart';
import 'package:exam_prep_tool/app/data/modal/login_response/login_response.dart';
import 'package:exam_prep_tool/app/data/modal/otp_response/otp_response.dart';
import 'package:exam_prep_tool/app/data/modal/payments_modal.dart';
import 'package:exam_prep_tool/app/data/modal/profile/profile_updated.dart';
import 'package:exam_prep_tool/app/data/modal/signup/forget_password_response.dart';
import 'package:exam_prep_tool/app/data/modal/subjectfilterlist/subjectfilter.dart';
import 'package:exam_prep_tool/app/data/modal/test_series/random_question_testseries.dart';
import 'package:exam_prep_tool/app/data/modal/test_series/submit_testseries_modal.dart';
import 'package:exam_prep_tool/app/data/modal/test_series/view_answerdetail_page_modal.dart';
import 'package:exam_prep_tool/app/data/modal/test_series/weekley_testSeries_modal.dart';
import 'package:exam_prep_tool/app/data/modal/verify_payments.dart';
import 'package:exam_prep_tool/app/data/modal/vidio_lecturesresponse/get_exam_id.dart';
import 'package:exam_prep_tool/app/data/modal/vidio_lecturesresponse/vidio_lecturesresponse.dart';
import 'package:exam_prep_tool/app/data/modal/signup/send_otp_response.dart';
import 'package:exam_prep_tool/app/data/modal/signup/signup_response.dart';
import 'package:exam_prep_tool/app/utils/const.dart';
import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
part 'app_apis.g.dart';

@RestApi(baseUrl: baseUrl)
abstract class AppApis {
  factory AppApis(Dio dio, {String baseUrl}) = _AppApis;
  @POST('user/login')
  // ignore: avoid_types_as_parameter_names
  Future<HttpResponse<LoginResponse>> auth(@Body() loginparams);
  @POST('user/generateOTP')
  Future<HttpResponse<SignupResponse>> signup(@Body() sendOtpResponse);
  @POST('user/verifyOTP')
  Future<HttpResponse<OtpResponse>> otpverify(@Body() otpparams);
  @POST('user/forgot-password')
  Future<HttpResponse<ForgetpasswordResponse>> fogretpass(
      @Body() forgetpassparams);
  @POST('user/password-reset')
  Future<HttpResponse<ChangePassword>> changepassword(
      @Header("Authorization") String token, @Body() changepassParams);
  @POST('user/send-passwordOTP')
  Future<HttpResponse<SendOtpResponse>> sendotprespo(@Body() sendOtpParams);
  @GET('course')
  Future<HttpResponse<Courses>> getcourses(
    @Query("userId") String userId,
    @Query("sort") String sortedby,
  );
  @GET("uploadData/list")
  Future<HttpResponse<VidioLecturesresponse>> getList(
    @Query("exam") String exam,
    //@Query("subject") String subject,
    //@Query("uploadType") String uploadType,
  );
  //// get exam id
  @GET("course")
  Future<HttpResponse<GetExamid>> getexamid();
  @GET("uploadData/list")
  Future<HttpResponse<VidioLecturesresponse>> getvidioList(
    @Query("exam") String exam,
    @Query("subject") String subject,
    @Query("uploadType") String uploadType,
    @Query("sort") String sortedby,
  );

  @POST('payment/pay')
  Future<HttpResponse<Payments>> payments(
      @Header("Authorization") String token, @Body() paymentParams);
  @POST('payment/purchase')
  Future<HttpResponse<Verifypayments>> verifypayments(@Body() verifypayment);
  @GET("courseBuy/check/{id}")
  Future<HttpResponse<BuyCourses>> checkCourseBuy(@Path("id") String userId);
  @GET("user/edit/{userId}")
  Future<HttpResponse<EditProfile>> editUser(
    @Path("userId") String userId,
    @Header("Authorization") String token,
  );
  @POST('user/update')
  Future<HttpResponse<ProfileUpdated>> updateProfile(
    @Body() updateProfileParams,
    @Header("Authorization") String token,
  );
  @GET('courseCategory/list')
  Future<HttpResponse<CoursesCategory>> getCoursescategory(
    @Query("sort") String sortedby,
  );

  //categoryfilter
  @GET('course')
  Future<HttpResponse<CategoriesFilter>> getFiltercategory(
    @Query("userId") String userId,
    @Query("category") String category,
  );
  @GET('user/checkToken')
  Future<HttpResponse<CheckToken>> onedevicelogin(
    @Header("Authorization") String token,
  );

  @GET('liveChannel/list')
  Future<HttpResponse<Livechnalelist>> livelectureslist(
    @Query('courseId') String id,
  );
  @GET('courseModule/list')
  Future<HttpResponse<CirculamModalList>> circulimdatalist(
    @Query('courseId') String id,
  );
  // accountr referral

  @GET('user/referred/{userId}')
  Future<HttpResponse<AccounteferralModal>> referraldatalist(
    @Path("userId") String userId,
    @Header("Authorization") String token,
  );
  // courseBuy/listByReferral/ept586sub
  @GET('courseBuy/listByReferral/{referID}')
  Future<HttpResponse<SubscriptioneferralModal>> subscriptionreferrallist(
    @Path("referID") String referID,
    @Header("Authorization") String token,
  );
  @GET('user/check-referral/{referalID}')
  Future<HttpResponse<CheckReferralcode>> checkreferrallist(
    @Path("referalID") String referalID,
    @Query("userId") String userId,
    @Header("Authorization") String token,
  );
  //////////////////// testSeries

  @GET('test')
  Future<HttpResponse<WeeklyTestseriesModal>> weeklytestseries(
    @Query("subject") String subject,
    @Query("courseId") String courseid,
    @Query("userId") String userid,
    @Query("status") String status,
  );
  //test/id/668b8c6d024fee047e44b9a1
  @GET('test/id/{testId}')
  Future<HttpResponse<RandomQuestionTestseriesModal>> randomqueslist(
    @Path("testId") String testId,
  );
  //SumitAnswerForTestSeies
  @POST('testAnswer/create')
  Future<HttpResponse<SubmitTestseriesModal>> testSeriesAnswer(
      @Header("Authorization") String token, @Body() submitAnswerparams);

  // view solution
  @GET('testAnswer')
  Future<HttpResponse<ViewAnswerDetailModal>> viewAnswerdetail(
    @Query("userId") String userid,
    @Query("testId") String testid,
  );
  // filter subject list
  @GET('subject/list')
  Future<HttpResponse<SubjectfilterlistModal>> getsSubjectfilterlist(
    @Query("sort") String sortedby,
  );
  // filter notes and pyqs
  @GET("uploadData/list-upload")
  Future<HttpResponse<PyqandNotesfilter>> getpyqlist(
    @Query("subject") String subject,
    @Query("uploadType") String uploadType,
  );
  // Delete account Api

  @GET("/user/delete/{id}")
  Future<HttpResponse<DeleteAccount>> deleteAccount(
    @Header("Authorization") String token,
    @Path("id") String userId,
  );

  // Ept Chalanges
  @GET("testAnswer/rank")
  Future<HttpResponse<GetAnalysisModal>> getAnalysis(
      @Header("Authorization") String token,
      @Query("userId") String userId,
      @Query("subject") String subject,
      @Query("courseId") String courseID);

  @GET("test")
  Future<HttpResponse<PreviousTestResponsemodal>> getPreviousTest(
      @Header("Authorization") String token,
      @Query("type") String type,
      @Query("userId") String userId,
      @Query("status") String status);
/////////////Mobile Login
  @POST("user/login-mobile/sendOTP")
  Future<HttpResponse<MobileNumber>> mobileauth(@Body() mobileparams);
  @POST("user/mobile-login")
  Future<HttpResponse<MobileLoginResponse>> mobilelogin(
      @Body() mobileLoginParams);

  ///////////////////////Google verify
  @POST("user/auth/google/callback")
  Future<HttpResponse<GoogleVerifyEmailResponse>> googleemailverify(
      @Body() googleverifyparams);

  @POST('user/verifyMobileOTP')
  Future<HttpResponse<MobileOtpVerifyResponse>> mobileotpverify(
      @Body() mobileotpparams);

  @POST('user/generateOTP')
  Future<HttpResponse<GenerateOtpRespnse>> generateOtp(@Body() generateotp);

  // update
  @POST('user/update')
  Future<HttpResponse<UserUpdateResponse>> updateEmail(
    @Header("Authorization") String token,
    @Body() params,
  );
  @POST('user/verifyEmailOTP')
  Future<HttpResponse<VerifyEmailOtpResponse>> verifyEmailOtp(
    @Header("Authorization") String token,
    @Body() params,
  );

  @POST('user/regenerateOTP')
  Future<HttpResponse<RegenerateOtpResponse>> regenerateOtp(
    @Body() params,
  );

  ///////generate new token
  @GET('liveChannel/newToken/{userId}')
  Future<HttpResponse<GenerateNewTokenModal>> generateNewtoken(
    @Query("userId") String userId,
    @Header("Authorization") String token,
  );
}

// https://devapi.exampreptool.com/api/user/regenerateOTP
