import 'package:chillhall_app/components/appbar/chillhall_appbar.dart';
import 'package:chillhall_app/screens/home/consert_slider.dart';
import 'package:chillhall_app/screens/home/free_movie_section.dart';
import 'package:chillhall_app/screens/home/top_10_list_section.dart';
import 'package:chillhall_app/screens/home/top_movie_section.dart';
import 'package:chillhall_app/screens/home/trending_movie_section.dart';
import 'package:chillhall_app/screens/home/upcomming_event_section.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'all_event_section.dart';
import 'hire_an_arttist_section.dart';

class HomeScreen extends StatelessWidget{
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: ChillHallAppBar(),),
          SliverToBoxAdapter(child: ConcertSlider(),),
          SliverToBoxAdapter(child: HireAnArtistSection(tittleText: "Hire an Artist",captionText: "See all",),),
          SliverToBoxAdapter(child: UpComingEventSection(),),
          SliverToBoxAdapter(child: AllEventSection(),),
          //SliverToBoxAdapter(child: TopArtistSection(),),
          //SliverToBoxAdapter(child: TrendingMovieSection(),),
          //SliverToBoxAdapter(child: FreeMovieSection(),),
          //SliverToBoxAdapter(child: TopMovieSection(),),
          SliverToBoxAdapter(child: SizedBox(height: 100,),),
        ],
      ),
    );
  }

}