import 'package:chillhall_app/router/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar/persistent-tab-view.dart';

class MoreItem extends StatelessWidget{
  final String? name;
  final Widget? suffix;
  final TextStyle? style;
  final String? route;
  const MoreItem({Key? key, this.name, this.suffix, this.style, this.route}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        if(route!=null) {
          pushNewScreen(
            context,
            screen: RouteFinder.findRoute(route!),
            withNavBar: false, // OPTIONAL VALUE. True by default.
            pageTransitionAnimation: PageTransitionAnimation.cupertino,
          );
        }
      },
      child: Container(
        padding: EdgeInsets.fromLTRB(16, 0, 16, 4),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(0, 8, 0, 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(name??"",style: style,),
                  suffix==null?Text(""):suffix!,
                ],
              ),
            ),
            Container(height: 1,color: Theme.of(context).primaryColor,),
          ],
        ),
      ),
    );
  }
  
}