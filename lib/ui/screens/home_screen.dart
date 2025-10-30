import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';

import '../widgets/movie_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> trendingMovieImages = [
    'https://image.tmdb.org/t/p/w200/oU7Oq2kFAAlGqbU4VoAE36g4hoI.jpg',
    'https://image.tmdb.org/t/p/w200/oU7Oq2kFAAlGqbU4VoAE36g4hoI.jpg',
    'https://image.tmdb.org/t/p/w200/oU7Oq2kFAAlGqbU4VoAE36g4hoI.jpg',
  ];

  final List<String> aprillaMovieSoonImages = [
    'https://image.tmdb.org/t/p/w200/x2LSRK2Cm7MZhjluni1msVJ3wDF.jpg',
    'https://image.tmdb.org/t/p/w200/x2LSRK2Cm7MZhjluni1msVJ3wDF.jpg',
    'https://image.tmdb.org/t/p/w200/x2LSRK2Cm7MZhjluni1msVJ3wDF.jpg',
  ];

  final List<String> otherMoviesImages = [
    'https://image.tmdb.org/t/p/w200/x2LSRK2Cm7MZhjluni1msVJ3wDF.jpg',
    'https://image.tmdb.org/t/p/w200/x2LSRK2Cm7MZhjluni1msVJ3wDF.jpg',
    'https://image.tmdb.org/t/p/w200/x2LSRK2Cm7MZhjluni1msVJ3wDF.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    List<Container> cards = [
      Container(
        alignment: Alignment.center,
        color: Colors.blue,
        child: const Text('1'),
      ),
      Container(
        alignment: Alignment.center,
        color: Colors.blue[300],
        child: const Text('2'),
      ),
      Container(
        alignment: Alignment.center,
        color: Colors.blue[100],
        child: const Text('3'),
      ),
    ];
    // ------------------------------------

    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 350,
              child: CardSwiper(
                cardBuilder:
                    (
                      context,
                      index,
                      horizontalOffsetPercentage,
                      verticalOffsetPercentage,
                    ) => cards[index],
                cardsCount: cards.length,
              ),
            ),

            // ------------------------------------
            const SizedBox(height: 16),
            MovieList(title: 'Trending', imageUrls: trendingMovieImages),
            const SizedBox(height: 16),
            MovieList(
              title: 'Aprilla Movie Soon',
              imageUrls: aprillaMovieSoonImages,
            ),
            const SizedBox(height: 16),
            MovieList(title: 'Latest Updates', imageUrls: otherMoviesImages),
            const SizedBox(height: 24),
            // ------------------------------------
          ],
        ),
      ),
    );
  }
}
