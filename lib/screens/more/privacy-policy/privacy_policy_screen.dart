import 'package:chillhall_app/components/appbar/basic_sliver_appbar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget{
  const PrivacyPolicyScreen({Key? key}) : super(key: key);

  final String demoText = """Lorem ipsum dolor sit amet, consectetur adipiscing elit. Id enim nisl, amet sit sed magna pellentesque at. Vitae massa scelerisque quam eget tincidunt pulvinar. Molestie felis, mauris auctor urna risus. 

Enim neque nibh amet, non eros, auctor morbi. Magna eu id est bibendum placerat nec eget ut. Praesent turpis habitant netus odio felis, tellus tortor. Ultrices consequat potenti cursus dignissim mattis. Felis vivamus ipsum urna sed accumsan. Dictum rhoncus leo lobortis malesuada pellentesque nulla phasellus. Aenean sit fringilla nam facilisis augue.

Pharetra, orci pellentesque mauris ultrices faucibus quam nulla fermentum in. Pulvinar rhoncus aliquet ullamcorper tortor nisl, tortor. Velit, pulvinar euismod amet dictum cursus ante augue habitasse.""";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          BasicSliverAppBar(tittle: "Privacy Policy",),
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.all(16),
              child: Text(demoText),
            ),
          )
        ],
      ),
    );
  }

}