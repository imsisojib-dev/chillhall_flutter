import 'package:chillhall_app/components/buttons/button_stroke.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PackageItem extends StatelessWidget{
  final String demoText = """Next renewal will cost \$3.99\nAuto renew 1 month upon expiry.\nCancel anytime""";
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Container(
        padding: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("First Month Free Trail",style: TextDecorations.getNormalTextStyle(context,color: AppColors.white25,fontSize: 12.0),),
            SizedBox(height: 16,),
            Text("Standard Monthly Subscription",style: TextDecorations.getBoldTextStyle(context,fontSize: 16.0),),
            Row(
              children: [
                Text("\$25",style: TextDecorations.getBoldTextStyle(context,fontSize: 16.0)),
                SizedBox(width: 8,),
                Text("\$40",style: TextStyle(decoration: TextDecoration.lineThrough,color: AppColors.white25,fontWeight: FontWeight.bold)),
              ],
            ),
            SizedBox(height: 16,),
            Text(demoText,style: TextDecorations.getNormalTextStyle(context,color: AppColors.white25),),
            SizedBox(height: 8,),
            Container(width: MediaQuery.of(context).size.width,height: .5,color: AppColors.white10,),
            SizedBox(height: 8,),
            Row(
              children: [
                Icon(Icons.screen_search_desktop,size: 16,color: AppColors.white25),
                SizedBox(width: 4,),
                Text("2 Screens",style: TextDecorations.getNormalTextStyle(context,fontSize: 12.0,color: AppColors.white25),)
              ],
            ),
            SizedBox(height: 4,),
            Row(
              children: [
                Icon(Icons.screen_search_desktop,size: 16,color: AppColors.white25),
                SizedBox(width: 4,),
                Text("Full HD 1080p",style: TextDecorations.getNormalTextStyle(context,fontSize: 12.0,color: AppColors.white25),)
              ],
            ),
            SizedBox(height: 4,),
            Row(
              children: [
                Icon(Icons.screen_search_desktop,size: 16,color: AppColors.white25,),
                SizedBox(width: 4,),
                Text("Advance Viewing",style: TextDecorations.getNormalTextStyle(context,fontSize: 12.0,color: AppColors.white25),)
              ],
            ),
            SizedBox(height: 16,),
            ButtonStroke(buttonText: "Buy Now",buttonColor: Theme.of(context).primaryColor,width: MediaQuery.of(context).size.width,buttonTextStyle: TextDecorations.getNormalTextStyle(context,color: AppColors.red400),),

          ],
        ),
      ),
    );
  }

}