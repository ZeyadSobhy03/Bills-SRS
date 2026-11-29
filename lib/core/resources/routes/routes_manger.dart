import 'package:material_ui/material_ui.dart';
import 'package:project/presentation/main_layout/main_layout.dart';

class RoutesManger {
  static const String mainLayout = '/mainLayout';

static  Route router(RouteSettings settings) {
    switch (settings.name) {
      case mainLayout:
        return MaterialPageRoute(builder: (context) => MainLayout());
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('No Route Found'))),
        );
    }
  }
}
