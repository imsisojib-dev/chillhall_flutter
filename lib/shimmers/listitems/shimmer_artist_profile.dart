import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/components/imageview/circular_imageview.dart';
import 'package:chillhall_app/enums/imagetype_enum.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:chillhall_app/router/routes.dart';
import 'package:chillhall_app/shimmers/container_shimmer.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerArtistProfileItem extends StatelessWidget{
  const ShimmerArtistProfileItem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.shimmerBaseColor,
      highlightColor: AppColors.shimmerHighlightColor,
      child: Container(
        width: 200,
        padding: EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircularImageView(imageTypeEnum: ImageTypeEnum.asset, image: AppImages.placeholder,),
            Column(
              children: [
                ShimmerContainer(width: 100,),
                SizedBox(height: 4,),
                ShimmerContainer(width: 100,),
                SizedBox(height: 4,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(CupertinoIcons.heart_solid,color: AppColors.red400,),
                    SizedBox(width: 4,),
                    ShimmerContainer(width: 50,),
                  ],
                ),
                SizedBox(height: 8,),
              ],
            ),
            ButtonFilled(
              buttonText: "Visit Profile",
              buttonColor: Theme.of(context).primaryColorDark,
              width: 180,
            ),
          ],
        ),
      ),
    );
  }

}