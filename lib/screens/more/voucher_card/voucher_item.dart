import 'package:chillhall_app/resources/images.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';

class VoucherItem extends StatelessWidget{
  const VoucherItem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(16, 8, 16, 8),
      width: MediaQuery.of(context).size.width,
      //height: 200,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Boishaki Voucher",style: TextDecorations.getBoldTextStyle(context,fontSize: 16.0),),
          SizedBox(height: 4,),
          Image.asset(AppImages.demoVoucher,fit: BoxFit.cover,),
        ],  
      ),
    );
  }
}