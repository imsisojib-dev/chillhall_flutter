import 'package:chillhall_app/components/listitems/transaction_list_item.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TransactionScreen extends StatelessWidget{
  const TransactionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: 8,),),
          SliverList(delegate: SliverChildBuilderDelegate(
                  (_,index)=> TransactionListItem(),
              childCount: 5
          ))

        ],
      ),
    );
  }

}