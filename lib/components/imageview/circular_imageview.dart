import 'package:cached_network_image/cached_network_image.dart';
import 'package:chillhall_app/enums/imagetype_enum.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CircularImageView extends StatelessWidget{
  ImageTypeEnum imageTypeEnum;
  dynamic image;
  double radius;
  double height;
  double width;
  double borderHeight;
  dynamic borderColor;


  CircularImageView({Key? key, required this.imageTypeEnum, required this.image, this.radius=100,this.height=120,this.width=120,this.borderColor,this.borderHeight=6}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Container(
        decoration: BoxDecoration(
          color: borderColor??AppColors.black900Alpha020,
          border: Border.all(width: borderHeight,color: Colors.transparent),
        ),
        //padding: EdgeInsets.all(borderHeight),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(radius),
          child: loadImage(),
        ),
      ),
    );
  }

  Widget loadImage(){
    //if(imageTypeEnum==ImageTypeEnum.network) return Image.network(image,height: height??fixedHeight,width: width??fixedHeight,fit: BoxFit.fill);
    if(imageTypeEnum==ImageTypeEnum.file) return Image.file(image,height: height,width: width,fit: BoxFit.fill);
    if(imageTypeEnum==ImageTypeEnum.asset) return Image.asset(image,height: height,width: width,fit: BoxFit.fill,);
    if(imageTypeEnum==ImageTypeEnum.network) {
      return CachedNetworkImage(
      imageUrl: image,
      placeholder: (context, url) => Center(child: CircularProgressIndicator()),
      errorWidget: (context, url, error) => Icon(Icons.error),
        height: height,
        width: width,
        fit: BoxFit.fill,
    );
    }
    return Image.asset(AppImages.placeholder,height: height,width: width,fit: BoxFit.fill);
  }

}