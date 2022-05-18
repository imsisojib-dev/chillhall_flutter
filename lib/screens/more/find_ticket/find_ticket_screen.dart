import 'package:chillhall_app/components/appbar/basic_sliver_appbar.dart';
import 'package:chillhall_app/components/basic_dropdownmenubutton.dart';
import 'package:chillhall_app/components/basic_textfield.dart';
import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/di_container.dart';
import 'package:chillhall_app/enums/dialog_type_enum.dart';
import 'package:chillhall_app/helpers/widget_helper.dart';
import 'package:chillhall_app/providers/appinfo_provider.dart';
import 'package:chillhall_app/providers/auth_provider.dart';
import 'package:chillhall_app/repositories/event_repository.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';

class FindTicketScreen extends StatefulWidget{
   FindTicketScreen({Key? key}) : super(key: key);

  @override
  State<FindTicketScreen> createState() => _FindTicketScreenState();
}

class _FindTicketScreenState extends State<FindTicketScreen> {
  String? emailAddress;
  bool loadingFindTicket = false;
  final EventRepository eventRepository = sl();

  @override
  void initState() {
    super.initState();
    emailAddress = Provider.of<AuthProvider>(context,listen: false).userData?.email;
  }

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
                  /*SizedBox(height: 24,),
                  BasicDropdownMenuButton(
                    tittleText: "Select Your Event",
                    hintText: "select", items: [],
                  ),*/
                  SizedBox(height: 16,),
                  BasicTextField(
                    tittleText: "Email/Phone Number",
                    hintText: "Your contact number",
                    initialValue: emailAddress,
                    onChanged: (value){
                      emailAddress = value;
                    },
                  ),
                  SizedBox(height: 16,),
                  loadingFindTicket?Center(child: CircularProgressIndicator(),):ButtonFilled(
                    buttonText: "Find Your Ticket",
                    width: MediaQuery.of(context).size.width,
                    function: () async {
                      if(emailAddress==null || emailAddress!.isEmpty){
                        Fluttertoast.showToast(msg: "Email address can't be empty.");
                        return;
                      }
                      setState(() {
                        loadingFindTicket = true;
                      });
                      String? token = await eventRepository.findTicket(context, emailAddress!);
                      setState(() {
                        loadingFindTicket = false;
                      });
                      if(token!=null && token.isNotEmpty){
                        //successful token found.
                        WidgetHelper.showAlertDialog(context, "Token Found!", token, DialogTypeEnum.success);
                      }else{
                        //token not found
                        WidgetHelper.showAlertDialog(context, "Not Found!", "No Token Found!", DialogTypeEnum.failed);
                      }
                    },
                  ),
                ],
              ),
            ),
          )

        ],
      ),
    );
  }
}