import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/components/buttons/button_stroke.dart';
import 'package:chillhall_app/components/imageview/circular_imageview.dart';
import 'package:chillhall_app/enums/imagetype_enum.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:chillhall_app/router/routes.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class EventItem extends StatelessWidget{
  const EventItem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(8),
      child: ClipRRect(
        borderRadius: BorderRadius.all(Radius.circular(10)),
        child: Container(
          width: 200,
          //padding: EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 200,
                height: 135,
                child: Image.asset(AppImages.demoEvent,fit: BoxFit.cover,),
              ),
              Container(
                width: 200,
                padding: EdgeInsets.all(4),
                color: AppColors.red400,
                child: Center(child: Text("Music Event",style: TextDecorations.getNormalTextStyle(context),),),
              ),
              Text("Surer Prova",style: TextDecorations.getBoldTextStyle(context,fontSize: 18.0)),
              Padding(padding: EdgeInsets.fromLTRB(8, 0,8, 8),
                  child: Text("Artist: Ruponti Chakroboty, Siraj m.",
                      style: TextDecorations.getNormalTextStyle(context,color: AppColors.white25,fontSize: 14.0),
                  textAlign: TextAlign.center,)),
              ButtonStroke(route: Routes.EVENT_DETAILS_SCREEN,buttonText: "Buy Ticket",buttonColor: Theme.of(context).primaryColorDark,width: 180,buttonTextStyle: TextDecorations.getNormalTextStyle(context,color: AppColors.red400),),
            ],
          ),
        ),
      ),
    );
  }

}