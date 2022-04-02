import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ArtistCoverPhoto extends StatelessWidget{
  final String imageUrl;
  final double height;
  const ArtistCoverPhoto({Key? key,required this.imageUrl, this.height=250}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      placeholder: (context, url) => Center(child: CircularProgressIndicator()),
      errorWidget: (context, url, error) => Icon(Icons.error),
      height: height,
      width: MediaQuery.of(context).size.width,
      fit: BoxFit.fill,
    );
  }
}

