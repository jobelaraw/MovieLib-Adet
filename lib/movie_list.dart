import 'package:flutter/material.dart';

class MovieList extends StatelessWidget {
  final String genre;

  const MovieList({super.key, required this.genre});

  @override
  Widget build(BuildContext context) {
    List<String> movies = getMovies(genre);

    return Scaffold(
      backgroundColor: const Color(0xFF111111),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          genre,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: movies.map((imagePath) => movieCard(imagePath)).toList(),
          ),
        ),
      ),
    );
  }

  Widget movieCard(String imagePath) {
    bool isLocal = imagePath.startsWith('assets/');

    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: isLocal
            ? Image.asset(
          imagePath,
          height: 180,
          width: double.infinity,
          fit: BoxFit.cover,
        )
            : Image.network(
          imagePath,
          height: 180,
          width: double.infinity,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, progress) {
            if (progress == null) return child;
            return Container(
              height: 180,
              color: const Color(0xFF1C1C1C),
              child: const Center(
                child: CircularProgressIndicator(color: Colors.red),
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return Container(
              height: 180,
              color: const Color(0xFF1C1C1C),
              child: const Center(
                child: Icon(Icons.movie, color: Colors.white38, size: 48),
              ),
            );
          },
        ),
      ),
    );
  }

  List<String> getMovies(String genre) {
    if (genre == 'Action') {
      return [
        'assets/images/action1.png',
        'assets/images/action2.png',
      ];
    } else if (genre == 'Comedy') {
      return [
        'assets/images/comedy1.jpg',
        'assets/images/comedy2.jpg',
      ];
    } else if (genre == 'Horror') {
      return [
        'assets/images/horror1.jpg',
        'assets/images/horror2.jpg',
      ];
    } else if (genre == 'Romance') {
      return [
        'assets/images/romance1.jpg',
        'assets/images/romance2.jpg',
      ];
    } else {
      return [];
    }
  }
}