import 'package:chillhall_app/resources/app_strings.dart';
import 'package:chillhall_app/router/router_helper.dart';
import 'package:chillhall_app/router/routes.dart';
import 'package:chillhall_app/theme/dark_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ChillHall extends StatefulWidget{
  const ChillHall({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _ChillHallState();
  }

}

class _ChillHallState extends State<ChillHall>{

  @override
  void initState() {
    super.initState();

    //setting up routing
    RouterHelper.setupRouter();

  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppStrings.APP_NAME,
      initialRoute: Routes.getMainRoute(),
      onGenerateRoute: RouterHelper.router.generator,
      theme: DarkTheme.buildAppDarkTheme(),
    );
  }

}