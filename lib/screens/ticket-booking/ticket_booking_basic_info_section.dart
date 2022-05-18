import 'package:chillhall_app/components/intl_phone_textfield.dart';
import 'package:chillhall_app/providers/booking_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

import '../../components/basic_textfield.dart';
import '../../components/buttons/button_filled.dart';

class TicketBookingBasicInfoSection extends StatelessWidget{
  const TicketBookingBasicInfoSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Consumer<BookingProvider>(
        builder: (_,bookingProvider,child){
          return Column(
            children: [
              BasicTextField(
                tittleText: "Quantity",
                hintText: "Quantity",
                initialValue: bookingProvider.ticketBookingModel.totalScreen,
                onChanged: (value){
                  if(value.isEmpty) return;
                  var data = bookingProvider.ticketBookingModel;
                  data.totalScreen = value;
                  //also set total amount
                  try{
                    int screen = int.parse(value);
                    int price = int.parse(data.price!);
                    data.totalAmount = screen*price;
                  }catch(e){
                    data.totalAmount = 0;
                  }
                  bookingProvider.updateTicketBookingModel(data);
                },
              ),
              SizedBox(height: 8,),
              BasicTextField(
                tittleText: "Full Name",
                hintText: "Full Name",
                initialValue: bookingProvider.ticketBookingModel.fullName,
                onChanged: (value){
                  var data = bookingProvider.ticketBookingModel;
                  data.fullName = value;
                  bookingProvider.updateTicketBookingModel(data);
                },
              ),
              SizedBox(height: 8,),
              BasicTextField(
                tittleText: "Email Address",
                hintText: "Email Address",
                initialValue: bookingProvider.ticketBookingModel.emailAddress,
                onChanged: (value){
                  var data = bookingProvider.ticketBookingModel;
                  data.emailAddress = value;
                  bookingProvider.updateTicketBookingModel(data);
                },
              ),
              SizedBox(height: 8,),
              BasicTextField(
                tittleText: "Age",
                hintText: "Age",
                initialValue: bookingProvider.ticketBookingModel.age,
                onChanged: (value){
                  var data = bookingProvider.ticketBookingModel;
                  data.age = value;
                  bookingProvider.updateTicketBookingModel(data);
                },
              ),
              SizedBox(height: 8,),
              IntlPhoneTextField(
                tittleText: "Phone Number",
                hintText: "Phone Number",
                initialPhoneNumber: bookingProvider.ticketBookingModel.phoneNumber,
                initialCountryCode: bookingProvider.ticketBookingModel.countryCode,
                onChanged: (code,phoneNumber){
                  var data = bookingProvider.ticketBookingModel;
                  data.phoneNumber = phoneNumber;
                  data.countryCode = code;
                  bookingProvider.updateTicketBookingModel(data);
                },
              ),
              SizedBox(height: 40,),
            ],
          );
        },
      )
    );
  }
}