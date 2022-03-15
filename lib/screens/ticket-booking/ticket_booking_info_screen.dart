import 'package:chillhall_app/components/basic_textfield.dart';
import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/screens/ticket-booking/ticket_booking_timelines_section.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TicketBookingInfoScreen extends StatelessWidget{
  const TicketBookingInfoScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: TicketBookingTimelineSection(),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text("At ChillHall we will be shortly introducing Live Streaming and Pre-recorded Programs of various reputed artists from Bangladesh and India. Our objective is to arrange the event & enable online ticketing for Bangladesh, India, and International Customers."),
                    SizedBox(height: 16,),
                    BasicTextField(tittleText: "Event Name",hintText: "Joy Bangla Concert",isMandatoryField: true,),
                    SizedBox(height: 8,),
                    BasicTextField(tittleText: "Artist Name",hintText: "Shae Gill",isMandatoryField: true,),
                    SizedBox(height: 8,),
                    BasicTextField(tittleText: "Artist Category",hintText: "select category",isMandatoryField: true,),
                    SizedBox(height: 8,),
                    BasicTextField(tittleText: "Event Time",hintText: "12:00 PM",additionalTittleText: "(Optional)",),
                    SizedBox(height: 8,),
                    BasicTextField(tittleText: "Platform",hintText: "select",additionalTittleText: "(Optional)",),
                    SizedBox(height: 8,),
                    BasicTextField(tittleText: "Start Date",hintText: "dd/mm/yyyy",additionalTittleText: "(Optional)",),
                    SizedBox(height: 8,),
                    BasicTextField(tittleText: "End Date",hintText: "dd/mm/yyyy",additionalTittleText: "(Optional)",),
                    SizedBox(height: 8,),
                    BasicTextField(tittleText: "Genres",hintText: "select",isMandatoryField: true,),
                    SizedBox(height: 8,),
                    BasicTextField(tittleText: "Email Address",hintText: "demo@gmail.com",isMandatoryField: true,),
                    SizedBox(height: 8,),
                    BasicTextField(tittleText: "Contact Number",hintText: "01XXXXXXXX",isMandatoryField: true,),
                    SizedBox(height: 8,),
                    BasicTextField(tittleText: "How did you hear about us?",hintText: "your answer",),
                    SizedBox(height: 8,),
                    BasicTextField(tittleText: "Requirement Details",hintText: "write here...",additionalTittleText: "(Optional)",),
                    SizedBox(height: 24,),
                    ButtonFilled(buttonText: "I'm Interested",width: MediaQuery.of(context).size.width,),
                    SizedBox(height: 40,),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

}