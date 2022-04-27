import 'package:chillhall_app/components/basic_textfield.dart';
import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/components/password_textfield.dart';
import 'package:chillhall_app/model/response_map.dart';
import 'package:chillhall_app/model/login_model.dart';
import 'package:chillhall_app/providers/auth_provider.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:chillhall_app/router/routes.dart';
import 'package:chillhall_app/screens/auth/auth_provider_item.dart';
import 'package:chillhall_app/screens/auth/signup/signup_screen.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:persistent_bottom_nav_bar/persistent-tab-view.dart';
import 'package:provider/provider.dart';


class LoginScreen extends StatelessWidget {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  LoginScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Container(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      IconButton(onPressed: (){
                        Navigator.pop(context);
                      }, icon: Icon(Icons.arrow_back_ios)),
                      SizedBox(height: 16,),
                      Center(
                        child: Column(
                          children: [
                            Image.asset(AppIcons.chillHallLogoMotto,width: 200,),
                          ],
                        ),
                      ),
                      SizedBox(height: 48,),
                      Text("Sign in",style: TextDecorations.geSemiBoldTextStyle(context,fontSize: 24.0),),
                      Row(
                        children: [
                          Text("Don't have an account?",style: TextDecorations.getNormalTextStyle(context,fontSize: 12.0),),
                          SizedBox(width: 4,),
                          InkWell(onTap: (){
                            pushNewScreen(
                              context,
                              screen: SignUpScreen(),
                              withNavBar: false, // OPTIONAL VALUE. True by default.
                              pageTransitionAnimation: PageTransitionAnimation.cupertino,
                            );
                          },child: Text("Create an account",style: TextDecorations.getNormalTextStyle(context,fontSize: 12.0,color: Colors.blue),))
                        ],
                      ),
                      SizedBox(height: 32,),
                      BasicTextField(
                        controller: _emailController,
                        tittleText: "Email or Phone Number",
                        hintText: "johndoe@gmail.com",
                      ),
                      SizedBox(height: 16,),
                      PasswordTextField(
                        controller: _passwordController,
                        tittleText: "Password",
                        hintText: "Password",
                      ),
                      SizedBox(height: 4,),
                      Align(alignment: Alignment.topRight,child: InkWell(onTap: (){

                      },child: Text("Forget password?",style: TextDecorations.getNormalTextStyle(context,fontSize: 12.0),)),),
                      SizedBox(height: 24,),
                      Consumer<AuthProvider>(
                        builder: (_,authProvider,child)=>!authProvider.loginLoading?ButtonFilled(
                          buttonText: "Sign in",
                          width: MediaQuery.of(context).size.width,height: 40,
                          checkAuthentication: false,
                          function: (){

                            if(_emailController.text.trim().isEmpty){
                              Fluttertoast.showToast(msg: "Email can't be empty.");
                              return;
                            }
                            if(_passwordController.text.trim().isEmpty){
                              Fluttertoast.showToast(msg: "Password can't be empty.");
                              return;
                            }

                            authProvider.login(
                                LoginModel(
                                    email: _emailController.text.trim(),
                                    password: _passwordController.text.trim()
                                )
                            ).then((value) {
                              ResponseMap apiResult = value as ResponseMap;
                              if(apiResult.message=="1" ||apiResult.message==1){
                                Fluttertoast.showToast(msg: "Login Successful.");
                                //Navigator.pushNamedAndRemoveUntil(context, Routes.MAIN_SCREEN, (route) => false);
                                Navigator.of(context).pop();
                              }else{
                                Fluttertoast.showToast(msg: "Login is unsuccessful.");
                              }
                            });
                          },
                        ):Center(child: CircularProgressIndicator()),
                      ),
                      SizedBox(height: 24,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Expanded(child: Container(color: AppColors.white10,height: 1,)),
                          SizedBox(width: 4,),
                          Text("Continue with"),
                          SizedBox(width: 4,),
                          Expanded(child: Container(color: AppColors.white10,height: 1,),),
                        ],
                      ),
                      SizedBox(height: 24,),
                      Row(
                        children: [
                          Expanded(child: AuthProviderItem(image: AppIcons.google_logo,),),
                          Expanded(child: AuthProviderItem(image: AppIcons.facebook_logo,),),
                          Expanded(child: AuthProviderItem(image: AppIcons.appple_logo,)),
                        ],
                      )


                    ],
                  ),
                ),
              )
            ],
          ),
        ),
    );
  }
}