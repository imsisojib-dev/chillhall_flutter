import 'package:chillhall_app/components/appbar/basic_sliver_appbar.dart';
import 'package:chillhall_app/screens/more/packages/package_item.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PackageScreen extends StatelessWidget{
  const PackageScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          BasicSliverAppBar(tittle: "Packages",),
          SliverToBoxAdapter(child:
          SizedBox(height: 8,),),
          SliverList(delegate: SliverChildBuilderDelegate(
                (BuildContext context, int index) {
              return PackageItem();
            },
            childCount: 5,
          ),)
        ],
      ),
    );
  }
}