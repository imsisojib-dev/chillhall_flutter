import 'package:chillhall_app/resources/color_resources.dart';
import 'package:flutter/cupertino.dart';

class RowItem extends StatelessWidget{
  final TextStyle? textStyle;
  final String? firstCol;
  final String? secondCol;
  final String? thirdCol;
  const RowItem({Key? key, this.textStyle, this.firstCol, this.secondCol, this.thirdCol}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
          border: Border.all(
              color: AppColors.white10,
              style: BorderStyle.solid,
              width: 1
          )
      ),
      child: Row(
        children: [
          Expanded(child: Center(child: Text(firstCol??"",style: textStyle),),flex: 1,),
          Expanded(child: Center(child: Text(secondCol??"",style: textStyle),),flex: 1,),
          Visibility(
            visible: thirdCol==null?false:true,
            child: Expanded(child: Center(child: Text(thirdCol??"",style: textStyle),),flex: 1,),
          )
        ],
      ),
    );
  }

}