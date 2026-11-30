
// import 'package:flutter/material.dart';
// import 'widgets/dashboard_header.dart';
// import 'widgets/hero_section.dart';
// import 'widgets/movie_sections.dart';
// import 'widgets/premium_section.dart';

// class DashboardScreen extends StatefulWidget {
//   const DashboardScreen({super.key});

//   @override
//   State<DashboardScreen> createState() => _DashboardScreenState();
// }

// class _DashboardScreenState extends State<DashboardScreen> {
//   int selectedIndex = 0;

//   final Color red = const Color(0xFFFF514B);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF111111),

//       body: SafeArea(
//         child: CustomScrollView(
//           slivers: [
//             const SliverToBoxAdapter(
//               child: DashboardHeader(),
//             ),

//             const SliverToBoxAdapter(
//               child: HeroSection(),
//             ),

//             const SliverToBoxAdapter(
//               child: TrendingSection(),
//             ),

//             const SliverToBoxAdapter(
//               child: CategorySection(),
//             ),

//             const SliverToBoxAdapter(
//               child: DirectorSection(),
//             ),

//             const SliverToBoxAdapter(
//               child: PremiumSection(),
//             ),

//             const SliverToBoxAdapter(
//               child: SizedBox(height: 25),
//             ),
//           ],
//         ),
//       ),

//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: selectedIndex,
//         onTap: (index) {
//           setState(() {
//             selectedIndex = index;
//           });
//         },
//         backgroundColor: const Color(0xFF1B1B1B),
//         selectedItemColor: red,
//         unselectedItemColor: Colors.white54,
//         type: BottomNavigationBarType.fixed,
//         showUnselectedLabels: true,
//         selectedFontSize: 11,
//         unselectedFontSize: 10,
//         items: const [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.home_outlined),
//             activeIcon: Icon(Icons.home),
//             label: 'Home',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.movie_outlined),
//             label: 'Movies',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.search),
//             label: 'Search',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.bookmark_outline),
//             label: 'My List',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.person_outline),
//             label: 'Profile',
//           ),
//         ],
//       ),
//     );
//   }
// }




import 'package:assignment/features/profile/profile_Screen.dart';
import 'package:flutter/material.dart';

import 'widgets/dashboard_header.dart';
import 'widgets/hero_section.dart';
import 'widgets/movie_sections.dart';
import 'widgets/premium_section.dart';


class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int selectedIndex = 0;

  final Color red = const Color(0xFFFF514B);

  late final List<Widget> screens = [
    _buildHomeScreen(),
    const Center(
      child: Text(
        'Movies Screen',
        style: TextStyle(color: Colors.white),
      ),
    ),
    const Center(
      child: Text(
        'Search Screen',
        style: TextStyle(color: Colors.white),
      ),
    ),
    const Center(
      child: Text(
        'My List Screen',
        style: TextStyle(color: Colors.white),
      ),
    ),
    ProfileScreen(),
  ];

  Widget _buildHomeScreen() {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(
            child: DashboardHeader(),
          ),

          const SliverToBoxAdapter(
            child: HeroSection(),
          ),

          const SliverToBoxAdapter(
            child: TrendingSection(),
          ),

          const SliverToBoxAdapter(
            child: CategorySection(),
          ),

          const SliverToBoxAdapter(
            child: DirectorSection(),
          ),

          const SliverToBoxAdapter(
            child: PremiumSection(),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 25),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111111),

      body: IndexedStack(
        index: selectedIndex,
        children: screens,
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,

        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },

        backgroundColor: const Color(0xFF1B1B1B),
        selectedItemColor: red,
        unselectedItemColor: Colors.white54,
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
        selectedFontSize: 11,
        unselectedFontSize: 10,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.movie_outlined),
            label: 'Movies',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_outline),
            label: 'My List',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
