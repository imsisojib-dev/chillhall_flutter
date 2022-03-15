import 'package:chillhall_app/resources/images.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ChillHallAppBar extends StatelessWidget{
  const ChillHallAppBar({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        height: 60,
        padding: EdgeInsets.all(8),
        color: Theme.of(context).primaryColor,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(padding: EdgeInsets.fromLTRB(8, 0, 0, 0),child: Image.asset(AppIcons.appIcon,width: 140,fit: BoxFit.fill,)),
            Row(children: [
              Icon(CupertinoIcons.bell),
              SizedBox(width: 16,),
              Icon(Icons.search),
              SizedBox(width: 8,),
            ],)
          ],
        ),
      ),
    );
  }

}