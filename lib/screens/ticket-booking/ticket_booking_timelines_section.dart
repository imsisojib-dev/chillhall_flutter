import 'package:chillhall_app/components/timeline/process_timeline.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:timeline_tile/timeline_tile.dart';

const kTileHeight = 50.0;

class TicketBookingTimelineSection extends StatelessWidget{
  final int timelineIndex;
  const TicketBookingTimelineSection({Key? key, required this.timelineIndex}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180.h,
      color: Theme.of(context).primaryColor,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(24.h, 24.h, 24.h, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Ticket Booking Procedure", style: TextDecorations.geSemiBoldTextStyle(context,fontSize: 20.0),),
                IconButton(onPressed: (){
                  Navigator.of(context).pop();
                }, icon: Icon(CupertinoIcons.clear,size: 24.h,),),
              ],
            ),
          ),
          ProcessTimelinePage(timelineIndex: timelineIndex,),
        ],
      ),
    );
  }

}

class _EmptyContents extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 10.0),
      height: 10.0,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(2.0),
        color: Color(0xffe6e7e9),
      ),
    );
  }
}

enum _TimelineStatus {
  done,
  sync,
  inProgress,
  todo,
}

extension on _TimelineStatus {
  bool get isInProgress => this == _TimelineStatus.inProgress;
}