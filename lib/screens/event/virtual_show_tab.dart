import 'package:chillhall_app/app_constants.dart';
import 'package:chillhall_app/components/basic_dropdownmenubutton.dart';
import 'package:chillhall_app/components/basic_textfield.dart';
import 'package:chillhall_app/components/buttons/button_filled.dart';
import 'package:chillhall_app/components/datepicker_box.dart';
import 'package:chillhall_app/components/multiline_textfield.dart';
import 'package:chillhall_app/components/timepicker_box.dart';
import 'package:chillhall_app/enums/dialog_type_enum.dart';
import 'package:chillhall_app/helpers/widget_helper.dart';
import 'package:chillhall_app/model/artist_model.dart';
import 'package:chillhall_app/providers/appinfo_provider.dart';
import 'package:chillhall_app/providers/artist_provider.dart';
import 'package:chillhall_app/providers/create_event_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:provider/provider.dart';

class VirtualShowTab extends StatelessWidget{
  VirtualShowTab({Key? key}) : super(key: key);

  List<String> artistList = [];

  @override
  Widget build(BuildContext context) {

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Consumer<CreateEventProvider>(
              builder: (_,createEventProvider,child){
                return Column(
                  children: [
                    Consumer<AppInfoProvider>(
                        builder:(_,appInfoProvider, child) {
                          return appInfoProvider.appInfos.length>0? Html(
                            data: appInfoProvider.appInfos[0].createEventText,
                          ):Container();
                        }
                    ),
                    SizedBox(height: 16,),
                    BasicTextField(
                      tittleText: "Event Name",
                      hintText: "Joy Bangla Concert",
                      isMandatoryField: true,
                      initialValue: createEventProvider.createEventRequest.eventName,
                      onChanged: (value){
                        //createEventProvider.createEventRequest.artistCategory = value;
                        var data = createEventProvider.createEventRequest;
                        data.eventName = value;
                        createEventProvider.updateCreateEventRequest(data);
                      },
                    ),
                    SizedBox(height: 8,),
                    Consumer<ArtistProvider>(builder: (_,artistProvider,child){
                      artistList.clear();
                      int i=1;
                      for(ArtistModel model in Provider.of<ArtistProvider>(context).artistList){
                        if(model.artistName!=null) artistList.add(model.artistName!+generateWhiteSpce(i));
                        i++;
                      }
                      return BasicDropdownMenuButton(
                        tittleText: "Artist Name",
                        hintText: "Select Artist",
                        isMandatoryField: true,
                        items: artistList,
                        initialValue: createEventProvider.createEventRequest.artistName,
                        onChanged: (value){
                          var data = createEventProvider.createEventRequest;
                          data.artistName = value;
                          createEventProvider.updateCreateEventRequest(data);
                        },
                      );
                    }),
                    SizedBox(height: 8,),
                    BasicDropdownMenuButton(
                      tittleText: "Artist Category",
                      hintText: "Select Category",
                      isMandatoryField: true,
                      items: AppConstants.artistCategories,
                      initialValue: createEventProvider.createEventRequest.artistCategory,
                      onChanged: (value){
                        var data = createEventProvider.createEventRequest;
                        data.artistCategory = value;
                        createEventProvider.updateCreateEventRequest(data);
                      },
                    ),
                    SizedBox(height: 8,),
                    TimePickerBox(
                      isMandatoryField: false,
                      tittleText: "Event Time",
                      hintText: "hh:mm",
                      additionalTittleText: "(Optional)",
                      initialValue: createEventProvider.createEventRequest.eventTime,
                      onChanged: (value){
                        var data = createEventProvider.createEventRequest;
                        data.eventTime = value;
                        createEventProvider.updateCreateEventRequest(data);                      },
                    ),
                    SizedBox(height: 8,),
                    BasicDropdownMenuButton(
                      tittleText: "Platform",
                      hintText: "select",
                      additionalTittleText: "(Optional)",
                      items: AppConstants.platformList,
                      initialValue: createEventProvider.createEventRequest.platform,
                      onChanged: (value){
                        var data = createEventProvider.createEventRequest;
                        data.platform = value;
                        createEventProvider.updateCreateEventRequest(data);                      },
                    ),
                    SizedBox(height: 8,),
                    DatePickerBox(
                      isMandatoryField: false,
                      tittleText: "Start Date",
                      hintText: "dd/mm/yyyy",
                      additionalTittleText: "(Optional)",
                      initialValue: createEventProvider.createEventRequest.startDate,
                      onChanged: (value){
                        var data = createEventProvider.createEventRequest;
                        data.startDate = value;
                        createEventProvider.updateCreateEventRequest(data);                      },
                    ),
                    SizedBox(height: 8,),
                    DatePickerBox(
                      tittleText: "End Date",
                      hintText: "dd/mm/yyyy",
                      additionalTittleText: "(Optional)",
                      isMandatoryField: false,
                      initialValue: createEventProvider.createEventRequest.endDate,
                      onChanged: (value){
                        var data = createEventProvider.createEventRequest;
                        data.endDate = value;
                        createEventProvider.updateCreateEventRequest(data);                      },
                    ),
                    SizedBox(height: 8,),
                    BasicDropdownMenuButton(
                      tittleText: "Genres",
                      hintText: "select",
                      isMandatoryField: true,
                      items: AppConstants.genresList,
                      initialValue: createEventProvider.createEventRequest.genres,
                      onChanged: (value){
                        var data = createEventProvider.createEventRequest;
                        data.genres = value;
                        createEventProvider.updateCreateEventRequest(data);                      },
                    ),
                    SizedBox(height: 8,),
                    BasicTextField(
                      tittleText: "Email Address",
                      hintText: "demo@gmail.com",
                      isMandatoryField: true,
                      initialValue: createEventProvider.createEventRequest.email,
                      onChanged: (value){
                        var data = createEventProvider.createEventRequest;
                        data.email = value;
                        createEventProvider.updateCreateEventRequest(data);                      },
                    ),
                    SizedBox(height: 8,),
                    BasicTextField(
                      tittleText: "Contact Number",
                      hintText: "01XXXXXXXX",
                      isMandatoryField: true,
                      initialValue: createEventProvider.createEventRequest.contactNumber,
                      onChanged: (value){
                        var data = createEventProvider.createEventRequest;
                        data.contactNumber = value;
                        createEventProvider.updateCreateEventRequest(data);                      },
                    ),
                    SizedBox(height: 8,),
                    BasicDropdownMenuButton(
                      tittleText: "How did you hear about us?",
                      hintText: "select",
                      items: AppConstants.hearAboutUsList,
                      initialValue: createEventProvider.createEventRequest.hearAbout,
                      onChanged: (value){
                        var data = createEventProvider.createEventRequest;
                        data.hearAbout = value;
                        createEventProvider.updateCreateEventRequest(data);                      },
                    ),
                    SizedBox(height: 8,),
                    MultilineTextField(
                      tittleText: "Requirement Details",
                      hintText: "write here...",
                      additionalTittleText: "(Optional)",
                      initialValue: createEventProvider.createEventRequest.description,
                      onChanged: (value){
                        var data = createEventProvider.createEventRequest;
                        data.description = value;
                        createEventProvider.updateCreateEventRequest(data);                      },
                    ),
                    SizedBox(height: 24,),
                    createEventProvider.loadingSubmission?Center(child: CircularProgressIndicator(),) :ButtonFilled(
                      buttonText: "Submit",
                      width: MediaQuery.of(context).size.width,
                      function: (){
                        createEventProvider.submitData(context);
                      },
                    ),
                    SizedBox(height: 40,),
                  ],
                );
              },
            ),
          ),
        )
      ],
    );
  }

  String generateWhiteSpce(int number) {
    String space = "";
    for(int i=0; i<number; i++){
      space += " ";
    }
    return space;
  }

}