import 'package:carousel_slider/carousel_slider.dart';
import 'package:chillhall_app/components/headline/headline.dart';
import 'package:chillhall_app/components/listitems/artist_profile_item.dart';
import 'package:chillhall_app/components/listitems/event_item.dart';
import 'package:chillhall_app/components/listitems/movie_item.dart';
import 'package:flutter/cupertino.dart';

class TopMovieSection extends StatelessWidget{
  const TopMovieSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Column(
        children: [
          HeadLine(tittleText: "Top 10 in Bangladesh",),
          Container(
            width: MediaQuery.of(context).size.width,
            height: 220,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: <Widget>[
                MovieItem(isNumberVisible: true,),
                MovieItem(isNumberVisible: true,),
                MovieItem(isNumberVisible: true,),
                MovieItem(isNumberVisible: true,),
              ],
            ),
          )
        ],
      ),
    );
  }

}