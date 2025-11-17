import 'package:flutter/material.dart';
import 'package:movies_app/feature/home/presentation/views/widgets/custom_appbar.dart';
import 'package:movies_app/feature/home/presentation/views/widgets/genres_listview_item.dart';
import 'package:movies_app/feature/home/presentation/views/widgets/movie_genre_gridview.dart';
import 'package:movies_app/feature/home/presentation/views/widgets/popular_listview_item.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                CustomAppbar(),
                SizedBox(height: 20),
                Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    'Popular',
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.w500),
                  ),
                ),
                SizedBox(height: 15),
                PopularListviewItem(),
                GenresListviewItem(),
                SizedBox(height: 30),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(child: MovieGenreGridview())
      ],
    );
  }
}
