import 'package:flutter/material.dart';
import 'package:movies_app/feature/home/data/models/details_model.dart';

class CustomTextButtom extends StatelessWidget {
  const CustomTextButtom({super.key, this.onPressed, required this.detailsModel});
  final void Function()? onPressed;
  final DetailsModel detailsModel;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      width: 150,
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: Colors.grey[850],
          ),
        onPressed: onPressed,
        child: Text(
          getText(detailsModel),
          style: TextStyle(fontSize: 17, color: Colors.white),
        ),
      ),
    );
  }

  String getText(DetailsModel detail){
    if(detail.url != null){
      return 'Watch Trailer';
    }else{
      return 'Not available';
    }
  }
}
