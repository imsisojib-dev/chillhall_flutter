import 'package:carousel_slider/carousel_slider.dart';
import 'package:chillhall_app/components/headline/headline.dart';
import 'package:chillhall_app/components/listitems/artist_profile_item.dart';
import 'package:chillhall_app/enums/imagetype_enum.dart';
import 'package:chillhall_app/model/artist_model.dart';
import 'package:chillhall_app/providers/artist_provider.dart';
import 'package:chillhall_app/repositories/api_repository.dart';
import 'package:chillhall_app/screens/artist_profile/artist_profile_screen.dart';
import 'package:chillhall_app/shimmers/listitems/shimmer_artist_profile.dart';
import 'package:flutter/cupertino.dart';
import 'package:persistent_bottom_nav_bar/persistent-tab-view.dart';
import 'package:provider/provider.dart';

class ArtistYouMayLikeSection extends StatelessWidget{
  final String? tittleText;
  final String? captionText;
  final List<ArtistModel>? artistList;
  const ArtistYouMayLikeSection({Key? key, this.tittleText, this.captionText, this.artistList}) : super(key: key);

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
              child: ListView.builder(itemBuilder: (_,index){
                return ArtistProfileItem(
                  artistName: artistList?[index].artistName,
                  artistType: artistList?[index].artistType,
                  heartNo: artistList?[index].heart,
                  image: ApiRepository.imageBaseUrl+"${artistList?[index].artistImage}",
                  imageType: ImageTypeEnum.network,
                  function: (){
                    pushNewScreen(
                        context,
                        screen: ArtistProfileScreen(
                          artistModel: artistList?[index],
                        ));
                  },
                );
              },
                itemCount: artistList?.length,
                scrollDirection: Axis.horizontal,
              )
          )
        ],
      ),
    );
  }

}