import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/components/buttons/button_stroke.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class InvitedFriendItem extends StatelessWidget{
  const InvitedFriendItem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("rasel@gmail.com",style: TextDecorations.geSemiBoldTextStyle(context,),),
                    Text("07-05-2021",style: TextDecorations.getNormalTextStyle(context,color: AppColors.white25,fontSize: 14.0),),
                  ],
                ),
              ),
              Column(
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