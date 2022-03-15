import 'package:carousel_slider/carousel_slider.dart';
import 'package:chillhall_app/components/headline/headline.dart';
import 'package:chillhall_app/components/listitems/artist_profile_item.dart';
import 'package:chillhall_app/components/listitems/event_item.dart';
import 'package:chillhall_app/components/listitems/movie_item.dart';
import 'package:chillhall_app/components/listitems/movie_item_vertical.dart';
import 'package:chillhall_app/resources/app_strings.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:flutter/cupertino.dart';

class RelatedMovieSection extends StatelessWidget{
  const RelatedMovieSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: AppColors.white10
              )
            ),
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            child: ListView(
              scrollDirection: Axis.vertical,
              physics: NeverScrollableScrollPhysics(),
              children: <Widget>[
                MovieItemVertical(),
                MovieItemVertical(),
                MovieItemVertical(),
                MovieItemVertical(),
                MovieItemVertical(),
                MovieItemVertical(),
                MovieItemVertical(),
                MovieItemVertical(),
              ],
            ),
          )
        ],
      ),
    );
  }

}