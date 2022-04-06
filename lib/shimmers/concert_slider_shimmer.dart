import 'package:carousel_slider/carousel_slider.dart';
import 'package:chillhall_app/components/sliders/consert_item.dart';
import 'package:chillhall_app/providers/slider_provider.dart';
import 'package:chillhall_app/repositories/api_repository.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:chillhall_app/screens/event_details/event_details_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar/persistent-tab-view.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import 'listitems/concert_item_shimmer.dart';

class ConcertSliderShimmer extends StatefulWidget{
  const ConcertSliderShimmer({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _ConcertSliderShimmerState();
  }
}

class _ConcertSliderShimmerState extends State<ConcertSliderShimmer>{
  int activeIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Stack(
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
          ), itemCount: 3,
          itemBuilder: (BuildContext context, int index, int realIndex) {
            return ShimmerConcertItem();
          },
        ),
        Positioned(
            bottom: 16,
            right: 24,
            child: AnimatedSmoothIndicator(
              count: 3,
              activeIndex: activeIndex,
              effect: const WormEffect(
                  dotHeight: 10,
                  dotWidth: 10,
                  activeDotColor: AppColors.red400
              ),

            ))
      ],
    );
  }

}