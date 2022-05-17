import 'package:carousel_slider/carousel_slider.dart';
import 'package:chillhall_app/components/headline/headline.dart';
import 'package:chillhall_app/components/listitems/artist_profile_item.dart';
import 'package:chillhall_app/components/listitems/artist_profile_with_no_item.dart';
import 'package:flutter/cupertino.dart';
import 'package:persistent_bottom_nav_bar/persistent-tab-view.dart';
import 'package:provider/provider.dart';

import '../../enums/imagetype_enum.dart';
import '../../providers/artist_provider.dart';
import '../../repositories/api_repository.dart';
import '../../shimmers/listitems/shimmer_artist_profile.dart';
import '../artist_profile/artist_profile_screen.dart';

class TopArtistSection extends StatelessWidget{
  const TopArtistSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return Consumer<ArtistProvider>(
      builder: (_,artistProvider,child){
        return Container(
          padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: Column(
            children: [
              HeadLine(tittleText: "Top 10 Artist",),
              artistProvider.top10ArtistList.isNotEmpty?Container(
                  width: MediaQuery.of(context).size.width,
                  height: 310,
                  child: ListView.builder(itemBuilder: (_,index){
                    return ArtistProfileWithNoItem(
                      ratingNo: index+1,
                      artistName: artistProvider.top10ArtistList[index].artistName,
                      artistType: artistProvider.top10ArtistList[index].artistType,
                      heartNo: artistProvider.top10ArtistList[index].heart,
                      image: ApiRepository.imageBaseUrl+"${artistProvider.top10ArtistList[index].artistImage}",
                      imageType: ImageTypeEnum.network,
                      function: (){
                        pushNewScreen(
                            context,
                            screen: ArtistProfileScreen(
                              artistModel: artistProvider.artistList[index],
                            ));
                      },
                    );
                  },
                    itemCount: artistProvider.artistList.length,
                    scrollDirection: Axis.horizontal,
                  )
              ): Container(
                  width: MediaQuery.of(context).size.width,
                  height: 310,
                  child: ListView.builder(itemBuilder: (_,index){
                    return ShimmerArtistProfileItem();
                  },
                    itemCount: 5,
                    scrollDirection: Axis.horizontal,
                  )
              )
            ],
          ),
        );
      },
    );
  }

}