import "package:dio/dio.dart";
import "package:flutter_task/core/network/dio_client.dart";
import "package:flutter_task/presentation/auth/model/auth_model.dart";
import "package:get/get.dart" hide FormData;
import "package:shared_preferences/shared_preferences.dart";

class AuthController extends GetxController {
  final RxString _authToken = "".obs;
  final RxString error = "".obs;
  final Rx<AuthResponce?> authResponce = Rx<AuthResponce?>(null);

  final SharedPreferences _sharedPref;

  final RxBool isLoading = false.obs;
  final RxBool isRemember = false.obs;
  final DioClient _api;

  bool get isAuthenticated => _authToken.value.isNotEmpty;

  AuthController(this._api, {required SharedPreferences sharedPref})
    : _sharedPref = sharedPref;

  @override
  void onInit() {
    super.onInit();
    final String? token = _sharedPref.getString("token");
    if (token != null) {
      _authToken(token);
      _api.setAuthorizationHeader(token);
    }
  }

  Future<void> login(String email, String password, bool ifRemember) async {
    try {
      isLoading(true);
      error(""); // Clear previous errors

      // Create form data with the actual user inputs
      final formData = FormData.fromMap({
        "email": email,
        "password": password,
        "mob_user": "1",
      });

      final response = await _api.post(
        "api/login",
        data: formData,
      );
      final apiResponseModel = AuthResponce.fromMap(response.data);
      authResponce(apiResponseModel);
      final token = apiResponseModel.accessToken;
      if (token.isNotEmpty) {
        _authToken(token);
        if (ifRemember) {
          await _sharedPref.setString("email", token);
        }
        await _sharedPref.setString("token", token);
        _api.setAuthorizationHeader(token);
      } else {
        error("Login failed with status: ${response.statusCode}");
      }
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['message'] ?? e.message ?? "Unknown error";
      error("error: $errorMessage");
    } catch (e) {
      error("Error: ${e.toString()}");
    } finally {
      isLoading(false);
    }
  }

  Future<void> logout() async {
    _authToken("");
    _api.clearAuthorizationHeader();
    await _sharedPref.remove("token");
    authResponce(null);
  }
}
