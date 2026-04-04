import 'package:carousel_slider/carousel_slider.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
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