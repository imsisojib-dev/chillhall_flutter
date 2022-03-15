import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';

class ParagraphSection extends StatelessWidget{
  final String? tittleText;
  final String? descriptionText;
  final TextStyle? tittleTextStyle;
  final TextStyle? descriptionTextStyle;
  final EdgeInsetsGeometry? padding;
  const ParagraphSection({Key? key, this.tittleText, this.descriptionText, this.padding, this.tittleTextStyle, this.descriptionTextStyle}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding??EdgeInsets.all(0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(tittleText??"",style: tittleTextStyle,),
          SizedBox(height: 8,),
          Text(descriptionText??"",style: descriptionTextStyle,),
        ],
      ),
    );
  }

}