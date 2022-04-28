import 'package:carousel_slider/carousel_slider.dart';
import 'package:chillhall_app/components/headline/headline.dart';
import 'package:chillhall_app/components/listitems/artist_profile_item.dart';
import 'package:chillhall_app/components/listitems/event_item.dart';
import 'package:chillhall_app/providers/event_provider.dart';
import 'package:chillhall_app/repositories/api_repository.dart';
import 'package:chillhall_app/screens/event_details/event_details_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:persistent_bottom_nav_bar/persistent-tab-view.dart';
import 'package:provider/provider.dart';

class AllEventSection extends StatelessWidget{
  const AllEventSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<EventProvider>(builder: (_,eventProvider,child){
      return eventProvider.allEvents.isNotEmpty?Container(
        padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
        child: Column(
          children: [
            HeadLine(tittleText: "All Event",captionText: "See all",),
            Container(
              width: MediaQuery.of(context).size.width,
              height: 310,
              child: ListView.builder(itemBuilder: (_,index){
                return EventItem(
                  eventCategory: eventProvider.allEvents[index].eventCategory,
                  eventName: eventProvider.allEvents[index].eventTitle,
                  artists: eventProvider.allEvents[index].artistName,
                  eventImageLink: ApiRepository.imageBaseUrl+"${eventProvider.allEvents[index].eventImage}",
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
                itemCount: eventProvider.allEvents.length,
                scrollDirection: Axis.horizontal,
              ),
            ),
          ],
        ),
      ):Container();
    });
  }

}