import 'package:cached_network_image/cached_network_image.dart';
import 'package:chillhall_app/components/buttons/button_stroke.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/router/routes.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class EventItem extends StatelessWidget{
  final String? eventCategory;
  final String? eventName;
  final String? artists;
  final String? eventImageLink;
  final Function? function;
  const EventItem({Key? key, this.eventCategory, this.eventName, this.artists, this.eventImageLink, this.function}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      margin: EdgeInsets.all(8),
      child: ClipRRect(
        borderRadius: BorderRadius.all(Radius.circular(10)),
        child: Container(
          width: 200,
          //padding: EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                children: [
                  Container(
                    width: 200,
                    height: 135,
                    child: CachedNetworkImage(
                      imageUrl: eventImageLink??"",
                      placeholder: (context, url) => Center(child: CircularProgressIndicator()),
                      errorWidget: (context, url, error) => Icon(Icons.error),
                      fit: BoxFit.fill,
                    ),
                  ),
                  Container(
                    width: 200,
                    padding: EdgeInsets.all(4),
                    color: AppColors.red400,
                    child: Center(child: Text(eventCategory??"",style: TextDecorations.getNormalTextStyle(context),),),
                  ),
                ],
              ),
              Column(
                children: [
                  SizedBox(
                    child: Padding(padding: EdgeInsets.only(left: 8,right: 8),child: Text(eventName??"",style: TextDecorations.getBoldTextStyle(context,fontSize: 18.0),maxLines: 1,overflow: TextOverflow.ellipsis,softWrap: true,)),

                  ),
                  Padding(padding: EdgeInsets.fromLTRB(8, 0,8, 8),
                      child: Text(artists??"",
                        style: TextDecorations.getNormalTextStyle(context,color: AppColors.white25,fontSize: 14.0),
                        textAlign: TextAlign.center,maxLines: 2,overflow: TextOverflow.ellipsis,softWrap: true,)),
                ],
              ),
              Column(
                children: [
                  ButtonStroke(
                    function: function,
                    buttonText: "Buy Ticket",
                    buttonColor: Theme.of(context).primaryColorDark,
                    width: 180,
                    buttonTextStyle: TextDecorations.getNormalTextStyle(context,color: AppColors.red400),
                  ),
                  SizedBox(height: 8,),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

}