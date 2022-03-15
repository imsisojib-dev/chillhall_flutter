import 'package:carousel_slider/carousel_slider.dart';
import 'package:chillhall_app/components/headline/headline.dart';
import 'package:chillhall_app/components/imageview/circular_imageview.dart';
import 'package:chillhall_app/components/listitems/artist_profile_item.dart';
import 'package:chillhall_app/enums/imagetype_enum.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:flutter/cupertino.dart';

class RelatedActorSection extends StatelessWidget{
  final String? tittleText;
  final String? captionText;
  const RelatedActorSection({Key? key, this.tittleText, this.captionText}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Column(
        children: [
          HeadLine(tittleText: tittleText??"",captionText: captionText??"",),
          Container(
            width: MediaQuery.of(context).size.width,
            height: 150,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: <Widget>[
                CircularImageView(imageTypeEnum: ImageTypeEnum.asset, image: AppImages.consertSlider),
                CircularImageView(imageTypeEnum: ImageTypeEnum.asset, image: AppImages.consertSlider),
                CircularImageView(imageTypeEnum: ImageTypeEnum.asset, image: AppImages.consertSlider),
                CircularImageView(imageTypeEnum: ImageTypeEnum.asset, image: AppImages.consertSlider),
                CircularImageView(imageTypeEnum: ImageTypeEnum.asset, image: AppImages.consertSlider),
                CircularImageView(imageTypeEnum: ImageTypeEnum.asset, image: AppImages.consertSlider),
              ],
            ),
          ),
        ],
      ),
    );
  }

}