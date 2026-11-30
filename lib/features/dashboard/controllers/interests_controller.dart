
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class InterestsController extends GetxController {
  final selectedGenres = <String>[].obs;


  final genres = [
    {'name': 'Action', 'icon': Icons.local_fire_department},
    {'name': 'Horror', 'icon': Icons.mood_bad},
    {'name': 'Adventure', 'icon': Icons.explore},
    {'name': 'Drama', 'icon': Icons.theater_comedy},
    {'name': 'War', 'icon': Icons.shield_outlined},
    {'name': 'Crime', 'icon': Icons.gavel},
    {'name': 'Romance', 'icon': Icons.favorite_border},
    {'name': 'Comedy', 'icon': Icons.sentiment_satisfied},
    {'name': 'History', 'icon': Icons.history_edu},
    {'name': 'Music', 'icon': Icons.graphic_eq},
    {'name': 'Sci-Fi', 'icon': Icons.rocket_launch},
    {'name': 'Animation', 'icon': Icons.animation},
    {'name': 'Television', 'icon': Icons.tv},
    {'name': 'Thriller', 'icon': Icons.remove_red_eye_outlined},
    {'name': 'K-Drama', 'icon': Icons.auto_awesome},
  ];

  int get selectedCount => selectedGenres.length;

  bool isSelected(String genre) => selectedGenres.contains(genre);

  bool get canContinue => selectedCount >= 3;

  void toggleGenre(String genre) {
    if (isSelected(genre)) {
      selectedGenres.remove(genre);
    } else {
      selectedGenres.add(genre);
    }
  }

  void continueNext() {
    if (!canContinue) {
      Get.snackbar(
        'Select Interests',
        'Please select at least 3 genres',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final interests = selectedGenres.toList();

    // Next security screen navigation here.
    print(interests);
  }
}
