import 'package:chillhall_app/components/row_item.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class EventPriceSection extends StatelessWidget{
  final String? tittle;
  final List<Widget> widgetList;
  EventPriceSection({Key? key, this.tittle, required this.widgetList}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      margin: EdgeInsets.fromLTRB(0, 16, 0, 0),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.money),
              SizedBox(width: 4,),
              Text(tittle??"",style: TextDecorations.getBoldTextStyle(context,fontSize: 16.0),),
            ],
          ),
          SizedBox(height: 8,),
          Container(
            color: Theme.of(context).primaryColor,
            child: Column(
              children: widgetList,
            ),
          ),
        ],
      )
    );
  }

}