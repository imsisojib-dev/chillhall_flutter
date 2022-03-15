import 'package:chillhall_app/resources/images.dart';
import 'package:flutter/cupertino.dart';

class ArtistProfileSliderItem extends StatelessWidget{
  const ArtistProfileSliderItem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      width: MediaQuery.of(context).size.width,
      child: Image.asset(AppImages.videoPreview,fit: BoxFit.cover,),
    );
  }

}