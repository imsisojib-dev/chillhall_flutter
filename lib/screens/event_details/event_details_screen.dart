import 'package:chillhall_app/components/appbar/basic_appbar.dart';
import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/components/buttons/button_stroke.dart';
import 'package:chillhall_app/components/imageview/circular_imageview.dart';
import 'package:chillhall_app/components/row_item.dart';
import 'package:chillhall_app/components/sliders/artist_profile_slider.dart';
import 'package:chillhall_app/router/routes.dart';
import 'package:chillhall_app/screens/home/consert_slider.dart';
import 'package:chillhall_app/enums/imagetype_enum.dart';
import 'package:chillhall_app/resources/app_strings.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:chillhall_app/screens/artist_profile/profile_info_section.dart';
import 'package:chillhall_app/screens/event_details/event_price_section.dart';
import 'package:chillhall_app/screens/home/hire_an_arttist_section.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../components/paragraph_section.dart';

class EventDetailsScreen extends StatelessWidget{
  EventDetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: BasicAppBar(),),
          SliverToBoxAdapter(child: Container(
            color: Theme.of(context).primaryColor,
            height: 350,
            child: Image.asset(AppImages.eventImage,fit: BoxFit.cover,),
          ),),
          SliverToBoxAdapter(child: ParagraphSection(tittleText: "Gane Gane Miluk Pran",descriptionText: "Artist: Ruponti Chakroboty, Sirum Monia, Akash Vogle and More",padding: EdgeInsets.all(16),tittleTextStyle: TextDecorations.getBoldTextStyle(context,fontSize: 18.0),),),
          SliverToBoxAdapter(child: ParagraphSection(tittleText: "Description",descriptionText: AppStrings.demoText,padding: EdgeInsets.all(16),tittleTextStyle: TextDecorations.getBoldTextStyle(context,fontSize: 18.0),),),
          SliverToBoxAdapter(child: Container(
            color: Theme.of(context).primaryColor,
            padding: EdgeInsets.all(16),
            child:  Row(
              children: [
                Expanded(
                  child: ButtonStroke(buttonText: "Donate",buttonColor: Theme.of(context).primaryColor,buttonTextStyle: TextStyle(color: AppColors.red400),),
                  flex: 1,
                ),
                SizedBox(width: 8,),
                Expanded(
                  child: ButtonFilled(buttonText: "Buy Ticket",withNavBar: false,),
                  //child: ButtonFilled(buttonText: "Buy Ticket",route: Routes.TICKET_BOOKING_TIMELINES,withNavBar: false,),
                  flex: 1,
                ),
              ],
            ),
          ),),
          SliverToBoxAdapter(child: EventPriceSection(widgetList: _eventPriceList,tittle: "Price of Event",),),
          SliverToBoxAdapter(child: EventPriceSection(widgetList: _dateOfEvent,tittle: "Date of Event",),),
          SliverToBoxAdapter(child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Trailer Video",style: TextDecorations.getBoldTextStyle(context,fontSize: 16.0),),
                SizedBox(height: 4,),
                Stack(
                  children: [
                    Image.asset(AppImages.videoPreview),
                    Positioned(child: Icon(Icons.play_arrow,size: 60,),left: 0,right: 0,bottom: 0,top: 0,),
                  ],
                ),
              ],
            )
          ),),
        ],
      ),
    );
  }

  List<Widget> _eventPriceList = [
    RowItem(firstCol: "Country",secondCol: "Price",textStyle: TextStyle(fontWeight: FontWeight.bold),),
    RowItem(firstCol: "BDT",secondCol: "250",),
    RowItem(firstCol: "INR",secondCol: "130",),
    RowItem(firstCol: "USD",secondCol: "7.0",),
    RowItem(firstCol: "AUS",secondCol: "9",),
    RowItem(firstCol: "EUR",secondCol: "5",),
  ];

  List<Widget> _dateOfEvent = [
    RowItem(firstCol: "City",secondCol: "Country",thirdCol:"Date",textStyle: TextStyle(fontWeight: FontWeight.bold),),
    RowItem(firstCol: "Dhaka",secondCol: "BAN",thirdCol: "7th May 2022",),
    RowItem(firstCol: "Dhaka",secondCol: "BAN",thirdCol: "7th May 2022",),
    RowItem(firstCol: "Dhaka",secondCol: "BAN",thirdCol: "7th May 2022",),
    RowItem(firstCol: "Dhaka",secondCol: "BAN",thirdCol: "7th May 2022",),
    RowItem(firstCol: "Dhaka",secondCol: "BAN",thirdCol: "7th May 2022",),
    RowItem(firstCol: "Dhaka",secondCol: "BAN",thirdCol: "7th May 2022",),
    RowItem(firstCol: "Dhaka",secondCol: "BAN",thirdCol: "7th May 2022",),

  ];

}