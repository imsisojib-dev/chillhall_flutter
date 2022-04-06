import 'package:chillhall_app/components/appbar/basic_appbar.dart';
import 'package:chillhall_app/components/appbar/chillhall_appbar.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/screens/event/virtual_show_tab.dart';
import 'package:chillhall_app/screens/more/dashboards/access-code/access_code_screen.dart';
import 'package:chillhall_app/screens/more/dashboards/customized_tab.dart';
import 'package:chillhall_app/screens/more/dashboards/dashboard/dashboard_screen.dart';
import 'package:chillhall_app/screens/more/dashboards/portfolio/artist_portfolio_screen.dart';
import 'package:chillhall_app/screens/more/dashboards/subscription/subcription_screen.dart';
import 'package:chillhall_app/screens/more/dashboards/ticket/ticket_screen.dart';
import 'package:chillhall_app/screens/more/dashboards/transaction/transaction_screen.dart';
import 'package:chillhall_app/screens/more/dashboards/user-profile/user_profile_screen.dart';
import 'package:chillhall_app/screens/more/dashboards/wallet/wallet_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';

class DashboardHomeScreen extends StatefulWidget{
  const DashboardHomeScreen({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _DashboardHomeScreen();
  }

}

class _DashboardHomeScreen extends State<DashboardHomeScreen> with SingleTickerProviderStateMixin{


  late TabController _tabController;
  int index = 0;
  var tittleList = [
    "Dashboard",
    //"Subscription",
    "Ticket",
    //"Wallet",
    "Access Code",
    "Transaction",
    //"Artist Portfolio",
    "User Profile"];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(vsync: this, length: tittleList.length);
    _tabController.addListener(() => tabPositionUpdateListener());
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void tabPositionUpdateListener(){
    setState(() {
      index = _tabController.index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        flexibleSpace: BasicAppBar(tittle: tittleList[index],),
      ),
      body: Column(      // Column
        children: <Widget>[
          Container(
            color: Theme.of(context).primaryColor,        // Tab Bar color change
            child: TabBar(// TabBar
              padding: EdgeInsets.symmetric(vertical: 8),
              controller: _tabController,
              isScrollable: true,
              unselectedLabelColor: AppColors.white25,
              indicatorWeight: 2,
              physics: const BouncingScrollPhysics(),
              indicatorColor: AppColors.white50,
              tabs: <Widget>[
                CustomTab(tabName: "DashBoard"),
                //CustomTab(tabName: "Subscription"),
                CustomTab(tabName: "Ticket"),
                //CustomTab(tabName: "Wallet",),
                CustomTab(tabName: "Access Code"),
                CustomTab(tabName: "Transaction"),
                //CustomTab(tabName: "Artist Portfolio"),
                CustomTab(tabName: "User Profile"),
              ],
            ),
          ),
          Expanded(
            flex: 3,
            child: TabBarView(         // Tab Bar View
              physics: BouncingScrollPhysics(),
              controller: _tabController,
              children: [
                DashboardScreen(),
                //SubscriptionScreen(),
                TicketScreen(),
                //WalletScreen(),
                AccessCodeScreen(),
                TransactionScreen(),
                //ArtistPortfolioScreen(),
                UserProfileScreen(),
              ],
            ),
          ),
        ],
      ),
    );
  }

}