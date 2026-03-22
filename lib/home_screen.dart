import 'package:flutter/material.dart';
import 'genre_list.dart';
import 'about_screen.dart';
import 'trending_movie.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          // bg image
          Center(
            child: SizedBox(
              width: 500,
              height: 1000,
              child: Image.asset(
                'assets/images/homescreen_bg.png',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFF1a1a2e), Color(0xFF16213e)],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xCC000000),
                    Color(0xAA000000),
                    Color(0xBB000000),
                  ],
                ),
              ),
            ),
          ),

          // main content
          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 60),

                  // Title
                  const Text(
                    'THE DIGITAL',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 35,
                      fontWeight: FontWeight.w300,
                      letterSpacing: 3,
                    ),
                  ),

                  const SizedBox(height: 4),

                  // app name
                  const Text(
                    'MOVIELIB',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'IstokWeb',
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFE53935),
                      fontSize: 40,
                      letterSpacing: 11,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // subtitle
                  const Text(
                    'Look for movie recommendations\neasily and faster with this app.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white60,
                      fontSize: 14,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 100),

                  // card button
                  _MenuCard(
                    title: 'Genre List',
                    subtitle: 'EXPLORE CATEGORIES',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const GenreList(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 40),

                  _MenuCard(
                    title: 'Trending',
                    subtitle: 'DISCOVER TRENDING MOVIES',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const TrendingMovies(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 40),

              _MenuCard(
                    title: 'About',
                    subtitle: 'ABOUT THE APP',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const About(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
          ),
        ],
      ),
    );
  }
}

//condition
class _MenuCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _MenuCard({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  IconData _getIcon() {
    switch (title) {
      case 'Genre List':
        return Icons.category;
      case 'Trending':
        return Icons.trending_up;
      case 'About':
        return Icons.info;
      default:
        return Icons.movie;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 24),
        decoration: BoxDecoration(
          color: const Color(0xFF1C1C1C).withOpacity(0.85),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 6),

            Text(
              subtitle,
              style: const TextStyle(
                color: Colors.white54,
                fontSize: 11,
                letterSpacing: 3,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}