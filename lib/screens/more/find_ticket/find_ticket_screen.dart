import 'package:chillhall_app/components/appbar/basic_sliver_appbar.dart';
import 'package:chillhall_app/components/basic_textfield.dart';
import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class FindTicketScreen extends StatelessWidget{
  const FindTicketScreen({Key? key}) : super(key: key);

  final String demoText = """Don't Worry! We are here for you. Just select the show for which you bought tickets and enter the EMail Address or Phone number you used while buying your tickets and hit the submit button. All the tokens will be sent to the provided mail address & whatsapp once again.""";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          BasicSliverAppBar(tittle: "Find Your Ticket",),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Text(demoText),
                  SizedBox(height: 24,),
                  BasicTextField(tittleText: "Select Your Event",hintText: "select..",),
                  SizedBox(height: 16,),
                  BasicTextField(tittleText: "Email/Phone Number",hintText: "your contact number",),
                  SizedBox(height: 16,),
                  ButtonFilled(buttonText: "Find Your Ticket",width: MediaQuery.of(context).size.width,),
                ],
              ),
            ),
          )

        ],
      ),
    );
  }

}