import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class NotFoundPage extends StatelessWidget {
  const NotFoundPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('404 - Page Not Found')));
  }
}
