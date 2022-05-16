import 'package:chillhall_app/resources/color_resources.dart';
import 'package:flutter/cupertino.dart';

import '../theme/text_theme.dart';

class TextBox extends StatelessWidget{
  final String? text;
  final String? tittleText;
  final String? additionalTittleText;
  final bool isMandatoryField;
  final Color enableBorderColor;
  const TextBox({Key? key, this.text,this.tittleText,this.additionalTittleText, this.enableBorderColor=AppColors.white10, this.isMandatoryField=false}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Visibility(
            visible: tittleText==null?false:true,
            child: Column(
              children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(children: [
                      Text(tittleText??"",style: TextDecorations.getNormalTextStyle(context),),
                      isMandatoryField?Text("*",style: TextDecorations.getNormalTextStyle(context,color: AppColors.red400),):Text(""),
                      Text(additionalTittleText??"",style: TextDecorations.getNormalTextStyle(context),),
                    ],),
                  ],),
                const SizedBox(height: 6,),
              ],
            )),
        Container(
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            border: Border.all(color: enableBorderColor),
            borderRadius: BorderRadius.circular(4),
          ),
          padding:  const EdgeInsets.fromLTRB(10, 16, 10, 16),
          child: Text(
            text??""
          ),
        )
      ],
    );
  }

}