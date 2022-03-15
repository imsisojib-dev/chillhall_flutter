import 'package:chillhall_app/components/basic_textfield.dart';
import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/components/imageview/circular_imageview.dart';
import 'package:chillhall_app/enums/imagetype_enum.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ArtistPortfolioScreen extends StatelessWidget{
  const ArtistPortfolioScreen({Key? key}) : super(key: key);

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
                BasicTextField(tittleText: "Full Name",hintText: "John",),
                SizedBox(height: 8,),
                BasicTextField(tittleText: "Last Name",hintText: "Doe",),
                SizedBox(height: 8,),
                BasicTextField(tittleText: "Artist Category",hintText: "select category",),
                SizedBox(height: 8,),
                BasicTextField(tittleText: "Interest",hintText: "select interests",),
                SizedBox(height: 8,),
                BasicTextField(tittleText: "Address",hintText: "address..",),
                SizedBox(height: 24,),

                Row(
                  children: [
                    Text("Social Media Link",style: TextDecorations.getNormalTextStyle(context,fontSize: 12.0),),
                    Expanded(child: Container(
                      color: AppColors.black800,
                      height: 1,
                    ),flex: 1,)
                  ],
                ),
                SizedBox(height: 8,),

                BasicTextField(tittleText: "Facebook Profile",hintText: "facebook id link",),
                SizedBox(height: 8,),
                BasicTextField(tittleText: "Instagram Profile",hintText: "Instagram Profile",),
                SizedBox(height: 8,),
                BasicTextField(tittleText: "Twitter Profile",hintText: "Twitter Profile",),
                SizedBox(height: 8,),
                BasicTextField(tittleText: "Youtube Profile",hintText: "Youtube Profile",),
                SizedBox(height: 8,),
                BasicTextField(tittleText: "Youtube Link",hintText: "Youtube Link",),
                SizedBox(height: 8,),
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