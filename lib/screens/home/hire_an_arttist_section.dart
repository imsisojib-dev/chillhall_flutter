import 'package:carousel_slider/carousel_slider.dart';
import 'package:chillhall_app/components/headline/headline.dart';
import 'package:chillhall_app/components/listitems/artist_profile_item.dart';
import 'package:flutter/cupertino.dart';

class HireAnArtistSection extends StatelessWidget{
  final String? tittleText;
  final String? captionText;
  const HireAnArtistSection({Key? key, this.tittleText, this.captionText}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Column(
        children: [
          HeadLine(tittleText: tittleText??"",captionText: captionText??"",),
          Container(
            width: MediaQuery.of(context).size.width,
            height: 310,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: <Widget>[
                ArtistProfileItem(),
                ArtistProfileItem(),
                ArtistProfileItem(),
                ArtistProfileItem()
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