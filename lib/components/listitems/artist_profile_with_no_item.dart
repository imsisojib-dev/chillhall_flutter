import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/components/imageview/circular_imageview.dart';
import 'package:chillhall_app/enums/imagetype_enum.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:chillhall_app/router/routes.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ArtistProfileWithNoItem extends StatelessWidget{
  final String? artistName;
  final String? artistType;
  final String? heartNo;
  final ImageTypeEnum imageType;
  final dynamic image;
  final Function? function;
  final int ratingNo;
  const ArtistProfileWithNoItem({Key? key, this.artistName, this.artistType, this.heartNo, required this.imageType, this.image, this.function,required this.ratingNo}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      margin: EdgeInsets.all(8),
      child: Container(
        width: 200,
        padding: EdgeInsets.all(8),
        child: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              child: ClipRRect(
                borderRadius: BorderRadius.only(topLeft: Radius.circular(8),bottomRight: Radius.circular(8)),
                child: Container(
                height: 35,
                width: 35,
                color: AppColors.red400,
                child: Center(child: Text("$ratingNo",style: TextDecorations.getBoldTextStyle(context,fontSize: 16.0),)),
            ),
              ),),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircularImageView(imageTypeEnum: imageType, image: image,),                Column(
                  children: [
                    Text(artistName??"",style: TextDecorations.getBoldTextStyle(context,fontSize: 18.0),textAlign: TextAlign.center,maxLines: 2,),
                    Text(artistType??"",style: TextDecorations.getNormalTextStyle(context,color: AppColors.white25,fontSize: 14.0),maxLines: 1,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(CupertinoIcons.heart_solid,color: AppColors.red400,),
                        SizedBox(width: 4.w,),
                        Text(heartNo??"",style: Theme.of(context).textTheme.bodyMedium),
                      ],
                    ),
                  ],
                ),
                ButtonFilled(
                  buttonText: "Visit Profile",
                  buttonColor: Theme.of(context).primaryColorDark,
                  width: 180,
                  function: (){
                    if(function!=null) function!();
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

}