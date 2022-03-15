import 'package:chillhall_app/resources/color_resources.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomTab extends StatelessWidget{
  final String tabName;
  const CustomTab({Key? key, required this.tabName}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Tab(
        height: 35,
        //text: "Dashboard",
        child: ClipRRect(
          borderRadius: BorderRadius.circular(50),
          child: Container(
            color: AppColors.black800,
            padding: const EdgeInsets.symmetric(vertical: 4,horizontal: 16),
            child: Center(child: Text(tabName)),
          ),
        )
    );
  }
}