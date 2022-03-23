import 'package:cached_network_image/cached_network_image.dart';
import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:chillhall_app/router/routes.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ConcertItem extends StatelessWidget{

  final String? concertTittle;
  final String? concertDate;
  final String? concertTime;
  final String? concertFee;
  final String? imageLink;

  const ConcertItem({Key? key,this.concertTittle,this.concertDate,this.concertFee,this.concertTime, this.imageLink}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 330,
      decoration: BoxDecoration(
          image: DecorationImage(
              image: CachedNetworkImageProvider(
                imageLink??"",
              ),
              fit: BoxFit.contain,
          )
      ),
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(concertTittle??"",style: Theme.of(context).textTheme.headline5,),
                Row(
                  children: [
                    Row(
                      children: [
                        Icon(Icons.access_time_rounded,color: AppColors.white25),
                        Text(concertTime??"",style: TextDecorations.getNormalTextStyle(context,color: AppColors.white25),),
                      ],
                    ),
                    SizedBox(width: 4,),
                    Row(
                      children: [
                        Icon(Icons.calendar_today,color: AppColors.white25),
                        Text(concertDate??"",style: TextDecorations.getNormalTextStyle(context,color: AppColors.white25),),
                      ],
                    ),
                    SizedBox(width: 4,),
                    Row(
                      children: [
                        Icon(Icons.attach_money_outlined,color: AppColors.white25,),
                        Text(concertFee??"",style: TextDecorations.getNormalTextStyle(context,color: AppColors.white25),),
                      ],
                    )
                  ],
                ),
                SizedBox(height: 8,),
                ButtonFilled(
                  checkAuthentication: true,
                  buttonText: "Buy Ticket",
                  width: 120,
                  route: Routes.EVENT_DETAILS_SCREEN,
                ),
              ],
            ),
          ),
/*
          Container(decoration: const BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Color(0x66000000),
                  Color(0xD2A97FC),
                ]),
          ),height: 330,width: MediaQuery.of(context).size.width,),
*/

        ],
      ),
    );
  }
}