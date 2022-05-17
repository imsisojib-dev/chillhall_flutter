import 'package:chillhall_app/components/basic_textfield.dart';
import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/components/imageview/circular_imageview.dart';
import 'package:chillhall_app/components/password_textfield.dart';
import 'package:chillhall_app/components/textbox.dart';
import 'package:chillhall_app/enums/imagetype_enum.dart';
import 'package:chillhall_app/providers/auth_provider.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class UserProfileScreen extends StatelessWidget{
  const UserProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Consumer<AuthProvider>(
            builder: (_,authProvider,child){
              return Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    CircularImageView(imageTypeEnum: ImageTypeEnum.asset, image: AppImages.placeholder,height: 80.0,width: 80.0,),
                    SizedBox(height: 16,),
                    BasicTextField(
                      tittleText: "Name",
                      hintText: "John Doe",
                      initialValue: authProvider.userData?.name,
                      onChanged: (value){
                        var data = authProvider.profileUpdateRequest;
                        data.name = value;
                        authProvider.updateProfileRequest(data);
                      },
                    ),
                    SizedBox(height: 8,),
                    TextBox(
                      tittleText: "Email Address",
                      text: authProvider.userData?.email,
                    ),
                    SizedBox(height: 8,),
                    PasswordTextField(
                      tittleText: "Old Password",
                      hintText: "******",
                      onChanged: (value){
                        var data = authProvider.profileUpdateRequest;
                        data.oldPassword = value;
                        authProvider.updateProfileRequest(data);
                      },
                    ),
                    SizedBox(height: 8,),
                    PasswordTextField(
                      tittleText: "New Password",
                      hintText: "type password",
                      onChanged: (value){
                        var data = authProvider.profileUpdateRequest;
                        data.password = value;
                        authProvider.updateProfileRequest(data);
                      },
                    ),
                    SizedBox(height: 8,),
                    PasswordTextField(
                      tittleText: "Confirm New Password",
                      hintText: "type password",
                      onChanged: (value){
                        var data = authProvider.profileUpdateRequest;
                        data.confimrPassword = value;
                        authProvider.updateProfileRequest(data);
                      },
                    ),
                    SizedBox(height: 24,),
                    authProvider.loadingUpdateProfile?Center(child: CircularProgressIndicator(),):
                    ButtonFilled(
                      buttonText: "Update Profile",
                      width: MediaQuery.of(context).size.width,
                      function: (){
                        authProvider.updateProfile();
                      },
                    ),
                    SizedBox(height: 40,),
                  ],
                ),
              );
            },
          )
        )
      ],
    );
  }

}