
import 'package:flutter/material.dart';

class PremiumSection extends StatelessWidget {
  const PremiumSection({super.key});

  static const Color red = Color(0xFFFF514B);

  final List<Map<String, dynamic>> plans = const [
    {
      'name': 'Monthly Plan',
      'price': '\$9.99',
      'duration': '/ month',
      'description': 'Perfect for casual viewers',
      'features': [
        'Standard HD Streaming',
        '2 Screens simultaneously',
        '100+ Movies and Shows',
        'Unlimited content access',
      ],
    },
    {
      'name': 'Quarterly Plan',
      'price': '\$29.99',
      'duration': '/ 3 months',
      'description': 'Best value for movie lovers',
      'features': [
        'Ultra HD 4K Streaming',
        '4 Screens simultaneously',
        'Unlimited Movies & Shows',
        'Exclusive Director Cuts',
        'Early access to new releases',
      ],
    },
    {
      'name': 'Yearly VIP Pass',
      'price': '\$49.99',
      'duration': '/ year',
      'description': 'Premium entertainment experience',
      'features': [
        'Ultra HD 4K Streaming',
        '5 Simultaneous Devices',
        'VIP Early Access',
        'Priority Support',
        'Exclusive VIP Content',
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 25, 16, 15),
          child: Text(
            'Choose Your Premium Plan',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        ...plans.asMap().entries.map((entry) {
          final index = entry.key;
          final plan = entry.value;
          final popular = index == 1;

          return Container(
            margin: const EdgeInsets.fromLTRB(16, 0, 16, 15),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFF1D1D1D),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: popular ? red : Colors.white12,
                width: popular ? 1.5 : 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (popular)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: red,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text(
                      'MOST POPULAR CHOICE',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                if (popular) const SizedBox(height: 12),

                Text(
                  plan['name'],
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  plan['description'],
                  style: const TextStyle(
                    color: Colors.white54,
                    fontSize: 11,
                  ),
                ),

                const SizedBox(height: 15),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      plan['price'],
                      style: TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.w900,
                        color: popular ? red : Colors.white,
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.only(bottom: 5),
                      child: Text(
                        plan['duration'],
                        style: const TextStyle(
                          color: Colors.white54,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ],
                ),

                const Divider(
                  color: Colors.white12,
                  height: 25,
                ),

                ...List<String>.from(plan['features']).map(
                  (feature) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.check_circle,
                          size: 16,
                          color: red,
                        ),

                        const SizedBox(width: 9),

                        Expanded(
                          child: Text(
                            feature,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                SizedBox(
                  width: double.infinity,
                  height: 44,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: popular
                          ? red
                          : const Color(0xFF303030),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    child: Text(
                      popular ? 'Subscribe Now' : 'Select Plan',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}
