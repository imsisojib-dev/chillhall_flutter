import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BenefitItem extends StatelessWidget{
  final String? benefitName;
  const BenefitItem({Key? key, this.benefitName}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(6),
      child: Column(
        children: [
          Container(
            height: 80,
            width: 80,
            decoration: BoxDecoration(
              color: AppColors.red400,
              borderRadius: BorderRadius.all(Radius.circular(200)),
            ),
            child: Center(
              child: Icon(Icons.contact_mail,size: 40,color: AppColors.white50,),
            ),
          ),
          SizedBox(height: 6,),
          Text(benefitName??"",textAlign: TextAlign.center,style: TextDecorations.getNormalTextStyle(context,color: AppColors.white25,fontSize: 12.0)),
        ],
      ),
    );
  }

}