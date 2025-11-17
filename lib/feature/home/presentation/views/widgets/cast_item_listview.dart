import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movies_app/core/widgets/custom_error_message.dart';
import 'package:movies_app/core/widgets/custom_loading_indicator.dart';
import 'package:movies_app/feature/home/presentation/manager/cast_movies_cubit/cast_movies_cubit.dart';
import 'package:movies_app/feature/home/presentation/views/widgets/cast_item.dart';

class CastItemListview extends StatelessWidget {
  const CastItemListview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CastMoviesCubit, CastMoviesState>(
      builder: (context, state) {
        if (state is CastMoviesSuccess) {
          return SizedBox(
            height: MediaQuery.of(context).size.height * 0.3,
            child: ListView.builder(
              physics: BouncingScrollPhysics(),
              scrollDirection: Axis.horizontal,
              itemCount: state.castList.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: CastItem(castModel: state.castList[index]),
                );
              },
            ),
          );
        } else if (state is CastMoviesFailure) {
          return CustomErrorMessage(errMessage: state.errMessage);
        } else {
          return CustomLoadingIndicator();
        }
      },
    );
  }
}
