import 'package:chillhall_app/components/basic_textfield.dart';
import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/components/imageview/circular_imageview.dart';
import 'package:chillhall_app/components/password_textfield.dart';
import 'package:chillhall_app/enums/imagetype_enum.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class UserProfileScreen extends StatelessWidget{
  const UserProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Center(
                  child: CircularImageView(
                    image: AppImages.consertSlider,
                    imageTypeEnum: ImageTypeEnum.asset,
                  ),
                ),
                SizedBox(height: 16,),
                BasicTextField(tittleText: "Name",hintText: "John Doe",),
                SizedBox(height: 8,),
                BasicTextField(tittleText: "Email Address",hintText: "johndoe@gmail.com",),
                SizedBox(height: 8,),
                PasswordTextField(
                  tittleText: "Old Password",
                  hintText: "******",
                ),
                SizedBox(height: 8,),
                PasswordTextField(
                  tittleText: "New Password",
                  hintText: "type password",
                ),
                SizedBox(height: 8,),
                PasswordTextField(
                  tittleText: "Confirm New Password",
                  hintText: "type password",
                ),
                SizedBox(height: 24,),
                ButtonFilled(buttonText: "Update Profile",width: MediaQuery.of(context).size.width,),
                SizedBox(height: 40,),
              ],
            ),
          ),
        )
      ],
    );
  }

}