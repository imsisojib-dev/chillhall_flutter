import 'package:carousel_slider/carousel_slider.dart';
import 'package:chillhall_app/components/headline/headline.dart';
import 'package:chillhall_app/components/listitems/artist_profile_item.dart';
import 'package:chillhall_app/components/listitems/event_item.dart';
import 'package:flutter/cupertino.dart';

class AllEventSection extends StatelessWidget{
  const AllEventSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Column(
        children: [
          HeadLine(tittleText: "All Event",captionText: "See all",),
          Container(
            width: MediaQuery.of(context).size.width,
            height: 300,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: <Widget>[
                EventItem(),
                EventItem(),
                EventItem(),
                EventItem()
              ],
            ),
          )
        ],
      ),
    );
  }

}