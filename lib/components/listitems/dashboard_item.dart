import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';

class DashboardItem extends StatelessWidget{
  final Color? color;
  final String? packageName;
  final String? packageType;
  final TextStyle? packageNameStyle;

  const DashboardItem({Key? key, this.color, this.packageName, this.packageType, this.packageNameStyle}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8,horizontal: 16),
    child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Container(
          height: 100,
          color: color,
          //padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(packageName??"",style: packageNameStyle??TextDecorations.getBoldTextStyle(context),),
              Text(packageType??""),
            ],
          ),
        ),
      ),
    );
  }
}