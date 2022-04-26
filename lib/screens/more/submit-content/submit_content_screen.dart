import 'package:chillhall_app/components/appbar/basic_sliver_appbar.dart';
import 'package:chillhall_app/components/basic_dropdownmenubutton.dart';
import 'package:chillhall_app/components/basic_textfield.dart';
import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SubmitContentScreen extends StatelessWidget{
  const SubmitContentScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          BasicSliverAppBar(tittle: "Submit Your Content",),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Text("At ChillHall we will be shortly introducing Live Streaming and Pre-recorded Programs of various reputed artists from Bangladesh and India. Our objective is to arrange the event & enable online ticketing for Bangladesh, India, and International Customers."),
                  SizedBox(height: 16,),
                  BasicTextField(
                    tittleText: "Content Tittle",
                    hintText: "Content Tittle",
                    ),
                  SizedBox(height: 8,),
                  BasicTextField(
                    tittleText: "Content Format",
                    hintText: "Content Format",
                    ),
                  SizedBox(height: 8,),
                  BasicTextField(
                    tittleText: "Content Genre",
                    hintText: "Content Genre",
                    ),
                  SizedBox(height: 8,),
                  BasicTextField(
                    tittleText: "Trailer Link",
                    hintText: "eg. google drive, we tranfer etc.",
                  ),
                  SizedBox(height: 8,),
                  BasicTextField(
                    tittleText: "Director Name",
                    hintText: "Director Name",
                  ),
                  SizedBox(height: 8,),
                  BasicDropdownMenuButton(
                    tittleText: "Country",
                    hintText: "select", items: [],
                  ),
                  SizedBox(height: 8,),
                  BasicTextField(
                    tittleText: "Lead Actors",
                    hintText: "Lead Actors",
                  ),
                  SizedBox(height: 8,),
                  BasicTextField(
                    tittleText: "Production House",
                    hintText: "Production House",
                  ),
                  SizedBox(height: 8,),
                  BasicTextField(
                    tittleText: "Email",
                    hintText: "demo@gmail.com",
                  ),
                  SizedBox(height: 8,),
                  BasicTextField(
                    tittleText: "Contact Number",
                    hintText: "01XXXXXXXX",
                  ),
                  SizedBox(height: 24,),
                  ButtonFilled(buttonText: "Submit Your Content",width: MediaQuery.of(context).size.width,),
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