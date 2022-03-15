import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';

class CurrentPackageSection extends StatelessWidget{
  const CurrentPackageSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Current Package",style: TextDecorations.getBoldTextStyle(context),),
                Text("Monthly Package \$25"),
              ],
            ),
          ),
          ButtonFilled(buttonText: "Upgrade",),
        ],
      ),
    );
  }
  
}