import 'package:chillhall_app/components/appbar/basic_sliver_appbar.dart';
import 'package:chillhall_app/providers/appinfo_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:provider/provider.dart';

class PrivacyPolicyScreen extends StatelessWidget{
  const PrivacyPolicyScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          BasicSliverAppBar(tittle: "Privacy Policy",),
          Consumer<AppInfoProvider>(
            builder:(_,appInfoProvider, child) =>SliverToBoxAdapter(
              child: Container(
                padding: EdgeInsets.all(16),
                child: appInfoProvider.appInfos.length>0?Html(
                  data: appInfoProvider.appInfos[0].privacy,
                ):Center(child: CircularProgressIndicator(),),
              ),
            ),
          ),
        ],
      ),
    );
  }

}