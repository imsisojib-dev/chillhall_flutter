import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

import '../resources/color_resources.dart';
import '../theme/text_theme.dart';

class IntlPhoneTextField extends StatefulWidget{
  final Color enableBorderColor;
  final String? hintText;
  final String? tittleText;
  final String? initialPhoneNumber;
  final String? initialCountryCode;
  final TextEditingController? controller;
  final Function? onChanged;
  final String? additionalTittleText;
  final bool isMandatoryField;
  const IntlPhoneTextField({Key? key, this.enableBorderColor=AppColors.white10, this.hintText, this.tittleText, this.controller, this.onChanged, this.isMandatoryField=false, this.additionalTittleText, this.initialPhoneNumber, this.initialCountryCode,}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _IntlPhoneTextFieldState(enableBorderColor: enableBorderColor, hintText: hintText);
  }

}

class _IntlPhoneTextFieldState extends State<IntlPhoneTextField>{

  Color enableBorderColor;
  final String? hintText;
  _IntlPhoneTextFieldState({required this.enableBorderColor,this.hintText,});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
      Visibility(
          visible: widget.tittleText==null?false:true,
          child: Column(
            children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(children: [
                    Text(widget.tittleText??"",style: TextDecorations.getNormalTextStyle(context),),
                    widget.isMandatoryField?Text("*",style: TextDecorations.getNormalTextStyle(context,color: AppColors.red400),):Text(""),
                    Text(widget.additionalTittleText??"",style: TextDecorations.getNormalTextStyle(context),),
                  ],),
                ],),
              const SizedBox(height: 6,),
            ],
          )),
      IntlPhoneField(
        //controller: widget.controller,
        initialValue: widget.initialPhoneNumber,
        initialCountryCode: widget.initialCountryCode,
        dropDownIcon: const Icon(
          Icons.arrow_drop_down,
          color: Colors.blueGrey,
        ),
        dropdownDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
        ),
        decoration: InputDecoration(
          counterText: "",
          contentPadding: const EdgeInsets.fromLTRB(10, 16, 10, 16),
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
        //style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        onCountryChanged: (selectionData) {
          if(widget.onChanged!=null) widget.onChanged!(selectionData.countryISOCode!,selectionData.number!);
        },
      ),
    ],);
  }

}

