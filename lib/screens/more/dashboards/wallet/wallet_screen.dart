import 'package:chillhall_app/components/basic_textfield.dart';
import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/components/listitems/dashboard_item.dart';
import 'package:chillhall_app/components/listitems/invited_friend_item.dart';
import 'package:chillhall_app/components/paragraph_section.dart';
import 'package:chillhall_app/theme/text_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class WalletScreen extends StatelessWidget{
  const WalletScreen({Key? key}) : super(key: key);

  final String desc = """Share this link so your friends can join the conversation around all your favorite TV shows and movies""";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: 8,),),
          SliverToBoxAdapter(
            child: DashboardItem(color: Color(0xFF165042),packageName: "\$250",packageType: "Wallet Balance",packageNameStyle: TextDecorations.getBoldTextStyle(context,fontSize: 22.0),),
          ),
          SliverToBoxAdapter(
            child: ParagraphSection(
              padding: EdgeInsets.all(16),
              tittleText: "Tell Friend About ChillHall",
              tittleTextStyle: TextDecorations.getBoldTextStyle(context,fontSize: 18.0),
              descriptionText: desc,
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                children: [
                  BasicTextField(hintText: "chillhall.com/referral/happy50",),
                  SizedBox(height: 16,),
                  ButtonFilled(buttonText: "Share Invite Link",width: MediaQuery.of(context).size.width,),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: ParagraphSection(
              padding: EdgeInsets.fromLTRB(16, 32, 16, 0),
              tittleText: "Friends you invited",
              tittleTextStyle: TextDecorations.getBoldTextStyle(context,fontSize: 18.0),
            ),
          ),

          SliverList(delegate: SliverChildBuilderDelegate(
              (_,index)=> InvitedFriendItem(),
            childCount: 3
          ))

        ],
      ),
    );
  }

}