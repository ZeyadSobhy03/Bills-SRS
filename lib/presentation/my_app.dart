

import 'package:material_ui/material_ui.dart';
import 'package:project/core/resources/routes/routes_manger.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner:  false,
      initialRoute: RoutesManger.mainLayout,
      onGenerateRoute: RoutesManger.router,


    );
  }
}
