import 'package:chillhall_app/resources/color_resources.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:vimeo_player_flutter/vimeo_player_flutter.dart';

class ChillHallVideoPlayer extends StatelessWidget {
  final String? videoId;
  const ChillHallVideoPlayer({Key? key, this.videoId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.all(Radius.circular(16.h)),
      child: Container(
          color: AppColors.black900,
          height: 220.h,
          child: VimeoPlayer(
          videoId: videoId??"",
      )
      ),
    );
  }
}

/*class _VideoAppState extends State<ChillHallVideoPlayer> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    print("Video Link: https://player.vimeo.com/video/${widget.videoId}");
    _controller = VideoPlayerController.network(
        'https://player.vimeo.com/video/${widget.videoId}')
      ..initialize().then((_) {
        // Ensure the first frame is shown after the video is initialized, even before the play button has been pressed.
        setState(() {});
      });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: _controller.value.isInitialized
          ? AspectRatio(
        aspectRatio: _controller.value.aspectRatio,
        child: VideoPlayer(_controller),
      )
          : Container(),
    );
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }
}*/

/*
floatingActionButton: FloatingActionButton(
onPressed: () {
setState(() {
_controller.value.isPlaying
? _controller.pause()
    : _controller.play();
});
},
child: Icon(
_controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
),
),*/
