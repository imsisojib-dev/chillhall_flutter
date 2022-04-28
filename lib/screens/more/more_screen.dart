import 'package:chillhall_app/components/buttons/button_stroke.dart';
import 'package:chillhall_app/providers/auth_provider.dart';
import 'package:chillhall_app/router/routes.dart';
import 'package:chillhall_app/screens/auth/login/login_screen.dart';
import 'package:chillhall_app/screens/more/profile_info_section.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:persistent_bottom_nav_bar/persistent-tab-view.dart';
import 'package:provider/provider.dart';

import 'more_item.dart';

class MoreScreen extends StatelessWidget{
  const MoreScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: ProfileInfoSection(),
          ),
          SliverToBoxAdapter(
            child: Column(
              children: [
                MoreItem(name: "Dark Mode",suffix: Switch(value: true,onChanged: (value){},),),
                MoreItem(name: "Host Show",suffix: Icon(Icons.arrow_forward_ios_outlined,),route: Routes.HOW_TO_HOST_SHOW,),
                MoreItem(name: "Buy Ticket",suffix: Icon(Icons.arrow_forward_ios_outlined),route: Routes.HOW_TO_BUY_TICKET,),
                MoreItem(name: "Find Token",suffix: Icon(Icons.arrow_forward_ios_outlined),route: Routes.FIND_YOUR_TICKET,),
                MoreItem(name: "Package",suffix: Icon(Icons.arrow_forward_ios_outlined),route: Routes.MORE_PACKAGES,),
                MoreItem(name: "Voucher Card",suffix: Icon(Icons.arrow_forward_ios_outlined),route: Routes.MORE_VOUCHERS,),
                MoreItem(name: "Submit Your Content",suffix: Icon(Icons.arrow_forward_ios_outlined),route: Routes.SUBMIT_YOUR_CONTENT,),
                MoreItem(name: "About",suffix: Icon(Icons.arrow_forward_ios_outlined),route: Routes.MORE_ABOUT_US,),
                MoreItem(name: "Contact",suffix: Icon(Icons.arrow_forward_ios_outlined),route: Routes.MORE_CONTACT,),
                MoreItem(name: "Privacy Policy",suffix: Icon(Icons.arrow_forward_ios_outlined),route: Routes.MORE_PRIVACY_POLICY,),
                //MoreItem(name: "Logout",suffix: Icon(Icons.arrow_forward_ios_outlined),style: TextDecorations.getNormalTextStyle(context,color: AppColors.red400),route: Routes.LOGIN,),
                SizedBox(height: 8,),
                Consumer<AuthProvider>(
                  builder: (_,authProvider,child){
                    return Container(
                      margin: EdgeInsets.symmetric(horizontal: 16),
                      child: ButtonStroke(
                        //buttonColor: Theme.of(context).primaryColor,
                        buttonText: authProvider.authStatus?"Logout":"Sign In",
                        width: MediaQuery.of(context).size.width,
                        function: (){
                          if(authProvider.authStatus){
                            //means logged in
                            authProvider.logout();
                            Fluttertoast.showToast(msg: "Logout Successful");
                          }
                          pushNewScreen(context, screen: LoginScreen(),withNavBar: false);
                        },
                      ),
                    );
                  },
                ),
                SizedBox(height: 40,),
              ],
            ),
          )
        ],
      ),
    );
  }

}