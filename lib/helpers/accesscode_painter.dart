import 'package:chillhall_app/resources/color_resources.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AccessCodePainterFill extends CustomPainter{

  @override
  void paint(Canvas canvas, Size size) {



    Paint paint0 = Paint()
      ..color = AppColors.white10
      ..style = PaintingStyle.fill
      //..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;


    Path path0 = Path();
    path0.moveTo(size.width*0.9985500,size.height*0.0995500);
    path0.cubicTo(size.width*0.9503000,size.height*0.0999500,size.width*0.8998000,size.height*0.0511000,size.width*0.9000000,0);
    path0.cubicTo(size.width*0.7009500,0,size.width*0.3028500,0,size.width*0.1038000,0);
    path0.cubicTo(size.width*0.0997500,size.height*0.0498500,size.width*0.0499000,size.height*0.0994000,0,size.height*0.1000000);
    path0.cubicTo(size.width*0.0003875,size.height*0.3003000,size.width*0.0011625,size.height*0.7009000,size.width*0.0015500,size.height*0.9012000);
    path0.cubicTo(size.width*0.0501500,size.height*0.9010500,size.width*0.1001000,size.height*0.9513500,size.width*0.1000000,size.height*0.9962000);
    path0.cubicTo(size.width*0.3000000,size.height*0.9965875,size.width*0.7000000,size.height*0.9973625,size.width*0.9000000,size.height*0.9977500);
    path0.cubicTo(size.width*0.9012500,size.height*0.9500000,size.width*0.9490500,size.height*0.9008000,size.width,size.height*0.9015500);
    path0.cubicTo(size.width,size.height*0.7013625,size.width*0.9987500,size.height*0.1285000,size.width*0.9985500,size.height*0.0995500);
    path0.close();

    canvas.drawPath(path0, paint0);


  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }

}

class AccessCodePainterStroke extends CustomPainter{

  @override
  void paint(Canvas canvas, Size size) {



    Paint paint0 = Paint()
      ..color = AppColors.white25
      ..style = PaintingStyle.stroke
    //..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;


    Path path0 = Path();
    path0.moveTo(size.width*0.9985500,size.height*0.0995500);
    path0.cubicTo(size.width*0.9503000,size.height*0.0999500,size.width*0.8998000,size.height*0.0511000,size.width*0.9000000,0);
    path0.cubicTo(size.width*0.7009500,0,size.width*0.3028500,0,size.width*0.1038000,0);
    path0.cubicTo(size.width*0.0997500,size.height*0.0498500,size.width*0.0499000,size.height*0.0994000,0,size.height*0.1000000);
    path0.cubicTo(size.width*0.0003875,size.height*0.3003000,size.width*0.0011625,size.height*0.7009000,size.width*0.0015500,size.height*0.9012000);
    path0.cubicTo(size.width*0.0501500,size.height*0.9010500,size.width*0.1001000,size.height*0.9513500,size.width*0.1000000,size.height*0.9962000);
    path0.cubicTo(size.width*0.3000000,size.height*0.9965875,size.width*0.7000000,size.height*0.9973625,size.width*0.9000000,size.height*0.9977500);
    path0.cubicTo(size.width*0.9012500,size.height*0.9500000,size.width*0.9490500,size.height*0.9008000,size.width,size.height*0.9015500);
    path0.cubicTo(size.width,size.height*0.7013625,size.width*0.9987500,size.height*0.1285000,size.width*0.9985500,size.height*0.0995500);
    path0.close();

    canvas.drawPath(path0, paint0);


  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }

}
