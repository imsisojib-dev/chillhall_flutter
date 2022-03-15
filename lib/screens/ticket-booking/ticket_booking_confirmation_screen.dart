import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TicketBookingConfirmationSection extends StatelessWidget{
  const TicketBookingConfirmationSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).primaryColor,
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Ticket Booking Procedure", style: TextDecorations.geSemiBoldTextStyle(context,fontSize: 16.0),),
              Icon(Icons.cancel_outlined),
            ],
          )
        ],
      ),
    );
  }

}