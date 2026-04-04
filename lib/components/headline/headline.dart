import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HeadLine extends StatelessWidget{
  final String? tittleText;
  final String? captionText;
  final Widget? suffix;

  const HeadLine({Key? key, this.tittleText, this.captionText, this.suffix}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(height: 20,width: 4,color: AppColors.red400,),
            SizedBox(width: 8,),
            Text(tittleText??"",style: Theme.of(context).textTheme.displayMedium,)
          ],
        ),
        suffix==null?Text(captionText??"",style: TextDecorations.getNormalTextStyle(context,fontSize: 16.0),):suffix!
      ],
    );
  }

}