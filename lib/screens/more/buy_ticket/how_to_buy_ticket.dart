import 'package:chillhall_app/components/appbar/basic_sliver_appbar.dart';
import 'package:chillhall_app/providers/appinfo_provider.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:provider/provider.dart';

class BuyTicketScreen extends StatelessWidget{
  const BuyTicketScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          BasicSliverAppBar(tittle: "How To Buy Ticket",),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  /*Stack(
                    children: [
                      Image.asset(AppImages.videoPreview),
                      Positioned(child: Icon(Icons.play_arrow,size: 60,),left: 0,right: 0,bottom: 0,top: 0,),
                    ],
                  ),
                  SizedBox(height: 16,),*/
                  Consumer<AppInfoProvider>(
                    builder:(_,appInfoProvider, child) =>Container(
                      padding: EdgeInsets.all(16),
                      child: appInfoProvider.appInfos.length>0?HtmlWidget(
                        appInfoProvider.appInfos[0].howToBuyTickets??"",
                      ):Container(),
                    ),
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