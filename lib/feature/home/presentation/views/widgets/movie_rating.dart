import 'package:flutter/material.dart';
import 'package:movies_app/core/models/genre_movies_model.dart';

class MovieRating extends StatelessWidget {
  const MovieRating({super.key, required this.genreMoviesModel});
  final GenreMoviesModel genreMoviesModel;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Icon(Icons.star, color: Colors.amber, size: 24),
          SizedBox(width: 6),
          Text(
            genreMoviesModel.voteAverage.toString(),
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          SizedBox(width: 8),
          Text(
            '(${genreMoviesModel.voteCount})',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
