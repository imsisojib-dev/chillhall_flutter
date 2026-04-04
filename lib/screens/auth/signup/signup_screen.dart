import 'package:chillhall_app/components/basic_textfield.dart';
import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/components/password_textfield.dart';
import 'package:chillhall_app/model/response_map.dart';
import 'package:chillhall_app/model/signup_model.dart';
import 'package:chillhall_app/providers/auth_provider.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:chillhall_app/router/routes.dart';
import 'package:chillhall_app/screens/auth/login/login_screen.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import 'package:provider/provider.dart';

import '../auth_provider_item.dart';

class SignUpScreen extends StatelessWidget{
  SignUpScreen({Key? key}) : super(key: key);

  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<AuthProvider>(
        builder: (_,authProvider,child)=>SafeArea(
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
                      Text("Sign up",style: TextDecorations.geSemiBoldTextStyle(context,fontSize: 24.0),),
                      Row(
                        children: [
                          Text("Already have account?",style: TextDecorations.getNormalTextStyle(context,fontSize: 12.0),),
                          SizedBox(width: 4,),
                          InkWell(onTap: (){
                            PersistentNavBarNavigator.pushNewScreen(
                              context,
                              screen: LoginScreen(),
                              withNavBar: false, // OPTIONAL VALUE. True by default.
                              pageTransitionAnimation: PageTransitionAnimation.cupertino,
                            );
                          },child: Text("Sign in",style: TextDecorations.getNormalTextStyle(context,fontSize: 12.0,color: Colors.blue),))
                        ],
                      ),
                      SizedBox(height: 32,),
                      BasicTextField(
                        tittleText: "Name",
                        hintText: "John Doe",
                        controller: _nameController,
                      ),
                      SizedBox(height: 16,),
                      BasicTextField(
                        tittleText: "Email or Phone Number",
                        hintText: "johndoe@gmail.com",
                        controller: _emailController,
                      ),
                      SizedBox(height: 16,),
                      PasswordTextField(
                        tittleText: "Password",
                        hintText: "Password",
                        controller: _passwordController,
                      ),
                      SizedBox(height: 24,),
                      !authProvider.registerLoading?ButtonFilled(
                        checkAuthentication: false,
                        buttonText: "Sign Up",
                        width: MediaQuery.of(context).size.width,
                        height: 40,
                        function: (){
                          if(_nameController.text.toString().isEmpty){
                            Fluttertoast.showToast(msg: "Name can't be empty.");
                            return;
                          }
                          if(_emailController.text.toString().isEmpty){
                            Fluttertoast.showToast(msg: "Email can't be empty.");
                            return;
                          }
                          if(_passwordController.text.toString().isEmpty){
                            Fluttertoast.showToast(msg: "Password can't be empty.");
                            return;
                          }

                          authProvider.register(
                              SignUpModel(
                                name: _nameController.text.toString(),
                                email: _emailController.text.toString(),
                                password: _passwordController.text.toString()
                              )
                          ).then((value) {
                            ResponseMap apiResult = value as ResponseMap;
                            if(apiResult.message=="1" ||apiResult.message==1){
                              Fluttertoast.showToast(msg: "Registration Successful. Please login now.",backgroundColor: Colors.green,toastLength: Toast.LENGTH_LONG);
                              Navigator.of(context).pop();
                            }else{
                              Fluttertoast.showToast(msg: "Registration is unsuccessful.",backgroundColor: Colors.redAccent);
                            }
                          });
                        },
                      ):Center(child: CircularProgressIndicator()),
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
                        children: const [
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
      ),
    );
  }
  
}