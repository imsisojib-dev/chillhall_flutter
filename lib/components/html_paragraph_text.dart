import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';

class HtmlParagraphText extends StatelessWidget{
  final String? tittleText;
  final String? htmlText;
  final TextStyle? tittleTextStyle;
  final TextStyle? descriptionTextStyle;
  final EdgeInsetsGeometry? padding;
  const HtmlParagraphText({Key? key, this.tittleText, this.htmlText, this.padding, this.tittleTextStyle, this.descriptionTextStyle}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding??EdgeInsets.all(0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(tittleText??"",style: tittleTextStyle,),
          SizedBox(height: 8,),
          Html(data: htmlText,),
          /*HtmlWidget(
            htmlText??"",
          )*/
        ],
      ),
    );
  }

}