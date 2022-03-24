import 'package:carousel_slider/carousel_slider.dart';
import 'package:chillhall_app/components/headline/headline.dart';
import 'package:chillhall_app/components/listitems/artist_profile_item.dart';
import 'package:chillhall_app/enums/imagetype_enum.dart';
import 'package:chillhall_app/providers/artist_provider.dart';
import 'package:chillhall_app/repositories/api_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

class HireAnArtistSection extends StatelessWidget{
  final String? tittleText;
  final String? captionText;
  const HireAnArtistSection({Key? key, this.tittleText, this.captionText}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<ArtistProvider>(
      builder: (_,artistProvider,child){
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
                    artistName: artistProvider.artistList[index].artistName,
                    artistType: artistProvider.artistList[index].artistType,
                    heartNo: artistProvider.artistList[index].heart,
                    image: ApiRepository.imageBaseUrl+"${artistProvider.artistList[index].artistImage}",
                    imageType: ImageTypeEnum.network,
                  );
                },
                 itemCount: artistProvider.artistList.length,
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