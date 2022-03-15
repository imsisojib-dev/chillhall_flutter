import 'package:chillhall_app/components/appbar/basic_appbar.dart';
import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/components/paragraph_section.dart';
import 'package:chillhall_app/resources/app_strings.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:chillhall_app/screens/movie_details/movie_info_section.dart';
import 'package:chillhall_app/screens/movie_details/related_actors_section.dart';
import 'package:chillhall_app/screens/movie_details/related_movie_section.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';

import 'buy_now_section.dart';

class MovieDetailsScreen extends StatelessWidget{
  const MovieDetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: BasicAppBar(),),
          SliverToBoxAdapter(child: Container(
            color: Theme.of(context).primaryColor,
            height: 220,
            child: Image.asset(AppImages.demoVideo,fit: BoxFit.fill,),
          ),),
          SliverToBoxAdapter(child: MovieInfoSection(),),
          SliverToBoxAdapter(child:
            Padding(padding: EdgeInsets.fromLTRB(16, 8, 150, 16),
               child: ButtonFilled(buttonText: "Rate Now",buttonColor: Theme.of(context).primaryColor,width: 120,)),),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HtmlWidget(''' <p><b>Director:  </b>John Doe</p> '''),
                  HtmlWidget(''' <p><b>Type:  </b>History, Romantic , Horror</p> '''),
                  HtmlWidget(''' <p><b>Region:  </b>Hollywood</p> '''),
                  SizedBox(height: 16,),
                  HtmlWidget(''' <p><b>Description:  </b>${AppStrings.demoText}</p> '''),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: BuyNowSection(),
          ),
          SliverToBoxAdapter(
            child: RelatedActorSection(tittleText: "Related Actors",),
          ),
          SliverToBoxAdapter(
            child: RelatedMovieSection(),
          )
        ],
      ),
    );
  }

}