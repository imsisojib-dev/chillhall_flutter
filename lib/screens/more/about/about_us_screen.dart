import 'package:chillhall_app/components/appbar/basic_sliver_appbar.dart';
import 'package:chillhall_app/providers/appinfo_provider.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:provider/provider.dart';

class AboutUsScreen extends StatelessWidget{
  const AboutUsScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          BasicSliverAppBar(tittle: "About Us",),

          Consumer<AppInfoProvider>(
              builder:(_,appInfoProvider, child) =>SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Image.asset(AppIcons.chillHallLogo,width: 200,),
                      SizedBox(height: 16,),
                      if(appInfoProvider.appInfos.length>0)Html(
                          data: appInfoProvider.appInfos[0].aboutUs
                      )else Center(child: CircularProgressIndicator(),),
                    ],
                  ),
                ),
              ),
          ),

        ],
      ),
    );
  }

}