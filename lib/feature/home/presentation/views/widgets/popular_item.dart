import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:movies_app/feature/home/data/models/popular_model.dart';

class PopularItem extends StatelessWidget {
  const PopularItem({super.key, required this.popularModel});
  final PopularModel popularModel;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 190,
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(12),
            child: AspectRatio(
              aspectRatio: 2.6 / 4,
              child: CachedNetworkImage(
                fit: BoxFit.fill,
                imageUrl:
                    'https://image.tmdb.org/t/p/w500${popularModel.posterImage}',
                    errorWidget: (context, url, error) => Icon(Icons.error),
              ),
            ),
          ),
        ),
        SizedBox(height: 5),
        SizedBox(
          width: 120,
          child: Text(
            popularModel.originalTitle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }
}
