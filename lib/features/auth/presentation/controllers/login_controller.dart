
import 'package:assignment/features/dashboard/interests_screen.dart';
import 'package:assignment/screens/success_Screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../../core/network/api_client.dart';


class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final isLoading = false.obs;

  final storage = const FlutterSecureStorage();

  Future<void> login() async {
    if (emailController.text.trim().isEmpty ||
        passwordController.text.isEmpty) {
      Get.snackbar('Error', 'Please enter email and password');
      return;
    }

    if (isLoading.value) return;

    try {
      isLoading.value = true;

      final response = await ApiClient.dio.post(
        '/auth/login',
        data: {
          'email': emailController.text.trim(),
          'password': passwordController.text,
        },
      );

      final data = response.data;

      if (data['success'] == true) {
        // Save JWT token
        await storage.write(
          key: 'auth_token',
          value: data['token'],
        );

        // Get.snackbar(
        //   'Success',
        //   'User login successfully',
        //   snackPosition: SnackPosition.BOTTOM,
        // );

        // Get.offAll(() => const InterestsScreen());
         Get.off(
           () => const SuccessScreen(
             titleText: 'Login Successful!',
             nextScreen: InterestsScreen(),
           ),
         );
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        Get.snackbar(
          'Login Failed',
          'Invalid credentials',
          snackPosition: SnackPosition.BOTTOM,
        );
      } else {
        final responseData = e.response?.data;

        final message = responseData is Map
            ? responseData['message']?.toString()
            : null;

        Get.snackbar(
          'Error',
          message ?? 'Unable to connect to server',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
