import 'package:chillhall_app/components/imageview/circular_imageview.dart';
import 'package:chillhall_app/enums/imagetype_enum.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:chillhall_app/screens/more/dashboards/dashboard_home_screen.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar/persistent-tab-view.dart';

class ProfileInfoSection extends StatelessWidget{
  const ProfileInfoSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).primaryColor,
      height: 210,
      width: MediaQuery.of(context).size.width,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 24,),
          CircularImageView(imageTypeEnum: ImageTypeEnum.asset, image: AppImages.consertSlider,height: 80.0,width: 80.0,),
          SizedBox(height: 8,),
          Text("Saiful Bari Badhon",style: Theme.of(context).textTheme.headline6,),
          InkWell(onTap: (){
            pushNewScreen(
              context,
              screen: const DashboardHomeScreen(),
              withNavBar: false, // OPTIONAL VALUE. True by default.
              pageTransitionAnimation: PageTransitionAnimation.cupertino,
            );
          },child: Text("View Dashboard",style: TextDecorations.getNormalTextStyle(context,color: AppColors.blue),)),
        ],
      ),
    );
  }

}