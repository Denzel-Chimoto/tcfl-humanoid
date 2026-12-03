import 'package:flutter/gestures.dart' show TapGestureRecognizer;
import 'package:flutter/material.dart';
import 'package:livekit_client/livekit_client.dart' as sdk;
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart' show launchUrl;
import '../controllers/app_ctrl.dart' as ctrl;
import '../widgets/button.dart' as buttons;

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext ctx) => Material(
        child: SafeArea(
          child: Column(
            children: [
              //Top Section with flex 4
              Expanded(
                flex: 4,
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.all(16),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      'assets/images/logo.png',
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ),
          
          
              // BOTTOM CONTENT SECTION (flex: 2)
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 36),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Agent listening indicator
                      Consumer<sdk.Session>(
                        builder: (ctx, session, child) => AnimatedOpacity(
                          opacity: session.agent.canListen ? 1.0 : 0.0,
                          duration: const Duration(milliseconds: 300),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 8,
                              horizontal: 16,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Icon(
                                  Icons.mic,
                                  color: Colors.green,
                                  size: 18,
                                ),
                                SizedBox(width: 8),
                                Text(
                                  'Agent is listening',
                                  style: TextStyle(
                                    color: Colors.green,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
          
                      const SizedBox(height: 10),
          
                      // Button
                      Consumer2<ctrl.AppCtrl, sdk.Session>(
                        builder: (ctx, appCtrl, session, child) {
                          final isProgressing =
                              appCtrl.isSessionStarting ||
                                  session.connectionState !=
                                      sdk.ConnectionState.disconnected;
          
                          return SizedBox(
                            width: 450,
                            child: buttons.Button(
                              text:
                              isProgressing ? 'Connecting' : 'Talk to Elab',
                              isProgressing: isProgressing,
                              onPressed: () => appCtrl.connect(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
          
          
            ],
          ),
        ),



        // child: Center(
        //   child: Padding(
        //     padding: const EdgeInsets.symmetric(horizontal: 36),
        //     child: Column(
        //       mainAxisSize: MainAxisSize.min,
        //       spacing: 30,
        //       children: [
        //         // Image.asset(
        //         //   'assets/terminal.png',
        //         //   width: 80,
        //         //   height: 80,
        //         //   color: Theme.brightnessOf(ctx) == Brightness.light ? Colors.black : Colors.white,
        //         // ),
        //         ClipRRect(
        //           borderRadius: BorderRadius.circular(16),
        //           child: Image.asset(
        //             'assets/images/julyChampionship.jpeg', // your image
        //             fit: BoxFit.cover,
        //             width: double.infinity,
        //             height: 200, // adjust as needed
        //           ),
        //         ),
        //         // Agent listening indicator
        //         Consumer<sdk.Session>(
        //           builder: (ctx, session, child) => AnimatedOpacity(
        //             opacity: session.agent.canListen ? 1.0 : 0.0,
        //             duration: const Duration(milliseconds: 300),
        //             child: Container(
        //               padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        //               child: Row(
        //                 mainAxisSize: MainAxisSize.min,
        //                 children: [
        //                   Icon(
        //                     Icons.mic,
        //                     color: Colors.green,
        //                     size: 18,
        //                   ),
        //                   const SizedBox(width: 8),
        //                   const Text(
        //                     'Agent is listening',
        //                     style: TextStyle(
        //                       color: Colors.green,
        //                       fontWeight: FontWeight.w500,
        //                     ),
        //                   ),
        //                 ],
        //               ),
        //             ),
        //           ),
        //         ),
        //         Consumer2<ctrl.AppCtrl, sdk.Session>(
        //           builder: (ctx, appCtrl, session, child) {
        //             final isProgressing =
        //                 appCtrl.isSessionStarting || session.connectionState != sdk.ConnectionState.disconnected;
        //             return buttons.Button(
        //               text: isProgressing ? 'Connecting' : 'Start call',
        //               isProgressing: isProgressing,
        //               onPressed: () => appCtrl.connect(),
        //             );
        //           },
        //         ),
        //       ],
        //     ),
        //   ),
        // ),
      );
}
