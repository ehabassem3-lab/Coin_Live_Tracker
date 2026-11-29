 import 'package:material_ui/material_ui.dart';
import 'core/di/injection_container.dart' as di;
Future <void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
 await di.init(baseUrl: 'tessst') ;
  runApp(const MyApp());

    
 }

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Coin Live Tracker',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const Scaffold(
        body: Center(
          child: Text('Coin Live Tracker'),
        ),
      ),
    );
  }
}