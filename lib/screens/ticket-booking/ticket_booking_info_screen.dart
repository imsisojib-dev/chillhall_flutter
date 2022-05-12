import 'package:chillhall_app/components/basic_textfield.dart';
import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/providers/booking_provider.dart';
import 'package:chillhall_app/screens/ticket-booking/ticket_booking_basic_info_section.dart';
import 'package:chillhall_app/screens/ticket-booking/ticket_booking_payment_section.dart';
import 'package:chillhall_app/screens/ticket-booking/ticket_booking_pricing_section.dart';
import 'package:chillhall_app/screens/ticket-booking/ticket_booking_timelines_section.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class TicketBookingInfoScreen extends StatefulWidget {
  final int? timelineIndex;
  const TicketBookingInfoScreen({Key? key, this.timelineIndex=0}) : super(key: key);

  @override
  State<TicketBookingInfoScreen> createState() => _TicketBookingInfoScreenState();
}

class _TicketBookingInfoScreenState extends State<TicketBookingInfoScreen> {

  @override
  void initState() {
    super.initState();

    //updating timeline index
    //by default value is 0.
    Provider.of<BookingProvider>(context,listen: false).timelineIndex = widget.timelineIndex!;

  }

  @override
  Widget build(BuildContext context) {
    return Consumer < BookingProvider > (
        builder: (_, bookingProvider, Widget? child) {
          return Scaffold(
            bottomNavigationBar: bookingProvider.timelineIndex==1? Container(
              padding: EdgeInsets.symmetric(vertical: 24.h,horizontal: 24.h),
              child: Row(
                children: [
                  Expanded(child: ButtonFilled(
                    buttonText: "Previous",
                    function: (){
                      bookingProvider.timelineIndex =0;
                    },
                  )),
                  SizedBox(width: 8.w,),
                  Expanded(child: ButtonFilled(
                    buttonText: "Next",
                    function: (){
                      bookingProvider.timelineIndex =2;
                    },
                  )),
                ],
              ),
            ): bookingProvider.timelineIndex==2? Container(
                padding: EdgeInsets.symmetric(vertical: 24.h,horizontal: 24.h),
                child: ButtonFilled(
                  buttonText: "Pay Now",
                  function: (){

                  },
                )
            ):Container(
                padding: EdgeInsets.symmetric(vertical: 24.h,horizontal: 24.h),
                child: ButtonFilled(
                  buttonText: "Continue",
                  function: (){
                    bookingProvider.timelineIndex =1;
                  },
                )
            ),
              body: SafeArea(
                child: Column(
                  children: [
                    TicketBookingTimelineSection(
                    timelineIndex: bookingProvider.timelineIndex,),
                    Expanded(
                      child: CustomScrollView(
                        physics: BouncingScrollPhysics(),
                        slivers: [
                          if(bookingProvider.timelineIndex==1) SliverToBoxAdapter(child: TicketBookingPricingSection(),)
                          else if(bookingProvider.timelineIndex==2) SliverToBoxAdapter(child: TicketBookingPaymentSection(),)
                          else SliverToBoxAdapter(child: TicketBookingBasicInfoSection(),)
                        ],
                      ),
                    )

                  ],


                ),
              )
          );
        });
  }
}