import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BuyNowSection extends StatelessWidget{
  const BuyNowSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).primaryColor,
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Price",),
              Row(
                children: [
                  Text("\$25",style: TextDecorations.getBoldTextStyle(context,fontSize: 20.0)),
                  SizedBox(width: 8,),
                  Text("\$40",style: TextStyle(decoration: TextDecoration.lineThrough,color: AppColors.white25,fontWeight: FontWeight.bold)),
                ],
              )
            ],
          ),flex: 1,),
          ButtonFilled(buttonText: "Buy Now",width: 200,)
        ],
      ),
    );
  }

}