import 'package:chillhall_app/providers/auth_provider.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/router/routes.dart';
import 'package:chillhall_app/screens/artist_profile/artist_profile_screen.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar/persistent-tab-view.dart';
import 'package:provider/provider.dart';

class ButtonFilled extends StatelessWidget{
  
  final String? buttonText;
  final Color buttonColor;
  final double width;
  final double height;
  final double borderRadius;
  final TextStyle? buttonTextStyle;
  final String? route;
  final bool withNavBar;
  final Function? function;
  final bool checkAuthentication;

  ///only one can be used either route or function
  const ButtonFilled({Key? key,this.buttonText,this.buttonColor=AppColors.red400,this.width=100,this.height=35,this.borderRadius=8,this.buttonTextStyle, this.route, this.withNavBar=true, this.function, this.checkAuthentication=false}):super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: buttonColor,
        borderRadius: BorderRadius.all(Radius.circular(borderRadius))
      ),
      child: MaterialButton(
        padding: EdgeInsets.all(0),
        onPressed: (){

          if(checkAuthentication && !Provider.of<AuthProvider>(context,listen: false).authenticationStatus){
            //Navigator.pushNamed(context, Routes.LOGIN);
            pushNewScreen(
              context,
              screen: RouteFinder.findRoute(Routes.LOGIN),
              withNavBar: false, // OPTIONAL VALUE. True by default.
              pageTransitionAnimation: PageTransitionAnimation.cupertino,
            );
            return;
          }

          //function will check first
          if(function!=null){
            function!();
            return;
          }

          if(route!=null) {
            pushNewScreen(
              context,
              screen: RouteFinder.findRoute(route!),
              withNavBar: withNavBar, // OPTIONAL VALUE. True by default.
              pageTransitionAnimation: PageTransitionAnimation.cupertino,
            );
          }
        },
        child: Text(buttonText??"",style: buttonTextStyle,),
      ),
    );
  }
  
}