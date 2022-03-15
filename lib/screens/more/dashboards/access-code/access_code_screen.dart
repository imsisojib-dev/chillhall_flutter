import 'package:chillhall_app/components/listitems/access_code_item.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AccessCodeScreen extends StatelessWidget{
  const AccessCodeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: 8,),),
          SliverList(delegate: SliverChildBuilderDelegate(
                  (_,index)=> AccessCodeItem(),
              childCount: 5
          ))

        ],
      ),
    );
  }

}