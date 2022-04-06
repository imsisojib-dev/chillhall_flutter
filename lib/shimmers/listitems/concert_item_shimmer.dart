import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:chillhall_app/shimmers/container_shimmer.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerConcertItem extends StatelessWidget{
  const ShimmerConcertItem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors( child: Container(
        height: 330,
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ShimmerContainer(width: 300,),
                  SizedBox(height: 4,),
                  Row(
                    children: [
                      Row(
                        children: [
                          ShimmerContainer(height: 16,width: 16,),
                          SizedBox(width: 4,),
                          ShimmerContainer(width: 50,),
                        ],
                      ),
                      SizedBox(width: 16,),
                      Row(
                        children: [
                          ShimmerContainer(height: 16,width: 16,),
                          SizedBox(width: 4,),
                          ShimmerContainer(width: 50,),                      ],
                      ),
                      SizedBox(width: 16,),
                      Row(
                        children: [
                          ShimmerContainer(height: 16,width: 16,),
                          SizedBox(width: 4,),
                          ShimmerContainer(width: 50,),                       ],
                      )
                    ],
                  ),
                  SizedBox(height: 8,),
                  ShimmerContainer(height: 30,radius: 8,),
                ],
              ),
            ),

          ],
        ),
      ), baseColor: AppColors.shimmerBaseColor, highlightColor: AppColors.shimmerHighlightColor,
    );
  }
}