import 'package:chillhall_app/components/appbar/basic_sliver_appbar.dart';
import 'package:chillhall_app/components/basic_textfield.dart';
import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/components/multiline_textfield.dart';
import 'package:chillhall_app/providers/appinfo_provider.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class ContactScreen extends StatelessWidget{
  const ContactScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          BasicSliverAppBar(tittle: "Contact",),
          Consumer<AppInfoProvider>(
            builder:(_,appInfoProvider, child) => SliverToBoxAdapter(
              child: Container(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Contact Info",
                      style: TextDecorations.getBoldTextStyle(context),
                    ),
                    SizedBox(height: 8,),
                    Row(
                      children: [
                        Icon(Icons.mail_outline,color: AppColors.white25,size: 14,),
                        SizedBox(width: 4,),
                        Text(appInfoProvider.appInfos[0].email??"",style: TextDecorations.getNormalTextStyle(context,color: AppColors.white25,fontSize: 14.0),),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(Icons.call,color: AppColors.white25,size: 14,),
                        SizedBox(width: 4,),
                        Text(appInfoProvider.appInfos[0].whatsapp??"",style: TextDecorations.getNormalTextStyle(context,color: AppColors.white25,fontSize: 14.0),),
                      ],
                    ),
                    SizedBox(height: 32,),

                    //text fields
                    BasicTextField(tittleText: "Your Name",hintText: "Your Name",),
                    SizedBox(height: 8.h,),
                    BasicTextField(tittleText: "Email Address",hintText: "demo@gmail.com",),
                    SizedBox(height: 8.h,),
                    BasicTextField(tittleText: "Contact Number",hintText: "Contact Number",),
                    SizedBox(height: 8.h,),
                    MultilineTextField(tittleText: "Message",hintText: "write here...",),
                    SizedBox(height: 16.h,),
                    ButtonFilled(width: MediaQuery.of(context).size.width,buttonText: "Send",),

                  ],
                ),
              ),
            )
          ),

        ],
      ),
    );
  }

}