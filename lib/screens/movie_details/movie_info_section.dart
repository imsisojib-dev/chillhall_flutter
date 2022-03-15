import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MovieInfoSection extends StatelessWidget{
  const MovieInfoSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("12 Angry Man",style: TextDecorations.getBoldTextStyle(context,fontSize: 18.0),textAlign: TextAlign.center,),
              Row(
                children: [
                  Text("18+ | 2019  | 1hr 59m |",style: TextDecorations.getNormalTextStyle(context,color: AppColors.white25,fontSize: 14.0)),
                  Row(
                    children: [
                      Icon(Icons.star,color: AppColors.white25,size: 18,),
                      SizedBox(width: 6,),
                      Text("4.5 (10.5K)",
                        style: TextDecorations.getNormalTextStyle(context,color: AppColors.white25,fontSize: 14.0),
                        textAlign: TextAlign.center,),
                    ],
                  ),
                ],
              )
            ],
          ),flex: 1,),
          Icon(CupertinoIcons.heart_solid),
        ],
      ),
    );
  }

}