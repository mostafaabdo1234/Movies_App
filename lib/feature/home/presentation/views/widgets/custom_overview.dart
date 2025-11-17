import 'package:flutter/material.dart';
import 'package:movies_app/feature/home/data/models/details_model.dart';

class CustomOverview extends StatefulWidget {
  const CustomOverview({super.key, required this.detailsModel});
  final DetailsModel detailsModel;
  @override
  State<CustomOverview> createState() => _CustomOverviewState();
}

class _CustomOverviewState extends State<CustomOverview> {
  bool isExpanded = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: MediaQuery.of(context).size.width * 0.46,
          child: Text(
            widget.detailsModel.overview,
            maxLines: isExpanded ? null : 8,
            overflow: isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
            style: TextStyle(fontSize: 18),
          ),
        ),
        GestureDetector(
          onTap: () {
            setState(() {
              isExpanded = !isExpanded;
            });
          },
          child: Text(
            isExpanded ? 'Read less' : 'Read more',
            style: TextStyle(
              color: Colors.blueAccent,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
