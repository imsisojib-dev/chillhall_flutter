import 'package:chillhall_app/components/appbar/basic_appbar.dart';
import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/components/buttons/button_stroke.dart';
import 'package:chillhall_app/components/html_paragraph_text.dart';
import 'package:chillhall_app/components/imageview/circular_imageview.dart';
import 'package:chillhall_app/components/imageview/cover_photo.dart';
import 'package:chillhall_app/components/row_item.dart';
import 'package:chillhall_app/components/sliders/artist_profile_slider.dart';
import 'package:chillhall_app/components/video-player/chillhall_video_player.dart';
import 'package:chillhall_app/model/event_model.dart';
import 'package:chillhall_app/model/slider_model.dart';
import 'package:chillhall_app/repositories/api_repository.dart';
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
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:persistent_bottom_nav_bar/persistent-tab-view.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:video_player/video_player.dart';

import '../../providers/auth_provider.dart';
import '../../providers/booking_provider.dart';
import '../auth/login/login_screen.dart';
import '../ticket-booking/ticket_booking_info_screen.dart';


class EventDetailsScreen extends StatelessWidget{
  final EventModel? eventModel;
  const EventDetailsScreen({Key? key, this.eventModel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Container(
        color: Theme.of(context).primaryColor,
        padding: EdgeInsets.all(16),
        child:  Row(
          children: [
            Expanded(
              child: ButtonStroke(
                buttonText: "Donate",
                buttonColor: Theme.of(context).primaryColor,
                buttonTextStyle: TextStyle(color: AppColors.red400),
                function: (){
                  Fluttertoast.showToast(msg: "Not Available Now!");
                },
              ),
              flex: 1,
            ),
            SizedBox(width: 8,),
            Expanded(
              child: ButtonFilled(
                buttonText: "Buy Ticket",
                withNavBar: false,
                function: (){
                  //check user logged in or not
                  if(Provider.of<AuthProvider>(context,listen: false).userData?.userId ==null){
                    //user not logged in.
                    pushNewScreen(context, screen: LoginScreen(),withNavBar: false);
                    return;
                  }
                  //set details for booking
                  var data = Provider.of<BookingProvider>(context,listen: false).ticketBookingModel;
                  data.price = eventModel?.eventPrice;
                  data.eventId = eventModel?.eventId;
                  data.eventName = eventModel?.eventTitle;

                  data.emailAddress = Provider.of<AuthProvider>(context,listen: false).userData?.email;
                  data.fullName = Provider.of<AuthProvider>(context,listen: false).userData?.name;

                  Provider.of<BookingProvider>(context,listen: false).updateTicketBookingModel(data);
                  //push to event details screen
                  pushNewScreen(context, screen: TicketBookingInfoScreen(),withNavBar: false);
                },
              ),
                flex: 1,
            ),
          ],
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: BasicAppBar(
              suffix: Row(children: [
                IconButton(onPressed: (){
                  Share.share('Hey, checkout ${eventModel?.eventTitle} event on ChillHall. For more visit: ${ApiRepository.baseUrl}/event-details/${eventModel?.eventSlug}');
                }, icon: Icon(Icons.share),)
              ],),
            ),
          ),
          SliverToBoxAdapter(
            child: CoverPhoto(
              imageUrl: ApiRepository.imageBaseUrl+"${eventModel?.image}",
              height: 350.h,
            ),),
          SliverToBoxAdapter(
            child: HtmlParagraphText(
              tittleText: eventModel?.eventTitle,
              htmlText: eventModel?.artistName,
              padding: EdgeInsets.all(16),
              tittleTextStyle: TextDecorations.getBoldTextStyle(context,fontSize: 18.0),
            ),
          ),
          SliverToBoxAdapter(
            child: HtmlParagraphText(
              tittleText: "Description",
              htmlText: eventModel?.eventDescription,
              padding: EdgeInsets.all(16),
              tittleTextStyle: TextDecorations.getBoldTextStyle(context,fontSize: 18.0),
            ),
          ),
          SliverToBoxAdapter(
            child: EventPriceSection(
              htmlData: eventModel?.priceOfEvent,
              tittle: "Price of Event",
            ),
          ),
          SliverToBoxAdapter(
            child: EventPriceSection(
              htmlData: eventModel?.dateOfEvent,
              tittle: "Date of Event",
            ),
          ),
          SliverToBoxAdapter(child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Trailer Video",style: TextDecorations.getBoldTextStyle(context,fontSize: 16.0),),
                SizedBox(height: 8.h,),
                ChillHallVideoPlayer(videoId: eventModel?.trailerVideo,),
              ],
            )
          ),),
        ],
      ),
    );
  }

  /*List<Widget> _eventPriceList = [
    RowItem(firstCol: "Country",secondCol: "Price",textStyle: TextStyle(fontWeight: FontWeight.bold),),
    RowItem(firstCol: "BDT",secondCol: "250",),
    RowItem(firstCol: "INR",secondCol: "130",),
    RowItem(firstCol: "USD",secondCol: "7.0",),
    RowItem(firstCol: "AUS",secondCol: "9",),
    RowItem(firstCol: "EUR",secondCol: "5",),
  ];*/

  /*List<Widget> _dateOfEvent = [
    RowItem(firstCol: "City",secondCol: "Country",thirdCol:"Date",textStyle: TextStyle(fontWeight: FontWeight.bold),),
    RowItem(firstCol: "Dhaka",secondCol: "BAN",thirdCol: "7th May 2022",),
    RowItem(firstCol: "Dhaka",secondCol: "BAN",thirdCol: "7th May 2022",),
    RowItem(firstCol: "Dhaka",secondCol: "BAN",thirdCol: "7th May 2022",),
    RowItem(firstCol: "Dhaka",secondCol: "BAN",thirdCol: "7th May 2022",),
    RowItem(firstCol: "Dhaka",secondCol: "BAN",thirdCol: "7th May 2022",),
    RowItem(firstCol: "Dhaka",secondCol: "BAN",thirdCol: "7th May 2022",),
    RowItem(firstCol: "Dhaka",secondCol: "BAN",thirdCol: "7th May 2022",),

  ];*/

}