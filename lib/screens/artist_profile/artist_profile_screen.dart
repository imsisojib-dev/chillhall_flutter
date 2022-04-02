import 'package:chillhall_app/components/appbar/basic_appbar.dart';
import 'package:chillhall_app/components/html_paragraph_text.dart';
import 'package:chillhall_app/components/imageview/artist_cover_photo.dart';
import 'package:chillhall_app/components/imageview/circular_imageview.dart';
import 'package:chillhall_app/components/sliders/artist_profile_slider.dart';
import 'package:chillhall_app/model/artist_model.dart';
import 'package:chillhall_app/repositories/api_repository.dart';
import 'package:chillhall_app/screens/home/consert_slider.dart';
import 'package:chillhall_app/enums/imagetype_enum.dart';
import 'package:chillhall_app/resources/app_strings.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:chillhall_app/screens/artist_profile/profile_info_section.dart';
import 'package:chillhall_app/screens/home/hire_an_arttist_section.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../components/paragraph_section.dart';

class ArtistProfileScreen extends StatelessWidget{
  final ArtistModel? artistModel;
  const ArtistProfileScreen({Key? key, this.artistModel}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    print("ArtistProfile: ${artistModel?.toJson().toString()}");
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: BasicAppBar(),),
          SliverToBoxAdapter(child: Container(
            color: Theme.of(context).primaryColor,
            height: 280,
            child: Stack(
              children: [
                //ArtistProfileSlider(),
                ArtistCoverPhoto(imageUrl: ApiRepository.imageBaseUrl+"${artistModel?.coverImage}"),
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
            child: Stack(
              children: [
                Image.asset(AppImages.videoPreview),
                Positioned(child: Icon(Icons.play_arrow,size: 60,),left: 0,right: 0,bottom: 0,top: 0,),
              ],
            ),
          ),),
          SliverToBoxAdapter(
            child: HtmlParagraphText(
              tittleText: "About",
              htmlText: artistModel?.details,
              padding: EdgeInsets.all(16),
            ),
          ),
          SliverToBoxAdapter(
            child: HireAnArtistSection(
              tittleText: "Artist may you like",)
            ,),

        ],
      ),
    );
  }

}