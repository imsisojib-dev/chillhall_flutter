import 'package:chillhall_app/components/listitems/ticker_item.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TicketScreen extends StatelessWidget{
  const TicketScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: 8,),),
          SliverList(delegate: SliverChildBuilderDelegate(
                (_,index)=> const TicketItem(),
            childCount: 15,
          ))
        ],
      ),
    );
  }

}