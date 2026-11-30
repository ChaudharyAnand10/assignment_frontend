
import 'package:assignment/features/dashboard/dashboard_screen.dart';
import 'package:assignment/features/dashboard/widgets/movie_recommendations.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controllers/interests_controller.dart';
import 'widgets/interest_widgets.dart';

class InterestsScreen extends StatelessWidget {
  const InterestsScreen({super.key});

  static const Color red = Color(0xFFFF514B);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(InterestsController());

    return Scaffold(
      backgroundColor: const Color(0xFF191919),

      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          decoration: const BoxDecoration(
            color: Color(0xFF191919),
            border: Border(
              top: BorderSide(color: Colors.white10),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () {
                    Get.snackbar(
                      'Personalization',
                      'You can personalize this later',
                    );
                    Get.offAll(() => const DashboardScreen());

                  },
                  style: TextButton.styleFrom(
                    backgroundColor: const Color(0xFF302322),
                    foregroundColor: Colors.white70,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Skip for Now'),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                flex: 2,
                child: ElevatedButton(
                  onPressed: controller.continueNext,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: red,
                    foregroundColor: Colors.black,
                    elevation: 5,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Continue to Security',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                      SizedBox(width: 7),
                      Icon(Icons.arrow_forward, size: 17),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.center,
            colors: [
              Color(0xFF30213D),
              Color(0xFF191919),
              Color(0xFF191919),
            ],
            stops: [0, 0.4, 1],
          ),
        ),

        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Header
                Row(
                  children: [
                    const SizedBox(width: 12),

                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'STEP 1 OF 3',
                          style: TextStyle(
                            color: red,
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                          ),
                        ),
                        Text(
                          'Profile Personalization',
                          style: TextStyle(
                            color: Colors.white60,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),

                    const Spacer(),

                    SizedBox(
                      width: 75,
                      child: Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: Container(
                              height: 5,
                              decoration: BoxDecoration(
                                color: red,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                          const SizedBox(width: 5),
                          ...List.generate(
                            2,
                            (index) => Expanded(
                              child: Container(
                                height: 5,
                                margin: const EdgeInsets.only(right: 4),
                                decoration: BoxDecoration(
                                  color: Colors.white12,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                // Heading
                const Text(
                  'Choose Your Interests',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  "Select your favorite genres and moods to get personalized "
                  "cinema and series recommendations. Don't worry, you can "
                  "always fine-tune this later.",
                  style: TextStyle(
                    color: Colors.white60,
                    fontSize: 12,
                    height: 1.6,
                  ),
                ),

                const SizedBox(height: 20),

                // Live Counter
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 11,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF111111),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.check_circle,
                        color: red,
                        size: 16,
                      ),

                      const SizedBox(width: 8),

                      const Expanded(
                        child: Text(
                          'Recommended minimum: 3 genres',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      Obx(
                        () => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF49302F),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${controller.selectedCount} Selected',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 17),

                // Genres
                Obx(
                  () => Wrap(
                    spacing: 9,
                    runSpacing: 9,
                    children: controller.genres.map((genre) {
                      final name = genre['name'] as String;

                      return InterestChip(
                        name: name,
                        icon: genre['icon'] as IconData,
                        selected: controller.isSelected(name),
                        onTap: () => controller.toggleGenre(name),
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: 24),

                // Movie Recommendations
               
                MovieRecommendations(),

                const SizedBox(height: 15),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
