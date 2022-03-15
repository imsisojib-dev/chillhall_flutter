import 'package:chillhall_app/components/appbar/basic_sliver_appbar.dart';
import 'package:chillhall_app/resources/images.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class BuyTicketScreen extends StatelessWidget{
  const BuyTicketScreen({Key? key}) : super(key: key);

  final String demoText = """Lorem ipsum dolor sit amet, consectetur adipiscing elit. Venenatis habitasse ut dui dictum morbi amet eget. Tempus purus morbi feugiat proin. Est vivamus massa posuere commodo in tortor nunc faucibus mattis. Cras eu nec vitae facilisis nisi id ut nisi, vel. Tellus ultrices ac congue amet at vel turpis lacus. Sollicitudin aliquet bibendum tincidunt in mi feugiat. Arcu, sit sit in in diam. Posuere molestie habitant turpis venenatis facilisi sollicitudin. Id commodo varius fringilla commodo.

Ornare mattis aliquet convallis vestibulum nunc. Adipiscing pharetra neque pretium in arcu nec. Vel elementum diam quam faucibus. Dolor vitae risus, ultricies porttitor viverra vel vel egestas. Morbi viverra nisl quis rhoncus, in sit maecenas varius scelerisque""";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          BasicSliverAppBar(tittle: "How To Buy Ticket",),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Stack(
                    children: [
                      Image.asset(AppImages.videoPreview),
                      Positioned(child: Icon(Icons.play_arrow,size: 60,),left: 0,right: 0,bottom: 0,top: 0,),
                    ],
                  ),
                  SizedBox(height: 16,),
                  Text(demoText),
                ],
              ),
            ),
          )

        ],
      ),
    );
  }

}