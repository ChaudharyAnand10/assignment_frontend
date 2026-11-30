import 'package:assignment/core/network/api_client.dart';
import 'package:assignment/features/profile/models/user_profile_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  final storage = const FlutterSecureStorage();

  final Rxn<UserProfileModel> user = Rxn<UserProfileModel>();

  final isLoading = false.obs;
  final errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();

    print('PROFILE CONTROLLER INITIALIZED');

    getUserProfile();
  }

  Future<void> getUserProfile() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      print('Fetching profile...');

      // Step 1: Read token
      final token = await storage.read(key: 'auth_token');

      print('TOKEN EXISTS: ${token != null && token.isNotEmpty}');

      if (token == null || token.isEmpty) {
        errorMessage.value = 'Please login to continue';
        return;
      }

      // Step 2: API request
      final response = await ApiClient.dio.get(
        '/auth/me',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
          },
        ),
      );

      print('PROFILE STATUS: ${response.statusCode}');
      print('PROFILE RESPONSE: ${response.data}');

      // Step 3: Parse response
      final responseData = Map<String, dynamic>.from(response.data);

      if (responseData['success'] == true) {
        final data = Map<String, dynamic>.from(responseData['data']);

        user.value = UserProfileModel.fromJson(data);

        print('USER PROFILE LOADED: ${user.value?.fullName}');
      } else {
        errorMessage.value =
            responseData['message']?.toString() ??
            'Unable to fetch profile';
      }
    } on DioException catch (e) {
      print('DIO ERROR TYPE: ${e.type}');
      print('DIO ERROR MESSAGE: ${e.message}');
      print('DIO ERROR RESPONSE: ${e.response?.data}');
      print('DIO STATUS CODE: ${e.response?.statusCode}');

      final responseData = e.response?.data;

      if (responseData is Map) {
        errorMessage.value =
            responseData['message']?.toString() ??
            'Something went wrong';
      } else {
        errorMessage.value = 'Unable to connect to server';
      }
    } catch (e) {
      print('PROFILE ERROR: $e');

      errorMessage.value = 'Something went wrong. Please try again';
    } finally {
      isLoading.value = false;
    }
  }
}