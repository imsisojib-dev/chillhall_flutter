import 'package:chillhall_app/components/basic_dropdownmenubutton.dart';
import 'package:chillhall_app/components/basic_textfield.dart';
import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/components/multiline_textfield.dart';
import 'package:chillhall_app/providers/appinfo_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:provider/provider.dart';

class VirtualShowTab extends StatelessWidget{
  const VirtualShowTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Consumer<AppInfoProvider>(
                    builder:(_,appInfoProvider, child) {
                      return appInfoProvider.appInfos.length>0? Html(
                        data: appInfoProvider.appInfos[0].createEventText,
                      ):Container();
                    }
                ),
                SizedBox(height: 16,),
                BasicTextField(tittleText: "Event Name",hintText: "Joy Bangla Concert",isMandatoryField: true,),
                SizedBox(height: 8,),
                BasicDropdownMenuButton(
                  tittleText: "Artist Name",
                  hintText: "Select Artist",
                  isMandatoryField: true,
                ),
                SizedBox(height: 8,),
                BasicDropdownMenuButton(
                  tittleText: "Artist Category",
                  hintText: "Select Category",
                  isMandatoryField: true,
                ),
                SizedBox(height: 8,),
                BasicDropdownMenuButton(
                  tittleText: "Event Time",
                  hintText: "12:00 PM",
                  additionalTittleText: "(Optional)",
                ),
                SizedBox(height: 8,),
                BasicDropdownMenuButton(
                  tittleText: "Platform",
                  hintText: "select",
                  additionalTittleText: "(Optional)",
                ),
                SizedBox(height: 8,),
                BasicTextField(tittleText: "Start Date",hintText: "dd/mm/yyyy",additionalTittleText: "(Optional)",),
                SizedBox(height: 8,),
                BasicTextField(tittleText: "End Date",hintText: "dd/mm/yyyy",additionalTittleText: "(Optional)",),
                SizedBox(height: 8,),
                BasicDropdownMenuButton(
                  tittleText: "Genres",
                  hintText: "select",
                  isMandatoryField: true,
                ),
                SizedBox(height: 8,),
                BasicTextField(tittleText: "Email Address",hintText: "demo@gmail.com",isMandatoryField: true,),
                SizedBox(height: 8,),
                BasicTextField(tittleText: "Contact Number",hintText: "01XXXXXXXX",isMandatoryField: true,),
                SizedBox(height: 8,),
                BasicDropdownMenuButton(
                  tittleText: "How did you hear about us?",
                  hintText: "select",
                ),
                SizedBox(height: 8,),
                MultilineTextField(
                  tittleText: "Requirement Details",
                  hintText: "write here...",
                  additionalTittleText: "(Optional)",
                ),
                SizedBox(height: 24,),
                ButtonFilled(buttonText: "Submit",width: MediaQuery.of(context).size.width,),
                SizedBox(height: 40,),
              ],
            ),
          ),
        )
      ],
    );
  }

}