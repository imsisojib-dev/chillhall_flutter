import 'package:chillhall_app/components/appbar/basic_sliver_appbar.dart';
import 'package:chillhall_app/components/basic_dropdownmenubutton.dart';
import 'package:chillhall_app/components/basic_textfield.dart';
import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/providers/appinfo_provider.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:provider/provider.dart';

class FindTicketScreen extends StatelessWidget{
  const FindTicketScreen({Key? key}) : super(key: key);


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
                  Consumer<AppInfoProvider>(
                    builder:(_,appInfoProvider, child) =>Container(
                      padding: EdgeInsets.all(16),
                      child: appInfoProvider.appInfos.length>0?Html(
                        data: appInfoProvider.appInfos[0].findMyTokenText,
                      ):Container(),),
                  ),
                  SizedBox(height: 24,),
                  BasicDropdownMenuButton(
                    tittleText: "Select Your Event",
                    hintText: "select", items: [],
                  ),
                  SizedBox(height: 16,),
                  BasicTextField(tittleText: "Email/Phone Number",hintText: "Your contact number",),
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