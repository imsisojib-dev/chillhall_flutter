import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/components/buttons/button_stroke.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TicketItem extends StatelessWidget{
  const TicketItem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("07-05-2022",style: TextDecorations.getNormalTextStyle(context,color: Colors.blue,fontSize: 14.0),),
                    Text("Gane Gane Miluk Pran",style: TextDecorations.geSemiBoldTextStyle(context,fontSize: 18.0),),
                    Text("Artist: Ramita Ray Chowdhury",style: TextDecorations.getNormalTextStyle(context,color: AppColors.white25,fontSize: 14.0),),
                    Text("Platform: Zoom",style: TextDecorations.getNormalTextStyle(context,color: AppColors.white25,fontSize: 14.0),),
                    SizedBox(height: 8.h,),
                    ButtonFilled(
                      buttonText: "pending",
                      buttonColor: Color(0x80FFCA2C),
                      height: 24,
                      width: 70,
                      buttonTextStyle: TextDecorations.getNormalTextStyle(context,fontSize: 12.0,color: Color(0xFFFFCA2C),),
                    ),
                    SizedBox(height: 8.h,),
                  ],
                ),
              ),
              Column(
                //mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text("\$10",style: TextDecorations.geSemiBoldTextStyle(context,fontSize: 18.0),),
                ],),
              SizedBox(height: 4,),
            ],
          ),
          SizedBox(height: 4,),
          Container(
            color: AppColors.white10,
            width: MediaQuery.of(context).size.width,
            height: 1,
          ),
        ],
      ),
    );
  }

}