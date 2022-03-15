import 'package:flutter/cupertino.dart';

class DolDurmaClipper extends CustomClipper<Path> {
  DolDurmaClipper({required this.right, required this.holeRadius});

  final double right;
  final double holeRadius;

  @override
  Path getClip(Size size) {
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width+(holeRadius/2) - right - holeRadius, 0.0)
      ..arcToPoint(
        Offset(size.width+(holeRadius/2) - right, 0),
        clockwise: false,
        radius: Radius.circular(1),
      )
      ..lineTo(size.width+(holeRadius/2), 0.0)
      ..lineTo(size.width+(holeRadius/2), size.height)
      ..lineTo(size.width+(holeRadius/2) - right, size.height)
      ..arcToPoint(
        Offset(size.width+(holeRadius/2) - right - holeRadius, size.height),
        clockwise: false,
        radius: Radius.circular(1),
      )

    ;

    path.lineTo(0.0, size.height);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(DolDurmaClipper oldClipper) => true;
}