import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/enums/dialog_type_enum.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WidgetHelper{
  static Future<String?> showDate(BuildContext context) async {

    DateTime? selectedDate = DateTime.now();
    DateTime firstDate = DateTime(1950);
    DateTime lastDate = DateTime(2050);

    DateTime? picked = await showDatePicker(
      context: context,
      initialEntryMode: DatePickerEntryMode.calendarOnly,
      initialDate: selectedDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );

    selectedDate = picked;
    if(selectedDate==null) return null;

    var date = DateTime.parse('$selectedDate');
    return "${date.day}/${date.month}/${date.year}";  //format: dd/mm/yyyy

  }

  static Future<String?> showTime(BuildContext context) async {

    TimeOfDay initialTime = TimeOfDay.now();
    TimeOfDay? pickedTime =  await showTimePicker(context: context, initialTime: initialTime);

    if(pickedTime==null) return null;
    return "${pickedTime.hour}:${pickedTime.minute} ${pickedTime.period.name}";  //format: dd/mm/yyyy

  }
  
  static void showFullScreenDialogBox(BuildContext context,String tittle, String message, DialogTypeEnum type){
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: "Level Text",
      barrierColor: Colors.black.withOpacity(0.5),
      transitionDuration: Duration(milliseconds: 700),
      pageBuilder: (_, __, ___) {
        return Card(
          child: Container(
            child: Column(
              children: [
                Icon(
                    (type == DialogTypeEnum.success ? Icons.check_circle : Icons.warning),
                    color: (type == DialogTypeEnum.success ? Colors.green : Colors.red),
                    size: 72.h,
                ),
                SizedBox(height: 16.h,),
                Text(tittle,style: TextDecorations.getBoldTextStyle(context,fontSize: 16,),),
                SizedBox(height: 8.h,),
                Text(message,style: TextDecorations.getNormalTextStyle(context,fontSize: 14,),),
                SizedBox(height: 24.h,),
                ButtonFilled(
                  buttonText: "Ok",
                  function: (){
                    Navigator.pop(context);
                  },
                )
              ],
            ),
          ),
        );
      },
      transitionBuilder: (_, anim, __, child) {
        Tween<Offset> tween;
        if (anim.status == AnimationStatus.reverse) {
          tween = Tween(begin: Offset(-1, 0), end: Offset.zero);
        } else {
          tween = Tween(begin: Offset(1, 0), end: Offset.zero);
        }

        return SlideTransition(
          position: tween.animate(anim),
          child: FadeTransition(
            opacity: anim,
            child: child,
          ),
        );
      },
    );
  }

  static Future<void> showAlertDialog(
      BuildContext context,
      String title,
      String body,
      DialogTypeEnum type
      ) async {
     await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.h),
          ),
          title: Column(
              children:[
                Icon(
                    (type == DialogTypeEnum.success ? Icons.check_circle : Icons.warning),
                    color: (type == DialogTypeEnum.success ? Colors.green : Colors.red),
                    size: 72.h
                ),
                Text(title,softWrap: true,textAlign: TextAlign.center,),
              ]
          ),
          content: Text(body, textAlign: TextAlign.center,style: TextDecorations.getNormalTextStyle(context),),
          actions: <Widget>[
            Center(
              child: Column(
                children: [
                  ButtonFilled(
                    buttonText: "Ok",
                    function: () => Navigator.of(context).pop(),
                  ),
                  SizedBox(height: 4.h,),
                ],
              ),
            )
          ],
        );
      },
    );
  }


}