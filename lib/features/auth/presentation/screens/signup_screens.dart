
import 'package:assignment/features/auth/presentation/controllers/signup_controller.dart';
import 'package:assignment/features/auth/presentation/screens/login_screen.dart';
import 'package:assignment/features/auth/presentation/widgets/custom_input.dart';
import 'package:assignment/features/auth/presentation/widgets/custom_label.dart';
import 'package:assignment/features/auth/presentation/widgets/social_button.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/gestures.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  final c = Get.put(SignupController());

  static const bg = Color(0xFF0B0B0B);
  static const card = Color(0xFF1B1B1B);
  static const field = Color(0xFF292929);
  static const red = Color(0xFFFF514B);
  static const muted = Color(0xFFBFAEAE);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Container(
              width: double.infinity,
              height: double.infinity,
              decoration: const BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment.centerRight,
                  radius: 1.3,
                  colors: [
                    Color(0xFF191020),
                    bg,
                  ],
                ),
              ),
              child: SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: card,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 22,
                      vertical: 24,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 8),

                        const Text(
                          'UNLIMITED 4K CINEMA',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: red,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),

                        const SizedBox(height: 9),

                        const Text(
                          'Create your account',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 7),

                        const Text(
                          'Join Filmy Junction for unlimited 4K streaming.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: muted,
                            fontSize: 11,
                          ),
                        ),

                        const SizedBox(height: 28),

                        // Full Name

                        const CustomLabel(text: 'Full Name'),

                        CustomInput(
                          hint: 'Aarav Sharma',
                          icon: Icons.person_outline,
                          controller: c.name,
                          red: red,
                          muted: muted,
                          field: field,
                        ),

                        const SizedBox(height: 17),

                        // Phone Number

                        const CustomLabel(text: 'Phone Number'),

                        CustomInput(
                          hint: '9898685675',
                          icon: Icons.phone_outlined,
                          controller: c.phone,
                          red: red,
                          muted: muted,
                          field: field,
                          keyboardType: TextInputType.phone,
                          prefix: const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '🇮🇳',
                                  style: TextStyle(fontSize: 17),
                                ),
                                SizedBox(width: 7),
                                Text(
                                  '+91',
                                  style: TextStyle(
                                    color: muted,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 17),

                        // Email Address

                        const CustomLabel(text: 'Email Address'),

                        CustomInput(
                          hint: 'aarav@filmyjunction.com',
                          icon: Icons.mail_outline,
                          controller: c.email,
                          red: red,
                          muted: muted,
                          field: field,
                          keyboardType: TextInputType.emailAddress,
                        ),

                        const SizedBox(height: 17),

                        // Password

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const CustomLabel(text: 'Password'),

                            const Text(
                              'Min. 8 characters',
                              style: TextStyle(
                                color: muted,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),

                        Obx(
                          () => CustomInput(
                            hint: 'Create a strong password',
                            icon: Icons.lock_outline,
                            controller: c.password,
                            red: red,
                            muted: muted,
                            field: field,
                            obscure: !c.showPassword.value,
                            suffix: IconButton(
                              padding: EdgeInsets.zero,
                              onPressed: () => c.showPassword.toggle(),
                              icon: Icon(
                                c.showPassword.value
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                                color: muted,
                                size: 19,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 7),

                        Container(
                          height: 4,
                          decoration: BoxDecoration(
                            color: const Color(0xFF383838),
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),

                        const SizedBox(height: 17),

                        // Confirm Password

                        const CustomLabel(text: 'Confirm Password'),

                        CustomInput(
                          hint: 'Re-enter your password',
                          icon: Icons.verified_user_outlined,
                          controller: c.confirmPassword,
                          red: red,
                          muted: muted,
                          field: field,
                          obscure: true,
                        ),

                        const SizedBox(height: 17),

                        // Terms and Conditions

                        Obx(
                          () => Row(
                            children: [
                              SizedBox(
                                height: 20,
                                width: 20,
                                child: Checkbox(
                                  value: c.acceptedTerms.value,
                                  onChanged: (value) {
                                    c.acceptedTerms.value = value ?? false;
                                  },
                                  activeColor: red,
                                  checkColor: Colors.white,
                                  side: const BorderSide(
                                    color: Colors.white,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(3),
                                  ),
                                ),
                              ),

                              const SizedBox(width: 7),

                              const Expanded(
                                child: Text.rich(
                                  TextSpan(
                                    style: TextStyle(
                                      color: muted,
                                      fontSize: 10,
                                    ),
                                    children: [
                                      TextSpan(
                                        text: 'I agree to the ',
                                      ),
                                      TextSpan(
                                        text: 'Terms of Service',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      TextSpan(text: ' & '),
                                      TextSpan(
                                        text: 'Privacy Policy',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Create Account Button

                        Obx(
                          () => SizedBox(
                            height: 48,
                            child: ElevatedButton(
                              onPressed: c.isLoading.value
                                  ? null
                                  : c.createAccount,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: red,
                                foregroundColor: Colors.black,
                                elevation: 4,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              ),
                              child: c.isLoading.value
                                  ? const CircularProgressIndicator(
                                      color: Colors.black,
                                    )
                                  : const Text(
                                      'Create Account',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 22),

                        // Divider

                        Row(
                          children: [
                            const Expanded(
                              child: Divider(
                                color: Color(0xFF383838),
                              ),
                            ),

                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 12),
                              child: Text(
                                'OR CONTINUE WITH',
                                style: TextStyle(
                                  color: muted,
                                  fontSize: 9,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),

                            const Expanded(
                              child: Divider(
                                color: Color(0xFF383838),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 18),

                        // Social Login

                        Row(
                          children: [
                           
                            SocialButton(icon: 'G', title: 'Google'),
                            const SizedBox(width: 9),
                           
                            SocialButton(icon: 'A', title: 'Apple'),
                            const SizedBox(width: 9),
                            
                            SocialButton(icon: 'f', title: 'Facebook'),

                          ],
                        ),

                        const SizedBox(height: 24),

                        // Sign In

                        Center(
                          child: Text.rich(
                            TextSpan(
                              style: const TextStyle(
                                color: muted,
                                fontSize: 11,
                              ),
                              children: [
                                const TextSpan(
                                  text: 'Already have an account? ',
                                ),

                                TextSpan(
                                  text: 'Sign In',
                                  style: const TextStyle(
                                    color: red,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      Get.to(() => const LoginPage());
                                    },
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }


}
