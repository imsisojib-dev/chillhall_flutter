import 'package:chillhall_app/components/listitems/benefits_item.dart';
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
                BenefitItem(benefitName: "Own\nPortfolio",),
                BenefitItem(benefitName: "Host\nEvents",),
                BenefitItem(benefitName: "Earn\nMoney",),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                BenefitItem(benefitName: "Connecting\nEvents",),
                BenefitItem(benefitName: "Secure\nConnection",),
                BenefitItem(benefitName: "Premium\nSupport",),
              ],
            )
          ],
        ),
      ),
    );
  }

  static const List<Widget> _sliderItems = [

    BenefitItem(benefitName: "Own Portfolio",),
    BenefitItem(benefitName: "Own Portfolio",),
    BenefitItem(benefitName: "Own Portfolio",),
  ];
  
}