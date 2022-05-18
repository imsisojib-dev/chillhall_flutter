import 'package:chillhall_app/components/textbox.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../components/basic_textfield.dart';
import '../../components/buttons/button_filled.dart';
import '../../providers/booking_provider.dart';
import '../../resources/color_resources.dart';

class TicketBookingPricingSection extends StatelessWidget{
  const TicketBookingPricingSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Consumer<BookingProvider>(
        builder: (_,bookingProvider,child){
          return Column(
            children: [
              TextBox(
                tittleText: "Event Name",
                text: bookingProvider.ticketBookingModel.eventName,
              ),
              SizedBox(height: 8,),
              TextBox(
                tittleText: "Price",
                text: "${bookingProvider.ticketBookingModel.price} * ${bookingProvider.ticketBookingModel.totalScreen}",
              ),
              SizedBox(height: 8,),
              TextBox(
                tittleText: "Total Price",
                text: "${bookingProvider.ticketBookingModel.totalAmount}",
              ),
              SizedBox(height: 24,),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.white10,),
                  borderRadius: BorderRadius.circular(4),
                ),
                padding: EdgeInsets.all(8.w),
                child: Row(
                  children: [
                    SizedBox(width: 8.w,),
                    Expanded(
                      child: TextField(
                        controller: TextEditingController(),
                        decoration: const InputDecoration(
                          hintText: "Apply Coupon",
                          border: InputBorder.none, ///for hiding underline
                        ),
                      ),),
                    ButtonFilled(
                      height: 40,
                      buttonText: "Apply",
                      buttonTextStyle: TextDecorations.geSemiBoldTextStyle(context),
                      buttonColor: AppColors.red400,
                    )

                  ],
                ),
              ),
              SizedBox(height: 40,),
            ],
          );
        },
      )
    );
  }
}