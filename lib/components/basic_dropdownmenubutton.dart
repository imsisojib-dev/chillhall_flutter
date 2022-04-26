import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BasicDropdownMenuButton extends StatefulWidget{
  final String? initialValue;
  final String? hintText;
  final String? tittleText;
  final String? additionalTittleText;
  final bool isMandatoryField;
  final List<String> items;
  final Function? onChanged;
  const BasicDropdownMenuButton({Key? key, this.hintText, this.tittleText, this.additionalTittleText, this.isMandatoryField=false, this.initialValue, required this.items, this.onChanged}) : super(key: key);

  @override
  State<BasicDropdownMenuButton> createState() => _BasicDropdownMenuButtonState(slectedValue: initialValue);
}

class _BasicDropdownMenuButtonState extends State<BasicDropdownMenuButton> {

  String? slectedValue;

  _BasicDropdownMenuButtonState({this.slectedValue});


  @override
  Widget build(BuildContext context) {
    return Column(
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
        DropdownButtonFormField(
        icon: Icon(Icons.keyboard_arrow_down_outlined),
        decoration: InputDecoration(
            enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: AppColors.white10,
                ),
                borderRadius: BorderRadius.circular(4)
            ),
            border: OutlineInputBorder(
                borderSide: BorderSide(
                    width: 1,
                    color: AppColors.white10,
                    style: BorderStyle.solid
                ),
                borderRadius: BorderRadius.circular(4)
            ),
            filled: true,
            isDense: true,
            hintStyle: TextDecorations.getNormalTextStyle(context,color: AppColors.white25,fontSize: 12.0),
            hintText: widget.hintText??"",
            fillColor: Theme.of(context).primaryColorDark),
        value: slectedValue,
        onChanged: (String? value) {
          if(widget.onChanged!=null) widget.onChanged!(value);
        },
        items: widget.items
            .map((cityTitle) => DropdownMenuItem(
            value: cityTitle, child: Text("$cityTitle",style: TextDecorations.getNormalTextStyle(context),)))
            .toList(),
      ),
      ]
    );
  }
}