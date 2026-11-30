import 'package:assignment/features/dashboard/widgets/interest_widgets.dart';
import 'package:flutter/material.dart';


class MovieRecommendations extends StatelessWidget {
  const MovieRecommendations({super.key});

  static const red = Color(0xFFFF514B);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF151515),
        borderRadius: BorderRadius.circular(13),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.04),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.circle,
                size: 6,
                color: red,
              ),

              const SizedBox(width: 7),

              const Expanded(
                child: Text(
                  'SAMPLE MATCHES BASED ON SELECTED TASTE',
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              Text(
                'Instant AI Curation',
                style: TextStyle(
                  fontSize: 8,
                  color: red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: const [
                SampleMovieCard(
                  title: 'Cyber Drift 2099',
                  genre: 'SCI-FI • ACTION',
                  image: 'photo-1519608487953-e999c86e7455',
                  rating: '4K',
                ),

                SizedBox(width: 10),

                SampleMovieCard(
                  title: 'The Red Labyrinth',
                  genre: 'THRILLER',
                  image: 'photo-1518709268805-4e9042af9f23',
                  rating: 'HD',
                ),

                SizedBox(width: 10),

                SampleMovieCard(
                  title: 'Last Night in Seoul',
                  genre: 'COMEDY • DRAMA',
                  image: 'photo-1517841905240-472988babdf9',
                  rating: '4K',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}