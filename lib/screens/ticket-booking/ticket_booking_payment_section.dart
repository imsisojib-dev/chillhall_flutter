
import 'dart:io';

import 'package:chillhall_app/screens/ticket-booking/ticket_booking_timelines_section.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:webview_flutter/webview_flutter.dart';

class TicketBookingPaymentSection extends StatefulWidget{
  final String? url;
  const TicketBookingPaymentSection({Key? key, this.url}) : super(key: key);

  @override
  State<TicketBookingPaymentSection> createState() => _TicketBookingPaymentSectionState();
}

class _TicketBookingPaymentSectionState extends State<TicketBookingPaymentSection> {
  WebViewController? webViewController;

  @override
  void initState() {
    webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Update loading bar.
          },
          onPageStarted: (String url) {},
          onPageFinished: (String url) {},
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            // if (request.url.startsWith('https://www.youtube.com/')) {
            //   return NavigationDecision.prevent;
            // }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse('https://sandbox.sslcommerz.com/EasyCheckOut/testcde976302a42292a9854cbedd764758079c'));
    super.initState();
    // Enable virtual display.
    //if (Platform.isAndroid) WebView.platform = AndroidWebView();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            TicketBookingTimelineSection(
              timelineIndex: 2,),
            Container(
              height: MediaQuery.of(context).size.height-210.h,
              width: MediaQuery.of(context).size.width,

              child: webViewController==null?const SizedBox():WebViewWidget(
                controller: webViewController!,
              ),
              ),
          ],
        ),
      ),
    );
  }
}