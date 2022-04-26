import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';


class MultilineTextField extends StatefulHookWidget{
  final String? initialValue;
  final String? hintText;
  final String? tittleText;
  final String? additionalTittleText;
  final TextEditingController? controller;
  final TextInputType? inputType;
  final Function? onChanged;
  final bool isMandatoryField;
  final Color enableBorderColor;
  final int maxLines;
  ///Reason to make this component: basically we need textfield with tittle. so here it is.
  ///tittleText: if it is null, then tittle won't be shown.
  MultilineTextField({Key? key, this.initialValue, this.maxLines = 7, this.tittleText, this.additionalTittleText, this.controller, this.inputType, this.hintText,this.onChanged,this.isMandatoryField=false,this.enableBorderColor=AppColors.white10}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _MultilineTextFieldState(maxLines: maxLines,tittleText: tittleText,additionalTittleText: additionalTittleText,hintText: hintText,controller: controller,inputType: inputType,onChanged: onChanged, enableBorderColor: enableBorderColor, isMandatoryField: isMandatoryField);
  }

}

class _MultilineTextFieldState extends State<MultilineTextField>{
  final String? initialValue;
  final String? hintText;
  final String? tittleText;
  final String? additionalTittleText;
  final TextEditingController? controller;
  final TextInputType? inputType;
  final Function? onChanged;
  bool isMandatoryField;
  Color enableBorderColor;
  final int maxLines;
  _MultilineTextFieldState({this.initialValue,required this.maxLines, this.tittleText,this.additionalTittleText, this.controller, this.inputType, this.hintText,this.onChanged,required this.enableBorderColor,required this.isMandatoryField});

  @override
  void dispose() {
    //controller.dispose();
    super.dispose();
  }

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
        TextFormField(
          initialValue: initialValue,
          onChanged: (value){
            if(onChanged != null) onChanged!(value);
          },
          scrollPhysics: const BouncingScrollPhysics(),
          maxLines: maxLines,
          controller: controller,
          keyboardType: inputType,
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
            isDense: true,
            enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: enableBorderColor,
                ),
                borderRadius: BorderRadius.circular(4)
            ),
            border: OutlineInputBorder(
                borderSide: BorderSide(
                    width: 1,
                    color: enableBorderColor,
                    style: BorderStyle.solid
                ),
                borderRadius: BorderRadius.circular(4)
            ),
            hintText: hintText,
            hintStyle: TextStyle(
              color: AppColors.white25,
              fontSize: 13,
            ),

          ),
        ),
      ],
    );
  }

}