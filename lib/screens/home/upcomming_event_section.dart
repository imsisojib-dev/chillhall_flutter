import 'package:carousel_slider/carousel_slider.dart';
import 'package:chillhall_app/components/headline/headline.dart';
import 'package:chillhall_app/components/listitems/event_item.dart';
import 'package:chillhall_app/model/event_model.dart';
import 'package:chillhall_app/providers/event_provider.dart';
import 'package:chillhall_app/repositories/api_repository.dart';
import 'package:chillhall_app/screens/event_details/event_details_screen.dart';
import 'package:chillhall_app/shimmers/listitems/shimmer_event_item.dart';
import 'package:flutter/cupertino.dart';
import 'package:persistent_bottom_nav_bar/persistent-tab-view.dart';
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
                eventProvider.upComingEventList.isNotEmpty?Container(
                  margin: EdgeInsets.only(top: 16),
                  width: MediaQuery.of(context).size.width,
                  height: 310,
                  child: ListView.builder(itemBuilder: (_,index){
                    return EventItem(
                      eventCategory: eventProvider.upComingEventList[index].eventCategory,
                      eventName: eventProvider.upComingEventList[index].eventTitle,
                      artists: eventProvider.upComingEventList[index].artistName,
                      eventImageLink: ApiRepository.imageBaseUrl+"${eventProvider.upComingEventList[index].eventImage}",
                      function: (){
                        pushNewScreen(
                            context,
                            screen: EventDetailsScreen(
                              eventModel: eventProvider.upComingEventList[index],
                            ),
                          withNavBar: false
                        );
                      },
                    );
                  },
                    itemCount: eventProvider.upComingEventList.length,
                    scrollDirection: Axis.horizontal,
                  ),
                ):Container(
                  margin: EdgeInsets.only(top: 16),//shimmer effect
                  width: MediaQuery.of(context).size.width,
                  height: 310,
                  child: ListView.builder(itemBuilder: (_,index){
                    return ShimmerEventItem();
                  },
                    itemCount: 5,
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