
import 'package:flutter/material.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 12,
      ),
      child: Row(
        children: [
          const Icon(
            Icons.movie_filter,
            color: Color(0xFFFF514B),
            size: 30,
          ),

          const SizedBox(width: 7),

          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'FILMY',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w900,
                  height: 1,
                ),
              ),
              Text(
                'JUNCTION',
                style: TextStyle(
                  color: Color(0xFFFF514B),
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
            ],
          ),

          const Spacer(),

          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search, size: 23),
          ),

          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_none,
              size: 23,
            ),
          ),

          const CircleAvatar(
            radius: 17,
            backgroundColor: Color(0xFF333333),
            child: Icon(
              Icons.person,
              color: Colors.white,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }
}
