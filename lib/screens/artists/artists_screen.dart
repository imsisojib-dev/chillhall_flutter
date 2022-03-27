import 'package:chillhall_app/components/appbar/chillhall_appbar.dart';
import 'package:chillhall_app/components/headline/headline.dart';
import 'package:chillhall_app/components/listitems/artist_profile_item.dart';
import 'package:chillhall_app/enums/imagetype_enum.dart';
import 'package:chillhall_app/helpers/slivergrid_delegate_with_fixed_crossaxiscount_and_fixedheight.dart';
import 'package:chillhall_app/providers/artist_provider.dart';
import 'package:chillhall_app/repositories/api_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ArtistsScreen extends StatelessWidget{
  const ArtistsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: ChillHallAppBar(),),
          const SliverToBoxAdapter(
            child: Padding(padding: EdgeInsets.fromLTRB(16, 16, 16, 8),child: HeadLine(tittleText: "Hire an Artist",)),),
          Consumer<ArtistProvider>(
            builder: (_,artistProvider,child)=>SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCountAndFixedHeight(
                crossAxisCount: 2,
                height: 310,
              ),
              delegate: SliverChildBuilderDelegate(
                    (BuildContext context, int index) {
                  return ArtistProfileItem(
                    artistName: artistProvider.artistList[index].artistName,
                    artistType: artistProvider.artistList[index].artistType,
                    heartNo: artistProvider.artistList[index].heart,
                    image: ApiRepository.imageBaseUrl+"${artistProvider.artistList[index].artistImage}",
                    imageType: ImageTypeEnum.network,
                  );
                },
                childCount: artistProvider.artistList.length,
              ),
            ),
          ),
        ],
      ),
    );
  }


}