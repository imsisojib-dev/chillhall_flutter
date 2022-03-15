import 'package:chillhall_app/components/appbar/chillhall_appbar.dart';
import 'package:chillhall_app/components/headline/headline.dart';
import 'package:chillhall_app/components/listitems/artist_profile_item.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ArtistsScreen extends StatelessWidget{
  const ArtistsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: ChillHallAppBar(),),
          const SliverToBoxAdapter(
            child: Padding(padding: EdgeInsets.fromLTRB(16, 16, 16, 8),child: HeadLine(tittleText: "Hire an Artist",)),),
          SliverGrid(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
                childAspectRatio: .6,
            ),
            delegate: SliverChildBuilderDelegate(
                  (BuildContext context, int index) {
                return _sliderItems[index];
              },
              childCount: _sliderItems.length,
            ),
          ),
        ],
      ),
    );
  }

  static const List<Widget> _sliderItems = [
    ArtistProfileItem(),
    ArtistProfileItem(),
    ArtistProfileItem(),
    ArtistProfileItem(),
    ArtistProfileItem(),
    ArtistProfileItem(),
    ArtistProfileItem(),
    ArtistProfileItem(),
  ];

}