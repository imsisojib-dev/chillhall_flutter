import 'package:carousel_slider/carousel_slider.dart';
import 'package:chillhall_app/components/headline/headline.dart';
import 'package:chillhall_app/components/listitems/artist_profile_item.dart';
import 'package:chillhall_app/components/listitems/event_item.dart';
import 'package:chillhall_app/model/Event_model.dart';
import 'package:chillhall_app/providers/event_provider.dart';
import 'package:chillhall_app/repositories/api_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

class UpComingEventSection extends StatelessWidget{

  const UpComingEventSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<EventProvider>(
        builder: (_,eventProvider,child){
          return Container(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Column(
              children: [
                HeadLine(tittleText: "Upcoming Event",captionText: "See all",),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 310,
                  child: ListView.builder(itemBuilder: (_,index){
                    return EventItem(
                      eventCategory: eventProvider.upComingEventList[index].eventCategory,
                      eventName: eventProvider.upComingEventList[index].eventTitle,
                      artists: eventProvider.upComingEventList[index].artistName,
                      eventImageLink: ApiRepository.imageBaseUrl+"${eventProvider.upComingEventList[index].eventImage}",
                    );
                  },
                    itemCount: eventProvider.upComingEventList.length,
                    scrollDirection: Axis.horizontal,
                  ),
                ),
              ],
            ),
          );
        }
    );
  }

}