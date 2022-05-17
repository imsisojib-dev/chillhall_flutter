import 'package:chillhall_app/components/listitems/ticker_item.dart';
import 'package:chillhall_app/di_container.dart';
import 'package:chillhall_app/model/responses/ticketlist_response.dart';
import 'package:chillhall_app/repositories/event_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TicketScreen extends StatelessWidget{
  TicketScreen({Key? key}) : super(key: key);

  final EventRepository eventRepository = sl();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: eventRepository.getTicketList(context),
        builder: (_, AsyncSnapshot response){
          if(response.connectionState == ConnectionState.done){
            if(response.hasData && response.data!=null){

              List<Ticket>? ticketList = response.data;

              if(ticketList!=null && ticketList.isNotEmpty){
                return CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(child: SizedBox(height: 8,),),
                    SliverList(delegate: SliverChildBuilderDelegate(
                          (_,index)=> TicketItem(
                        date: ticketList[index].dateOfEvent,
                        eventName: ticketList[index].eventTitle,
                        artistName: ticketList[index].eventCategory,
                        amount: ticketList[index].totalAmount,
                        status: ticketList[index].status,
                      ),
                      childCount: ticketList.length,
                    ))
                  ],
                );
              }

            }

            //no ticket found
            return SafeArea(child: Center(child: Text("No Ticket Found!"),));

          }

          //loading
          return SafeArea(child: Center(child: CircularProgressIndicator(),));
        },
      )
    );
  }

}