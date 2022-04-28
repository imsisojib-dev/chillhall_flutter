import 'package:chillhall_app/components/basic_textfield.dart';
import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/helpers/accesscode_clipper.dart';
import 'package:chillhall_app/helpers/accesscode_painter.dart';
import 'package:chillhall_app/helpers/doldurmber_clipper.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:slide_countdown/slide_countdown.dart';

class AccessCodeItem extends StatelessWidget{
  final String? eventName;
  final String? eventDate;
  final String? accessCode;
  final TextStyle? packageNameStyle;

  AccessCodeItem({Key? key, this.packageNameStyle, this.eventName, this.eventDate, this.accessCode}) : super(key: key);

  final TextEditingController? _textEditingController = TextEditingController(text: "12w421");

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      width: 200,
      margin: EdgeInsets.symmetric(vertical: 8,horizontal: 16),
      child: CustomPaint(
        painter: AccessCodePainterStroke(),
        child: CustomPaint(
          //size: Size(200,200),
          painter: AccessCodePainterFill(),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SlideCountdownSeparated(
                duration: const Duration(days: 2),
              ),
              SizedBox(height: 8.h,),
              Text(eventName??"Event Name",style: packageNameStyle??TextDecorations.getBoldTextStyle(context,fontSize: 18.0),),
              Text(eventDate??"Sunday, 22 Feb, 2021, 10:00PM"),
              SizedBox(height: 8,),
              Container(margin: EdgeInsets.symmetric(horizontal: 40),width: MediaQuery.of(context).size.width,height: 1,color: AppColors.white10,),
              SizedBox(height: 16,),
              Text(eventDate??"Paste Your Code"),
              SizedBox(height: 8,),
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.white10),
                  color: Theme.of(context).primaryColorDark,
                ),
                  margin: EdgeInsets.symmetric(horizontal: 40),
                  child: Center(
                    child: Text("12w421",style: TextDecorations.getBoldTextStyle(context),),
                  )
              ),
              SizedBox(height: 16.h,),
              ButtonFilled(
                buttonText: "Submit",
                width: 200.w,
                function: (){

                },
              )
            ],
          ),
        ),
      ),
    );
  }
}