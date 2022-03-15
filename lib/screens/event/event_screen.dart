import 'package:chillhall_app/components/appbar/chillhall_appbar.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/screens/event/offline_show_tab.dart';
import 'package:chillhall_app/screens/event/virtual_show_tab.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class EventScreen extends StatefulWidget{
  const EventScreen({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _EventScreen();
  }

}

class _EventScreen extends State<EventScreen> with SingleTickerProviderStateMixin{

  static const List<Tab> myTabs = <Tab>[
    Tab(text: 'LEFT'),
    Tab(text: 'RIGHT'),
  ];

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(vsync: this, length: myTabs.length);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        flexibleSpace: ChillHallAppBar(),
      ),
      body: Column(      // Column
        children: <Widget>[
          Container(
            color: Theme.of(context).primaryColor,        // Tab Bar color change
            child: TabBar(// TabBar
              controller: _tabController,
              unselectedLabelColor: AppColors.white25,
              indicatorWeight: 2,
              indicatorColor: AppColors.white50,
              tabs: <Widget>[
                Tab(
                  text: "VIRTUAL SHOW",
                ),
                Tab(
                  text: "OFFLINE SHOW",
                ),
              ],
            ),
          ),
          Expanded(
            flex: 3,
            child: TabBarView(         // Tab Bar View
              physics: BouncingScrollPhysics(),
              controller: _tabController,
              children: [
                VirtualShowTab(),
                OfflineShowTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

}