import 'package:chillhall_app/enums/imagetype_enum.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:flutter/cupertino.dart';

class CircularImageView extends StatelessWidget{
  ImageTypeEnum imageTypeEnum;
  dynamic image;
  dynamic radius;
  dynamic height;
  dynamic width;
  dynamic borderHeight;
  dynamic borderColor;

  double fixedHeight = 150.0;

  CircularImageView({Key? key, required this.imageTypeEnum, required this.image, this.radius,this.height,this.width,this.borderColor,this.borderHeight}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius??200.0),
      child: Container(
        color: borderColor??AppColors.black900Alpha020,
        padding: EdgeInsets.all(borderHeight??4.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(radius??200.0),
          child: loadImage(),
        ),
      ),
    );
  }

  Widget loadImage(){
    if(imageTypeEnum==ImageTypeEnum.network) return Image.network(image,height: height??fixedHeight,width: width??fixedHeight,fit: BoxFit.fill);
    if(imageTypeEnum==ImageTypeEnum.file) return Image.file(image,height: height??fixedHeight,width: width??fixedHeight,fit: BoxFit.fill);
    if(imageTypeEnum==ImageTypeEnum.asset) return Image.asset(image,height: height??fixedHeight,width: width??fixedHeight,fit: BoxFit.fill,);
    return Image.asset(AppImages.placeholder,height: height??fixedHeight,width: width??fixedHeight,fit: BoxFit.fill);
  }

}