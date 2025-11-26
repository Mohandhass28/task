import 'package:dio/dio.dart';
import 'package:flutter_task/core/network/dio_client.dart';
import 'package:flutter_task/presentation/home/model/apiary_user_model.dart';
import 'package:flutter_task/presentation/home/model/apiary_user_service.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeComtroller extends GetxController {
  HomeComtroller(this._api);
  Rx<ApiaryUserResponse?> apiaryUser = Rx<ApiaryUserResponse?>(null);
  final RxString error = "".obs;
  final DioClient _api;
  final RxString search = "".obs;

  List<ApiaryUser> get filtedApiaryUser =>
      apiaryUser.value?.data.where((element) {
        // If search is empty, return all users
        if (search.value.isEmpty) {
          return true;
        }
        // Filter users whose names contain the search term
        if ("${element.fullName} ${element.lastName ?? ""}"
            .toLowerCase()
            .contains(search.value.toLowerCase())) {
          return true;
        }
        return false;
      }).toList() ??
      [];

  final RxBool isLoading = false.obs;
  @override
  void onInit() {
    super.onInit();

    loadData();
    // apiaryUser =
  }

  Future<void> loadData() async {
    try {
      isLoading(true);
      error("");
      final responce = await _api.get("api/personnel-details", data: {});

      final data = ApiaryUserResponse.fromJson(responce.data);

      apiaryUser(data);
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['message'] ?? e.message ?? "Unknown error";
      error("error: $errorMessage");
      print(e);
    } catch (e) {
      print(e);
      error("Error: ${e.toString()}");
    } finally {
      isLoading(false);
    }
  }
}
