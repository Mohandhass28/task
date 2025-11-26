import 'dart:ui';

import 'package:dio/dio.dart';
import 'package:flutter_task/core/network/dio_client.dart';
import 'package:get/get.dart' hide FormData;

class DetailsController extends GetxController {
  final RxBool isLoading = false.obs;
  final RxString error = "".obs;
  final DioClient _api;

  DetailsController({required DioClient api}) : _api = api;

  @override
  void onInit() {
    super.onInit();
  }

  Future<void> uploadData({
    required String first_name,
    required String address,
    required String suburb,
    required String state,
    required String postcode,
    required String contact_number,
    required int role_ids,
    required int status,
  }) async {
    try {
      isLoading(true);
      print("djdkdood");
      error(""); // Clear previous errors
      final formData = FormData.fromMap({
        "first_name": first_name,
        "address": address,
        "latitude": "45.56.56.0",
        "longitude": "55.54.32.56",
        "suburb": suburb,
        "state": state,
        "postcode": postcode,
        "country": "india",
        "contact_number": contact_number,
        "role_ids": role_ids,
        "status": status,
      });
      final response = await _api.post(
        "api/personnel-details/add",
        data: formData,
      );
      print(response.data);
      Get.snackbar(
        "Success",
        "Details Uploaded successfully",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color.fromARGB(114, 193, 255, 195),
      );
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data?['message'] ?? e.message ?? "Unknown error";
      error("error: $errorMessage");
      print(e.message);
    } catch (e) {
      error("Error: ${e.toString()}");
      print("Error: ${e.toString()}");
    } finally {
      isLoading(false);
    }
  }
}
