
import 'package:flutter/material.dart';

const Color interestRed = Color(0xFFFF514B);

class InterestChip extends StatelessWidget {
  final String name;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const InterestChip({
    super.key,
    required this.name,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: (MediaQuery.of(context).size.width - 41) / 3,
        padding: const EdgeInsets.symmetric(
          horizontal: 8,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFF49302F)
              : const Color(0xFF292929),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? interestRed : Colors.transparent,
            width: 0.7,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 13,
              color: selected ? interestRed : Colors.white70,
            ),

            const SizedBox(width: 4),

            Expanded(
              child: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: selected ? Colors.white : Colors.white70,
                ),
              ),
            ),

            if (selected)
              const Icon(
                Icons.check_circle,
                size: 12,
                color: interestRed,
              ),
          ],
        ),
      ),
    );
  }
}

class SampleMovieCard extends StatelessWidget {
  final String title;
  final String genre;
  final String image;
  final String rating;

  const SampleMovieCard({
    super.key,
    required this.title,
    required this.genre,
    required this.image,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 115,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  'https://images.unsplash.com/$image?w=400',
                  height: 160,
                  width: 115,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 160,
                      width: 115,
                      color: const Color(0xFF343039),
                      child: const Icon(
                        Icons.movie,
                        size: 35,
                        color: Colors.white38,
                      ),
                    );
                  },
                ),
              ),

              Positioned(
                right: 5,
                top: 5,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: interestRed,
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: Text(
                    rating,
                    style: const TextStyle(
                      fontSize: 8,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 7),

          Text(
            genre,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: interestRed,
              fontSize: 8,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 3),

          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
