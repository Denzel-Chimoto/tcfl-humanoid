import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'app.dart';
import 'ads_slideshow.dart';

// Load environment variables before starting the app
// This is used to configure the LiveKit sandbox ID for development
@pragma('vm:entry-point')
void secondaryMain() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(CarouselApp());
}
void main() async {
  await dotenv.load(fileName: '.env');
  runApp(const VoiceAssistantApp());
}
//
// @pragma('vm:entry-point')
// void secondaryMain() {
//   WidgetsFlutterBinding.ensureInitialized();
//   runApp(CarouselApp());
// }
// void main() async {
//   await dotenv.load(fileName: '.env');
//   runApp(const CarouselApp());
// }

//Secondary Display Screen
class CarouselApp extends StatelessWidget {
  const CarouselApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        body: AdSlideshow(
          assets: [
                'assets/images/telone.png',
                'assets/images/intake.jpg',
                'assets/images/skills.jpg',
                'assets/images/spaces.jpg',
                'assets/images/SmartFarm.png',
                'assets/images/SmartHomes.png',
                'assets/images/elabprograms.jpeg',
                // 'assets/images/elabvacation.png',
                // 'assets/images/girls.jpeg',
                // 'assets/images/sciencepalooza2.png',
                // 'assets/images/lomagundi.jpg',
                // 'assets/images/robtour.jpeg',
                // 'assets/images/autopilot.jpg',
                // 'assets/images/boysTeam.jpg',
                'assets/images/HumanoidSol.png',
                //'assets/images/newsletter.jpeg',
                // 'assets/images/sirjustice.jpg',
                // 'assets/images/teamWork.jpg',
                // 'assets/images/trophies.jpg',
                // 'assets/images/roboticschamp1.jpg',
                // 'assets/images/roboticschamp2.jpg',
          ],
        ),
      ),
    );
  }
}
