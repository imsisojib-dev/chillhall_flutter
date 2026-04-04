import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BasicSliverAppBar extends StatelessWidget{
  final String? tittle;
  const BasicSliverAppBar({Key? key, this.tittle}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      title: Text(tittle??"",style: Theme.of(context).textTheme.bodyMedium,),
      backgroundColor: Theme.of(context).primaryColor,
    );
  }
}