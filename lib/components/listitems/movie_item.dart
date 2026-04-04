import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:chillhall_app/router/routes.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

class MovieItem extends StatelessWidget{
  final bool isNumberVisible;
  const MovieItem({Key? key, this.isNumberVisible=false}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return InkWell(
      onTap: (){
        PersistentNavBarNavigator.pushNewScreen(
          context,
          screen: RouteFinder.findRoute(Routes.MOVIE_DETAILS_SCREEN),
          withNavBar: true,
          pageTransitionAnimation: PageTransitionAnimation.cupertino,
        );
      },
      child: Card(
        margin: EdgeInsets.all(8),
        child: Container(
          width: 250,
          //padding: EdgeInsets.all(8),
          child: Stack(
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 250,
                    height: 135,
                    child: Image.asset(AppImages.demoTrending,fit: BoxFit.cover,),
                  ),
                  Padding(padding: EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Out of Heaven",style: TextDecorations.getBoldTextStyle(context,fontSize: 18.0)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Fantasy",
                              style: TextDecorations.getNormalTextStyle(context,color: AppColors.white25,fontSize: 14.0),
                              textAlign: TextAlign.center,),
                            Row(

                              children: [
                                Icon(Icons.star,color: AppColors.white25,size: 18,),
                                SizedBox(width: 6,),
                                Text("4.5",
                                  style: TextDecorations.getNormalTextStyle(context,color: AppColors.white25,fontSize: 14.0),
                                  textAlign: TextAlign.center,),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),)
                ],
              ),
              Visibility(
                visible: isNumberVisible,
                child: Positioned(
                  top: 0,
                  left: 0,
                  child: ClipRRect(
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(8),bottomRight: Radius.circular(8)),
                    child: Container(
                      height: 35,
                      width: 35,
                      color: AppColors.red400,
                      child: Center(child: Text("#1",style: TextDecorations.getBoldTextStyle(context,fontSize: 16.0),)),
                    ),
                  ),),
              ),
            ],
          ),
        ),
      ),
    );
  }

}