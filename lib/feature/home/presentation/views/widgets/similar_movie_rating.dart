import 'package:flutter/material.dart';
import 'package:movies_app/feature/home/data/models/details_model.dart';

class SimilarMovieRating extends StatelessWidget {
  const SimilarMovieRating({super.key, required this.detailsModel});
  final DetailsModel detailsModel;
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
            detailsModel.voteAverage.toString(),
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          SizedBox(width: 8),
          Text(
            '(${detailsModel.voteCount})',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}