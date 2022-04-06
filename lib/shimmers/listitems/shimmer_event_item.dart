import 'package:cached_network_image/cached_network_image.dart';
import 'package:chillhall_app/components/buttons/button_stroke.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/router/routes.dart';
import 'package:chillhall_app/shimmers/container_shimmer.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerEventItem extends StatelessWidget{
  const ShimmerEventItem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.shimmerBaseColor,
      highlightColor: AppColors.shimmerHighlightColor,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 8),
        child: ClipRRect(
          borderRadius: BorderRadius.all(Radius.circular(10)),
          child: Container(
            width: 200,
            //padding: EdgeInsets.all(8),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  children: [
                    ShimmerContainer(
                      width: 200,
                      height: 135,
                    ),
                  ],
                ),
                Column(
                  children: [
                    ShimmerContainer(width: 150,),
                    SizedBox(height: 4,),
                    ShimmerContainer(width: 150,),
                      ],
                ),
                Column(
                  children: [
                    ButtonStroke(
                      buttonText: "Buy Ticket",
                      buttonColor: Theme.of(context).primaryColorDark,
                      width: 180,
                      buttonTextStyle: TextDecorations.getNormalTextStyle(context,color: AppColors.red400),
                    ),
                    SizedBox(height: 8,),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

}