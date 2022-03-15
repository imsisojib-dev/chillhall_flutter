import 'package:chillhall_app/resources/images.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BasicAppBar extends StatelessWidget{
  final String tittle;
  const BasicAppBar({Key? key, this.tittle="Back",}) : super(key: key);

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
            Row(children: [
              InkWell(onTap: (){
                Navigator.pop(context);
              },child: Icon(CupertinoIcons.back)),
              SizedBox(width: 16,),
              Text(tittle,style: Theme.of(context).textTheme.bodyText1,),
            ],),
            Row(children: [
              Icon(Icons.share),
              SizedBox(width: 16,),

            ],),
          ],
        ),
      ),
    );
  }

}