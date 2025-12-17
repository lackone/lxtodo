import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'pages/todo_entry.dart';
import 'pages/login.dart';
import 'routes/routes.dart';

class MyApp extends StatefulWidget {
  MyApp({Key? key}) : super(key: key);

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          localizationsDelegates: [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: [const Locale('en'), const Locale('zh', 'CN')],
          debugShowCheckedModeBanner: false,
          title: '老徐的TODO',
          theme: ThemeData(primarySwatch: Colors.blue),
          //routes: routes,
          initialRoute: TODO_ENTRY,
          onGenerateRoute: onGenerateRoute,
        );
      },
    );
  }
}
