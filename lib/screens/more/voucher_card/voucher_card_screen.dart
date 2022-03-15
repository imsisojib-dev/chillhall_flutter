import 'package:chillhall_app/components/appbar/basic_sliver_appbar.dart';
import 'package:chillhall_app/screens/more/voucher_card/voucher_item.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class VoucherCardScreen extends StatelessWidget{
  const VoucherCardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          BasicSliverAppBar(tittle: "Vouchers",),
          SliverList(delegate: SliverChildBuilderDelegate(
              (_context, index){
                return VoucherItem();
              },
            childCount: 10,
          ))
          
        ],
      ),
    );
  }
}