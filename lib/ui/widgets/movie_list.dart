import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class MovieList extends StatelessWidget {
  //
  final String title;
  final List<String> imageUrls;

  const MovieList({super.key, required this.title, required this.imageUrls});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 50,
          padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
          color: Colors.blue[600],
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text('More', style: TextStyle(color: Colors.white70)),
            ],
          ),
        ),
        Container(
          height: 150,
          color: Colors.blue[50],
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 10),
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) => Container(
              height: double.maxFinite,
              width: 100,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image(
                  fit: BoxFit.cover,
                  image: CachedNetworkImageProvider(imageUrls[index]),
                ),
              ),
            ),
            separatorBuilder: (context, index) => SizedBox(width: 10),
            itemCount: imageUrls.length,
          ),
        ),
      ],
    );
  }
}
