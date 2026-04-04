import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/screens/artists/artists_screen.dart';
import 'package:chillhall_app/screens/create/create_screen.dart';
import 'package:chillhall_app/screens/event/event_screen.dart';
import 'package:chillhall_app/screens/home/home_screen.dart';
import 'package:chillhall_app/screens/more/more_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';

class MainScreen extends StatelessWidget{
  int? initialIndex;
  MainScreen({Key? key,this.initialIndex}) : super(key: key);

  final PersistentTabController _controller = PersistentTabController();

  @override
  Widget build(BuildContext context) {
    _controller.index = initialIndex??0;

    return PersistentTabView(
      context,
      controller: _controller,
      screens: _buildScreens(),
      items: _navBarsItems(),
      confineToSafeArea: true,
      backgroundColor: Theme.of(context).colorScheme.surface, // Default is Colors.white.
      handleAndroidBackButtonPress: true, // Default is true.
      resizeToAvoidBottomInset: true, // This needs to be true if you want to move up the screen when keyboard appears. Default is true.
      stateManagement: true, // Default is true.
      //hideNavigationBarWhenKeyboardShows: true, // Recommended to set 'resizeToAvoidBottomInset' as true while using this argument. Default is true.
      /*decoration: NavBarDecoration(
        borderRadius: BorderRadius.circular(10.0),
        //colorBehindNavBar: Colors.white,
      ),*/
      //popAllScreensOnTapOfSelectedTab: true,
      //popActionScreens: PopActionScreensType.all,
      animationSettings: const NavBarAnimationSettings( // Navigation Bar's items animation properties.
        //duration: Duration(milliseconds: 200),
        //curve: Curves.ease,
      ),
      // screenTransitionAnimation: const ScreenTransitionAnimation( // Screen transition animation on change of selected tab.
      //   animateTabTransition: true,
      //   curve: Curves.ease,
      //   duration: Duration(milliseconds: 200),
      // ),
      navBarStyle: NavBarStyle.style3,
    );
  }

  List<Widget> _buildScreens() {
    return [
      const HomeScreen(),
      const EventScreen(),
      const CreateScreen(),
      const ArtistsScreen(),
      const MoreScreen(),
    ];
  }

  List<PersistentBottomNavBarItem> _navBarsItems() {
    return [
      PersistentBottomNavBarItem(
        icon: Icon(CupertinoIcons.home),
        title: ("Home"),
        activeColorPrimary: AppColors.red400,
        inactiveColorPrimary: CupertinoColors.systemGrey,
      ),
      PersistentBottomNavBarItem(
        icon: Icon(CupertinoIcons.tv_music_note),
        title: ("Event"),
        activeColorPrimary: AppColors.red400,
        inactiveColorPrimary: CupertinoColors.systemGrey,
      ),
      PersistentBottomNavBarItem(
        icon: Icon(CupertinoIcons.music_note_list),
        title: ("Create"),
        activeColorPrimary: AppColors.red400,
        inactiveColorPrimary: CupertinoColors.systemGrey,
      ),
      PersistentBottomNavBarItem(
        icon: Icon(CupertinoIcons.person),
        title: ("Artists"),
        activeColorPrimary: AppColors.red400,
        inactiveColorPrimary: CupertinoColors.systemGrey,
      ),
      PersistentBottomNavBarItem(
        icon: Icon(CupertinoIcons.line_horizontal_3),
        title: ("More"),
        activeColorPrimary: AppColors.red400,
        inactiveColorPrimary: CupertinoColors.systemGrey,
      ),
    ];
  }

}