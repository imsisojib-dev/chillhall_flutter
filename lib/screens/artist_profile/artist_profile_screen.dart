import 'package:chillhall_app/components/appbar/basic_appbar.dart';
import 'package:chillhall_app/components/artist-you-may-like/artist_you_may_like_section.dart';
import 'package:chillhall_app/components/html_paragraph_text.dart';
import 'package:chillhall_app/components/imageview/cover_photo.dart';
import 'package:chillhall_app/components/imageview/circular_imageview.dart';
import 'package:chillhall_app/components/sliders/artist_profile_slider.dart';
import 'package:chillhall_app/di_container.dart';
import 'package:chillhall_app/model/artist_model.dart';
import 'package:chillhall_app/repositories/api_repository.dart';
import 'package:chillhall_app/repositories/artist_repository.dart';
import 'package:chillhall_app/screens/home/consert_slider.dart';
import 'package:chillhall_app/enums/imagetype_enum.dart';
import 'package:chillhall_app/resources/app_strings.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:chillhall_app/screens/artist_profile/profile_info_section.dart';
import 'package:chillhall_app/screens/home/hire_an_arttist_section.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../../components/paragraph_section.dart';
import '../../components/video-player/chillhall_video_player.dart';

class ArtistProfileScreen extends StatelessWidget{
  final ArtistModel? artistModel;
  ArtistProfileScreen({Key? key, this.artistModel}) : super(key: key);

  final ArtistRepository artistRepository = sl();

  @override
  Widget build(BuildContext context) {
    print("ArtistProfile: ${artistModel?.toJson().toString()}");
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: BasicAppBar(
              suffix: Row(children: [
                IconButton(onPressed: (){
                  Share.share('Hey, follow ${artistModel?.artistName} on ChillHall. For more visit: ${ApiRepository.baseUrl}/${artistModel?.artistSlug}');
                }, icon: Icon(Icons.share),)
              ],),
            ),
          ),
          SliverToBoxAdapter(child: Container(
            color: Theme.of(context).primaryColor,
            height: 280,
            child: Stack(
              children: [
                //ArtistProfileSlider(),
                CoverPhoto(imageUrl: ApiRepository.imageBaseUrl+"${artistModel?.coverImage}"),
                Positioned(
                  bottom: 0,
                    left: 20,
                    child: CircularImageView(imageTypeEnum: ImageTypeEnum.network, image: ApiRepository.imageBaseUrl+"${artistModel?.artistImage}"),
                )
              ],
            ),
          ),),
           SliverToBoxAdapter(
            child: ArtistProfileInfoSection(
              artistName: artistModel?.artistName,
              artistType: artistModel?.artistType,
              heartNo: artistModel?.heart,
            ),
          ),
          SliverToBoxAdapter(child: Padding(
            padding: EdgeInsets.all(16),
            child: ChillHallVideoPlayer(videoId: artistModel?.promoVideo,),
          ),),
          SliverToBoxAdapter(
            child: HtmlParagraphText(
              tittleText: "About",
              htmlText: artistModel?.details,
              padding: EdgeInsets.all(16),
            ),
          ),
          SliverToBoxAdapter(
            child: FutureBuilder(
              future: artistRepository.getArtistYouMayLike(context),
              builder: (_,AsyncSnapshot response){
                if(response.connectionState == ConnectionState.done){

                  if(response.hasData && response.data!=null){
                    return ArtistYouMayLikeSection(
                      tittleText: "Artist may you like",
                      artistList: response.data,
                    );
                  }

                }

                return Container();
              },
            )
            ,),

        ],
      ),
    );
  }

}