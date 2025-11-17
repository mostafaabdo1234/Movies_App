import 'package:flutter/material.dart';
import 'package:movies_app/feature/home/presentation/views/widgets/custom_appbar_details.dart';
import 'package:movies_app/feature/home/presentation/views/widgets/custom_section_details.dart';
import 'package:movies_app/feature/home/presentation/views/widgets/similar_cast.dart';

class DetailsViewBody extends StatefulWidget {
  const DetailsViewBody({super.key});
  @override
  State<DetailsViewBody> createState() => _DetailsViewBodyState();
}

class _DetailsViewBodyState extends State<DetailsViewBody> {
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: BouncingScrollPhysics(),
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                CustomAppbarDetails(),
                SizedBox(height: 30),
                CustomSectionDetails(),
                Expanded(child: SizedBox(height: 100)),
                SimilarCast(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
