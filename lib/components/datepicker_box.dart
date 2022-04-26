import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../helpers/widget_helper.dart';

class DatePickerBox extends StatelessWidget{
  String? initialValue;
  final String? hintText;
  final String? tittleText;
  final String? additionalTittleText;
  final Function? onChanged;
  bool isMandatoryField;
  Color? enableBorderColor;
  DatePickerBox({this.initialValue,this.tittleText,this.additionalTittleText, this.hintText,this.onChanged, this.enableBorderColor=AppColors.white10,required this.isMandatoryField});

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
          decoration: BoxDecoration(
            border: Border.all(color: enableBorderColor??AppColors.white10)
          ),
          padding: EdgeInsets.only(left: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              (initialValue==null)?Text(hintText??"",style: const TextStyle(
                color: AppColors.white25,
                fontSize: 13,
              ),): Text(initialValue??""),
              IconButton(onPressed: (){
                showDatePicker(context);
              }, icon: Icon(Icons.calendar_today,color: AppColors.red400,))
            ],
          ),
        )
      ],
    );
  }

  showDatePicker(BuildContext context) async {
    String? date = await WidgetHelper.showDate(context);
    if(onChanged!=null) onChanged!(date);
  }

}