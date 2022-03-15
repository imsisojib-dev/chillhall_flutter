import 'package:chillhall_app/components/appbar/basic_sliver_appbar.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AboutUsScreen extends StatelessWidget{
  const AboutUsScreen({Key? key}) : super(key: key);

  final String demoText = """ChillHall Entertainment Private Limited is a US - Bangladesh Joint Venture Company headquartered in Dhaka, Bangladesh.

At ChillHall we will be shortly introducing Live Streaming and Pre-recorded Programs of various reputed artists from Bangladesh and India. Our objective is to arrange the event & enable online ticketing for Bangladesh, India, and International Customers

ChillHall’s mission is to make entertainment more accessible to audience of all over the world by streaming various genres of Music, Cinema, Drama & Theatre.

We will not only promote entertainment but also create new content, originals and introduce new talents globally.""";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          BasicSliverAppBar(tittle: "About Us",),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Image.asset(AppIcons.chillHallLogo,width: 200,),
                  SizedBox(height: 16,),
                  Text(demoText),
                ],
              ),
            ),
          )

        ],
      ),
    );
  }

}