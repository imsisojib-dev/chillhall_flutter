import 'package:flutter/cupertino.dart';

import '../../components/basic_textfield.dart';
import '../../components/buttons/button_filled.dart';

class TicketBookingPricingSection extends StatelessWidget{
  const TicketBookingPricingSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Text("Pricing Section"),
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
    );
  }
}