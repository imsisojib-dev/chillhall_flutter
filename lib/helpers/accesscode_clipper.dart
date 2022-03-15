import 'package:flutter/cupertino.dart';

class AccessCodeClipper extends CustomClipper<Path> {
  AccessCodeClipper();

  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(size.width*0.9985500,size.height*0.0995500);
    path.cubicTo(size.width*0.9503000,size.height*0.0999500,size.width*0.8998000,size.height*0.0511000,size.width*0.9000000,0);
    path.cubicTo(size.width*0.7009500,0,size.width*0.3028500,0,size.width*0.1038000,0);
    path.cubicTo(size.width*0.0997500,size.height*0.0498500,size.width*0.0499000,size.height*0.0994000,0,size.height*0.1000000);
    path.cubicTo(size.width*0.0003875,size.height*0.3003000,size.width*0.0011625,size.height*0.7009000,size.width*0.0015500,size.height*0.9012000);
    path.cubicTo(size.width*0.0501500,size.height*0.9010500,size.width*0.1001000,size.height*0.9513500,size.width*0.1000000,size.height*0.9962000);
    path.cubicTo(size.width*0.3000000,size.height*0.9965875,size.width*0.7000000,size.height*0.9973625,size.width*0.9000000,size.height*0.9977500);
    path.cubicTo(size.width*0.9012500,size.height*0.9500000,size.width*0.9490500,size.height*0.9008000,size.width,size.height*0.9015500);
    path.cubicTo(size.width,size.height*0.7013625,size.width*0.9987500,size.height*0.1285000,size.width*0.9985500,size.height*0.0995500);
    path.close();

    path.lineTo(0.0, size.height);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(AccessCodeClipper oldClipper) => true;
}