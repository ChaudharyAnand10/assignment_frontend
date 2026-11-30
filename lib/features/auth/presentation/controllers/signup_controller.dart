
import 'package:assignment/screens/success_Screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart';

import '../../../../core/network/api_client.dart';
import '../screens/login_screen.dart';

class SignupController extends GetxController {
  final name = TextEditingController();
  final phone = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final confirmPassword = TextEditingController();

  final showPassword = false.obs;
  final acceptedTerms = false.obs;
  final isLoading = false.obs;

  Future<void> createAccount() async {
    if (name.text.trim().isEmpty ||
        phone.text.trim().isEmpty ||
        email.text.trim().isEmpty ||
        password.text.isEmpty ||
        confirmPassword.text.isEmpty) {
      Get.snackbar('Error', 'Please fill all fields');
      return;
    }

    if (password.text != confirmPassword.text) {
      Get.snackbar('Error', 'Passwords do not match');
      return;
    }

    if (!acceptedTerms.value) {
      Get.snackbar('Error', 'Please accept Terms and Conditions');
      return;
    }

    if (isLoading.value) return;

    try {
      isLoading.value = true;

      final response = await ApiClient.dio.post(
        '/auth/signup',
        data: {
          'fullName': name.text.trim(),
          'phone': phone.text.trim(),
          'email': email.text.trim(),
          'password': password.text,
        },
      );

      if (response.statusCode == 201 &&
          response.data['success'] == true) {
        // Get.snackbar(
        //   'Success',
        //   'User created successfully',
        //   snackPosition: SnackPosition.BOTTOM,
        // );

        // Get.off(() => const LoginPage());

        Get.off(
           () => const SuccessScreen(
             titleText: 'ACCOUNT CREATED SUCCESSFULLY!',
             nextScreen: LoginPage(),
           ),
         );
      }
    } on DioException catch (e) {
      final message = e.response?.data?['message'] ??
          'Unable to connect to server';

      Get.snackbar(
        'Signup Failed',
        message,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    name.dispose();
    phone.dispose();
    email.dispose();
    password.dispose();
    confirmPassword.dispose();
    super.onClose();
  }
}
