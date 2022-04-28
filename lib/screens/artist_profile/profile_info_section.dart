import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/components/buttons/button_stroke.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/router/routes.dart';
import 'package:chillhall_app/screens/main/main_screen.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar/persistent-tab-view.dart';
import 'package:provider/provider.dart';

import '../../providers/create_event_provider.dart';

class ArtistProfileInfoSection extends StatelessWidget{
  final String? artistName;
  final String? heartNo;
  final String? artistType;
  const ArtistProfileInfoSection({Key? key, this.artistName, this.heartNo, this.artistType}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).primaryColor,
      padding: EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(artistName??"",style: TextDecorations.getBoldTextStyle(context,fontSize: 18.0),textAlign: TextAlign.center,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(CupertinoIcons.heart_solid,color: AppColors.red400,),
                  SizedBox(width: 4,),
                  Text(heartNo??"0",style: Theme.of(context).textTheme.bodyText2),
                ],
              ),
            ],
          ),

          Text(artistType??"",style: TextDecorations.getNormalTextStyle(context,color: AppColors.white25,fontSize: 14.0)),
          SizedBox(height: 8,),
          Row(
            children: [
              Expanded(
                child: ButtonStroke(buttonText: "Follow",buttonColor: Theme.of(context).primaryColor,buttonTextStyle: TextStyle(color: AppColors.red400),),
                flex: 1,
              ),
              SizedBox(width: 8,),
              Expanded(
                child: ButtonFilled(
                  buttonText: "Hire Me",
                  function: (){
                    var data = Provider.of<CreateEventProvider>(context,listen: false).createEventRequest;
                    data.artistName = "$artistName " ;
                    data.artistCategory = "Singer";
                    Provider.of<CreateEventProvider>(context,listen: false).updateCreateEventRequest(data);
                    //Navigator.pushNamedAndRemoveUntil(context, Routes.MAIN_SCREEN_EVENT, (route) => false);
                    pushNewScreen(context, screen: MainScreen(initialIndex: 1,),withNavBar: false);
                  },
                ),
                flex: 1,
              ),
            ],
          )
        ],
      ),
    );
  }

}