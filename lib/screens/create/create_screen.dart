import 'package:chillhall_app/components/appbar/chillhall_appbar.dart';
import 'package:chillhall_app/components/basic_dropdownmenubutton.dart';
import 'package:chillhall_app/components/basic_textfield.dart';
import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/components/buttons/button_with_tittle.dart';
import 'package:chillhall_app/components/headline/headline.dart';
import 'package:chillhall_app/components/listitems/benefits_item.dart';
import 'package:chillhall_app/components/multiline_textfield.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'benefit_section.dart';

class CreateScreen extends StatelessWidget{
  const CreateScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: ChillHallAppBar(),),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  HeadLine(tittleText: "Create an Artist Portfolio",suffix: Icon(Icons.info_outline),),
                  SizedBox(height: 16,),
                  BenefitSection(),
                  SizedBox(height: 16,),
                  BasicTextField(tittleText: "First Name",hintText: "First Name",isMandatoryField: true,),
                  SizedBox(height: 8,),
                  BasicTextField(tittleText: "Last Name",hintText: "Last Name",isMandatoryField: true,),
                  SizedBox(height: 8,),
                  BasicDropdownMenuButton(
                    tittleText: "Artist Category",
                    hintText: "select",
                    isMandatoryField: true, items: [],),
                  SizedBox(height: 8,),
                  BasicTextField(tittleText: "Interest",hintText: "Interest",isMandatoryField: true,),
                  SizedBox(height: 8,),
                  BasicDropdownMenuButton(
                    tittleText: "Country",
                    hintText: "select",
                    isMandatoryField: true, items: [],
                  ),
                  SizedBox(height: 8,),
                  MultilineTextField(
                    tittleText: "About",
                    hintText: "write here...",
                    isMandatoryField: true,
                  ),
                  SizedBox(height: 16,),

                  Row(
                    children: [
                      Text("Social Media (Optional)",style: TextDecorations.getNormalTextStyle(context,fontSize: 12.0),),
                      Expanded(child: Container(
                        color: AppColors.black800,
                        height: 1,
                      ),flex: 1,)
                    ],
                  ),
                  SizedBox(height: 16,),
                  BasicTextField(tittleText: "Facebook Profile",hintText: "Facebook Profile Link",),
                  SizedBox(height: 8,),
                  BasicTextField(tittleText: "Instagram Profile",hintText: "Instagram Profile Link",),
                  SizedBox(height: 8,),
                  BasicTextField(tittleText: "Youtube Profile",hintText: "Youtube Profile Link",),
                  SizedBox(height: 16,),

                  Row(
                    children: [
                      Text("Promo Video (Optional)",style: TextDecorations.getNormalTextStyle(context,fontSize: 12.0),),
                      Expanded(child: Container(
                        color: AppColors.black800,
                        height: 1,
                      ),flex: 1,)
                    ],
                  ),
                  SizedBox(height: 16,),
                  BasicTextField(tittleText: "Youtube Link",hintText: "Youtube Link of promo video",),

                  SizedBox(height: 16,),
                  ButtonWithTittle(
                    tittleText: "Profile Photo",
                    additionalTittleText: "(150*150)",
                    hintText: "upload file...",
                    isMandatoryField: true,
                    buttonText: "upload file...",
                    buttonColor: Theme.of(context).primaryColor,
                    width: MediaQuery.of(context).size.width,
                    height: 50,
                  ),
                  SizedBox(height: 16,),
                  ButtonWithTittle(
                    tittleText: "Cover Photo",
                    additionalTittleText: "(1252*320)",
                    hintText: "upload file...",
                    isMandatoryField: true,
                    buttonText: "upload file...",
                    buttonColor: Theme.of(context).primaryColor,
                    width: MediaQuery.of(context).size.width,
                    height: 50,
                  ),
                  SizedBox(height: 24,),
                  ButtonFilled(
                    buttonText: "I'm Interested",
                    height: 50,
                    width: MediaQuery.of(context).size.width,
                  ),
                  SizedBox(height: 40,),


                ],
              ),
            ),
          ),
        ],
      ),
    );
  }


}