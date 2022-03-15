import 'package:chillhall_app/components/listitems/dashboard_item.dart';
import 'package:chillhall_app/components/models/dashboard_item_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'current_package_section.dart';

class DashboardScreen extends StatelessWidget{
   DashboardScreen({Key? key}) : super(key: key);

  final List<DashboardModel> items = [
    DashboardModel(color: Color(0xFF163350),packageName: "Running Package",packageType: "Monthly"),
    DashboardModel(color: Color(0xFF501632),packageName: "Wishlists",packageType: "8 Videos"),
    DashboardModel(color: Color(0xFF165042),packageName: "User Package",packageType: "25 Packages"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: CurrentPackageSection(),
          ),

          SliverList(delegate: SliverChildBuilderDelegate(
              (_,index){
                return DashboardItem(color: items[index].color,packageName: items[index].packageName,packageType: items[index].packageType,);
              },childCount: items.length
          ))

        ],
      ),
    );
  }

}