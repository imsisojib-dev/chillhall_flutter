import 'package:chillhall_app/providers/auth_provider.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/router/routes.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:persistent_bottom_nav_bar/persistent-tab-view.dart';
import 'package:provider/provider.dart';

class ButtonStroke extends StatelessWidget{

  final String? buttonText;
  final Color buttonColor;
  final double width;
  final double height;
  final double borderRadius;
  final TextStyle? buttonTextStyle;
  final String? route;
  final Function? function;
  final bool checkAuthentication;

  const ButtonStroke({Key? key,this.buttonText,this.buttonColor=AppColors.red400,this.width=100,this.height=35,this.borderRadius=8,this.buttonTextStyle, this.route, this.function, this.checkAuthentication=false}):super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
          color: buttonColor,
          border: Border.all(
            color: AppColors.red400,
            width: 1,
            style: BorderStyle.solid,
          ),
          borderRadius: BorderRadius.all(Radius.circular(borderRadius))
      ),
      child: MaterialButton(
        padding: EdgeInsets.all(0),
        onPressed: (){

          if(checkAuthentication && !Provider.of<AuthProvider>(context,listen: false).authenticationStatus){
            Navigator.pushNamed(context, Routes.LOGIN);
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
              withNavBar: true, // OPTIONAL VALUE. True by default.
              pageTransitionAnimation: PageTransitionAnimation.cupertino,
            );
          }
        },
        child: Text(buttonText??"",style: buttonTextStyle,),
      ),
    );
  }

}