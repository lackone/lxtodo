import 'package:flutter/material.dart';

import '../pages/about.dart';
import '../pages/calendar.dart';
import '../pages/login.dart';
import '../pages/register.dart';
import '../pages/reporter.dart';
import '../pages/todo_edit.dart';
import '../pages/todo_entry.dart';
import '../pages/todo_list.dart';

const LOGIN = '/login';
const REGISTER = '/register';
const ABOUT = '/about';
const CALENDAR = '/calendar';
const TODO_LIST = '/todo_list';
const TODO_ENTRY = '/todo_entry';
const REPORTER = '/reporter';
const TODO_EDIT = '/todo_edit';

final routes = {
  LOGIN: (context, {arguments}) => Login(),
  REGISTER: (context, {arguments}) => Register(),
  ABOUT: (context, {arguments}) => About(),
  CALENDAR: (context, {arguments}) => Calendar(),
  TODO_LIST: (context, {arguments}) => TodoList(),
  TODO_ENTRY: (context, {arguments}) => TodoEntry(),
  REPORTER: (context, {arguments}) => Reporter(),
  TODO_EDIT: (context, {arguments}) => TodoEdit(arguments: arguments),
};

var onGenerateRoute = (RouteSettings settings) {
  final name = settings.name;
  final arguments = settings.arguments;
  final route = routes[name];
  if (route != null) {
    if (arguments != null) {
      return PageRouteBuilder(
        // 有参数路由
        settings: settings,
        pageBuilder: (context, animation, secondaryAnimation) =>
            route(context, arguments: arguments),
        transitionsBuilder: (context, animation, secondaryAnimation, child) =>
            FadeTransition(opacity: animation, child: child),
      );
    }
    return PageRouteBuilder(
      // 无参数路由
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => route(context),
      transitionsBuilder: (context, animation, secondaryAnimation, child) =>
          FadeTransition(opacity: animation, child: child),
    );
  }

  return null;
};
