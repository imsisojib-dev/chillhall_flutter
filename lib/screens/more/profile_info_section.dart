import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/components/imageview/circular_imageview.dart';
import 'package:chillhall_app/enums/imagetype_enum.dart';
import 'package:chillhall_app/providers/auth_provider.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:chillhall_app/screens/auth/login/login_screen.dart';
import 'package:chillhall_app/screens/more/dashboards/dashboard_home_screen.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import 'package:provider/provider.dart';

class ProfileInfoSection extends StatelessWidget{
  const ProfileInfoSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (_,authProvider,child){
        return authProvider.authStatus?Container(
          color: Theme.of(context).primaryColor,
          height: 210,
          width: MediaQuery.of(context).size.width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 24,),
              CircularImageView(imageTypeEnum: ImageTypeEnum.asset, image: AppImages.placeholder,height: 80.0,width: 80.0,),
              SizedBox(height: 8,),
              Text(authProvider.userData?.name??"",style: Theme.of(context).textTheme.displayLarge,),
              InkWell(onTap: (){
                PersistentNavBarNavigator.pushNewScreen(
                  context,
                  screen: const DashboardHomeScreen(),
                  withNavBar: false, // OPTIONAL VALUE. True by default.
                  pageTransitionAnimation: PageTransitionAnimation.cupertino,
                );
              },child: Text("View Dashboard",style: TextDecorations.getNormalTextStyle(context,color: AppColors.blue),)),
            ],
          ),
        ):Container(
          color: Theme.of(context).primaryColor,
          height: 210,
          width: MediaQuery.of(context).size.width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 24,),
              Image.asset(AppIcons.chillHallLogoMotto,height: 80,),
              SizedBox(height: 8,),
              ButtonFilled(
                buttonText: "Sign in",
                function: (){
                  PersistentNavBarNavigator.pushNewScreen(context, screen: LoginScreen(),withNavBar: false);
                },
              )
            ],
          ),
        );
      },
    );
  }

}