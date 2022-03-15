import 'package:carousel_slider/carousel_slider.dart';
import 'package:chillhall_app/components/sliders/consert_item.dart';
import 'package:chillhall_app/resources/color_resources.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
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
          ), itemCount: _sliderItems.length,
          itemBuilder: (BuildContext context, int index, int realIndex) {
            return _sliderItems[index];
          },
        ),
        Positioned(
          bottom: 16,
          right: 24,
            child: AnimatedSmoothIndicator(
              count: _sliderItems.length,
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

  static const List<Widget> _sliderItems = [
  ConcertItem(concertTittle: "Musical Night Dhaka",concertDate: "22-Feb",concertTime: "12:00 PM",concertFee: "2000 BDT",),
  ConcertItem(concertTittle: "Musical Night Chittagong",concertDate: "22-Feb",concertTime: "12:00 PM",concertFee: "2000 BDT",),
  ConcertItem(concertTittle: "Musical Night Khulna",concertDate: "22-Feb",concertTime: "12:00 PM",concertFee: "2000 BDT",),
  ConcertItem(concertTittle: "Musical Night Rajshahi",concertDate: "22-Feb",concertTime: "12:00 PM",concertFee: "2000 BDT",),
  ];

}