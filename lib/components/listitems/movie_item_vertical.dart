import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/components/buttons/button_stroke.dart';
import 'package:chillhall_app/components/imageview/circular_imageview.dart';
import 'package:chillhall_app/enums/imagetype_enum.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:chillhall_app/router/routes.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar/persistent-tab-view.dart';

class MovieItemVertical extends StatelessWidget{
  final bool isNumberVisible;
  const MovieItemVertical({Key? key, this.isNumberVisible=false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
       /* pushNewScreen(
          context,
          screen: RouteFinder.findRoute(Routes.MOVIE_DETAILS_SCREEN),
          withNavBar: true, // OPTIONAL VALUE. True by default.
          pageTransitionAnimation: PageTransitionAnimation.cupertino,
        );*/
      },
      child: Card(
        margin: EdgeInsets.all(8),
        child: Container(
          width: 250,
          //padding: EdgeInsets.all(8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 100,
                child: Image.asset(AppImages.demoTrending,fit: BoxFit.cover,),
              ),
              Padding(padding: EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Out of Heaven",style: TextDecorations.getBoldTextStyle(context,fontSize: 18.0)),
                    Text("Episode 21",
                      style: TextDecorations.getNormalTextStyle(context,color: AppColors.white25,fontSize: 14.0),
                      textAlign: TextAlign.center,),
                  ],
                ),)
            ],
          ),
        ),
      ),
    );
  }

}