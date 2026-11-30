
import 'package:flutter/material.dart';

const Color accentRed = Color(0xFFFF514B);

class TrendingSection extends StatelessWidget {
  const TrendingSection({super.key});

  final List<Map<String, String>> movies = const [
    {
      'name': 'The Winter Lake',
      'image': 'photo-1518837695005-2083093ee35b',
      'genre': 'Drama • 2026',
    },
    {
      'name': 'Top Gun Maverick',
      'image': 'photo-1473448912268-2022ce9509d8',
      'genre': 'Action • 2025',
    },
    {
      'name': 'Dark Army',
      'image': 'photo-1500530855697-b586d89ba3ee',
      'genre': 'Thriller • 2026',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(title: 'Trending Now'),

        SizedBox(
          height: 155,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: movies.length,
            itemBuilder: (context, index) {
              final movie = movies[index];

              return Container(
                width: 135,
                margin: const EdgeInsets.only(right: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        'https://images.unsplash.com/${movie['image']}?w=400',
                        height: 105,
                        width: 135,
                        fit: BoxFit.cover,
                      ),
                    ),

                    const SizedBox(height: 7),

                    Text(
                      movie['name']!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      movie['genre']!,
                      style: const TextStyle(
                        color: Colors.white54,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class CategorySection extends StatelessWidget {
  const CategorySection({super.key});

  final List<Map<String, dynamic>> categories = const [
    {
      'name': 'Action',
      'icon': Icons.flash_on,
      'color': Color(0xFF854D32),
    },
    {
      'name': 'Adventure',
      'icon': Icons.explore,
      'color': Color(0xFF77602F),
    },
    {
      'name': 'Comedy',
      'icon': Icons.theater_comedy,
      'color': Color(0xFF315B6E),
    },
    {
      'name': 'Drama',
      'icon': Icons.movie,
      'color': Color(0xFF75404B),
    },
    {
      'name': 'Horror',
      'icon': Icons.nightlight,
      'color': Color(0xFF44334E),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(title: 'Popular Categories & Genres'),

        SizedBox(
          height: 125,
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];

              return Container(
                width: 112,
                margin: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFF222222),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundColor: category['color'],
                      child: Icon(
                        category['icon'],
                        size: 34,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      category['name'],
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class DirectorSection extends StatelessWidget {
  const DirectorSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(title: "Director's Cut Collection"),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Container(
              height: 230,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(
                    'https://images.unsplash.com/photo-1480714378408-67cf0d13bc1b?w=900',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                alignment: Alignment.bottomLeft,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.95),
                    ],
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'DIRECTOR SPECIAL',
                      style: TextStyle(
                        color: accentRed,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 7),

                    const Text(
                      'The Umbrella Chronicles',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    const Text(
                      'The Final Timeline',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),

                    const SizedBox(height: 12),

                    ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.play_arrow, size: 18),
                      label: const Text('Stream Premiere'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: accentRed,
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),

        const SizedBox(height: 12),

        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: MiniMovieCard(
                  title: 'The Dark Army Origins',
                  subtitle: 'Extended Edition',
                  image: 'photo-1519608487953-e999c86e7455',
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: MiniMovieCard(
                  title: 'Midnight Express',
                  subtitle: 'Season 1',
                  image: 'photo-1470770841072-f978cf4d019e',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class MiniMovieCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String image;

  const MiniMovieCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            'https://images.unsplash.com/$image?w=400',
            height: 100,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),

        const SizedBox(height: 6),

        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 11,
          ),
        ),

        Text(
          subtitle,
          style: const TextStyle(
            color: Colors.white54,
            fontSize: 10,
          ),
        ),
      ],
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;

  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 14),
      child: Row(
        children: [
          Container(
            height: 19,
            width: 3,
            color: accentRed,
          ),

          const SizedBox(width: 9),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const Icon(
            Icons.arrow_forward_ios,
            size: 13,
            color: accentRed,
          ),
        ],
      ),
    );
  }
}
