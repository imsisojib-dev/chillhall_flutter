import 'package:carousel_slider/carousel_slider.dart';
import 'package:chillhall_app/components/headline/headline.dart';
import 'package:chillhall_app/components/listitems/artist_profile_item.dart';
import 'package:chillhall_app/components/listitems/artist_profile_with_no_item.dart';
import 'package:flutter/cupertino.dart';

class TopArtistSection extends StatelessWidget{
  const TopArtistSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Column(
        children: [
          HeadLine(tittleText: "Top 10 Artist in Bangladesh",),
          Container(
            width: MediaQuery.of(context).size.width,
            height: 310,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: <Widget>[
                ArtistProfileWithNoItem(),
                ArtistProfileWithNoItem(),
                ArtistProfileWithNoItem(),
                ArtistProfileWithNoItem(),
              ],
            ),
          )
        ],
      ),
    );
  }

  static const List<Widget> _sliderItems = [
    ArtistProfileItem(),
    ArtistProfileItem(),
    ArtistProfileItem(),
    ArtistProfileItem(),
  ];

}