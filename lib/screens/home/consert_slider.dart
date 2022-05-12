import 'package:carousel_slider/carousel_slider.dart';
import 'package:chillhall_app/components/sliders/consert_item.dart';
import 'package:chillhall_app/providers/slider_provider.dart';
import 'package:chillhall_app/repositories/api_repository.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/screens/event_details/event_details_screen.dart';
import 'package:chillhall_app/screens/ticket-booking/ticket_booking_info_screen.dart';
import 'package:chillhall_app/shimmers/concert_slider_shimmer.dart';
import 'package:chillhall_app/shimmers/listitems/concert_item_shimmer.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar/persistent-tab-view.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class ConcertSlider extends StatefulWidget{
  const ConcertSlider({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _ConcertSliderState();
  }
}

class _ConcertSliderState extends State<ConcertSlider>{
  int activeIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Consumer<SliderProvider>(
      builder: (_,sliderProvider,child){
        return sliderProvider.sliders.isNotEmpty?Stack(
          children: [
            CarouselSlider.builder(
              options: CarouselOptions(
                  viewportFraction: 1,
                  height: 330,
                  aspectRatio: 1,
                  onPageChanged: (index,reason){
                    setState(() {
                      activeIndex = index;
                    });
                  }
              ), itemCount: sliderProvider.sliders.length,
              itemBuilder: (BuildContext context, int index, int realIndex) {
                return ConcertItem(
                  concertTittle: sliderProvider.sliders[index].text,
                  concertDate: sliderProvider.sliders[index].year,
                  concertFee: sliderProvider.sliders[index].price,
                  concertTime: sliderProvider.sliders[index].duration,
                  imageLink: ApiRepository.imageBaseUrl+"${sliderProvider.sliders[index].image}",
                  function: (){
                    //push to event details screen
                    pushNewScreen(context, screen: TicketBookingInfoScreen(),withNavBar: false);
                  },
                );
              },
            ),
            Positioned(
                bottom: 16,
                right: 24,
                child: AnimatedSmoothIndicator(
                  count: sliderProvider.sliders.length,
                  activeIndex: activeIndex,
                  effect: const WormEffect(
                      dotHeight: 10,
                      dotWidth: 10,
                      activeDotColor: AppColors.red400
                  ),

                ))
          ],
        ):ConcertSliderShimmer();
      },
    );
  }

}