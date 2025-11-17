import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/core/function/custom_url_launcher.dart';
import 'package:movies_app/core/widgets/custom_error_message.dart';
import 'package:movies_app/core/widgets/custom_loading_indicator.dart';
import 'package:movies_app/core/widgets/custom_text_buttom.dart';
import 'package:movies_app/feature/home/presentation/manager/details_movies_cubit/details_movies_cubit.dart';
import 'package:movies_app/feature/home/presentation/views/widgets/custom_image.dart';
import 'package:movies_app/feature/home/presentation/views/widgets/custom_overview.dart';
import 'package:movies_app/feature/home/presentation/views/widgets/similar_movie_rating.dart';

class CustomSectionDetails extends StatelessWidget {
  const CustomSectionDetails({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DetailsMoviesCubit, DetailsMoviesState>(
      builder: (context, state) {
        if (state is DetailsMoviesSuccess) {
          final detail=state.detailsModel;
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomImage(image: detail.backgrImage??'',),
                  SizedBox(height: 20),
                  Text("${detail.time ~/ 60}h ${detail.time % 60}min", style: TextStyle(fontSize: 22)),
                  SizedBox(height: 20),
                  CustomTextButtom(
                    detailsModel: detail,
                    onPressed: () {
                      urlLauncher(context, detail.url!);
                  },),
                ],
              ),
              SizedBox(width: 10),
              Column(
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.46,
                    child: Text(
                      detail.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  SizedBox(height: 6),
                  Row(
                    children: [
                      Text(
                        detail.date.year.toString(),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SimilarMovieRating(detailsModel: detail),
                    ],
                  ),
                  SizedBox(height: 20),
                  CustomOverview(detailsModel: detail,),
                ],
              ),
            ],
          );
        } else if (state is DetailsMoviesFailure) {
          return CustomErrorMessage(errMessage: state.errMessage);
        } else {
          return CustomLoadingIndicator();
        }
      },
    );
  }
}
