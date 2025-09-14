import 'package:dio/dio.dart';
import 'package:restaurant_calorie/features/edit_profile/data/models/update_user_response.dart';
import 'package:retrofit/retrofit.dart';
import '../../features/edit_profile/data/models/update_profile_request.dart';
import '../../features/edit_profile/data/models/update_user_request.dart';
import '../../features/forget_password/data/models/forgot_password_request_body.dart';
import '../../features/forget_password/data/models/forgot_password_response.dart';
import '../../features/home/data/models/ads_response.dart';
import '../../features/reset_password/data/models/reset_password_request_body.dart';
import '../../features/reset_password/data/models/reset_password_response.dart';
import '../../features/login/data/models/login_request_body.dart';
import '../../features/login/data/models/login_response.dart';
import '../../features/signup/data/models/signup_request_body.dart';
import '../../features/signup/data/models/signup_response.dart';
import '../shared/profile/models/create_profile_request_body.dart';
import '../shared/profile/models/profile_response.dart';
import 'api_constants.dart';

part 'api_service.g.dart';

@RestApi(baseUrl: ApiConstants.baseUrl)
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  @POST(ApiConstants.register)
  Future<SignupResponse> register(@Body() SignupRequestBody body);

  @POST(ApiConstants.login)
  Future<LoginResponse> login(@Body() LoginRequestBody body);

  @POST(ApiConstants.forgotPassword)
  Future<ForgotPasswordResponse> forgotPassword(@Body() ForgotPasswordRequestBody body);

  @POST(ApiConstants.resetPassword)
  Future<ResetPasswordResponse> resetPassword(@Body() ResetPasswordRequestBody body);

  @PUT('${ApiConstants.auth}/{id}')
  @Extra({"requiresAuth": true})
  Future<UpdateUserResponse> updateUser(@Body() UpdateUserRequest body, @Path('id') String id);

  @GET(ApiConstants.ads)
  Future<AdsResponse> getAds();

  @POST(ApiConstants.profile)
  @Extra({"requiresAuth": true})
  Future<ProfileResponse> createProfile(@Body() CreateProfileRequestBody body);

  @GET(ApiConstants.profile)
  @Extra({"requiresAuth": true})
  Future<ProfileResponse> getProfile();

  @PUT(ApiConstants.profile)
  @Extra({"requiresAuth": true})
  Future<ProfileResponse> updateProfile(@Body() UpdateProfileRequest body);
}
