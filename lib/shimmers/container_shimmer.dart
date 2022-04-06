import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ShimmerContainer extends StatelessWidget{
  final double height;
  final double width;
  final double radius;
  final Color? color;
  const ShimmerContainer({Key? key, this.height=16, this.width=100, this.color, this.radius=0}):super(key: key);
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.all(Radius.circular(radius)),
      child: Container(
        color: Colors.grey,
        width: width,
        height: height,
      ),
    );
  }
}