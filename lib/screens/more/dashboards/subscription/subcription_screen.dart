import 'package:chillhall_app/components/listitems/subscription_item.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SubscriptionScreen extends StatelessWidget{
  const SubscriptionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: 8,),),
          SliverList(delegate: SliverChildBuilderDelegate(
              (_,index)=> const SubscriptionItem(),
            childCount: 15,
          ))
        ],
      ),
    );
  }

}