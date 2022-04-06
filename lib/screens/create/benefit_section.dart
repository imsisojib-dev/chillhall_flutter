import 'package:chillhall_app/components/listitems/benefits_item.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BenefitSection extends StatelessWidget{
  const BenefitSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
      child: Padding(
        padding: EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
                padding: EdgeInsets.fromLTRB(8, 8, 0, 8),
                child: Text("Benefits",style: TextDecorations.getNormalTextStyle(context),)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,

              children: [
                BenefitItem(benefitName: "Own\nPortfolio", image: AppIcons.ownPortfolio,),
                BenefitItem(benefitName: "Host\nEvents", image: AppIcons.hostEvents,),
                BenefitItem(benefitName: "Earn\nMoney", image: AppIcons.earnMoney,),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                BenefitItem(benefitName: "Connecting\nEvents", image: AppIcons.connectingEvents,),
                BenefitItem(benefitName: "Secure\nConnection", image: AppIcons.secureConnection,),
                BenefitItem(benefitName: "Premium\nSupport", image: AppIcons.premiumSupport,),
              ],
            )
          ],
        ),
      ),
    );
  }
  
}