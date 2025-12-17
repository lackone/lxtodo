import 'package:flutter/material.dart';
import '../ext/date_time.dart';
import 'package:uuid/uuid.dart';

class Todo {
  final String id; //ID
  String title; //标题
  String desc; //描述
  DateTime? date; //日期
  TimeOfDay startTime; //开始时间
  TimeOfDay endTime; //结束时间
  bool isFinished; //是否完成
  bool isStar; //是否星标

  Priority priority; //优先级

  Location location; //位置

  Todo({
    String? id,
    this.title = "",
    this.desc = "",
    this.date,
    this.startTime = const TimeOfDay(hour: 0, minute: 0),
    this.endTime = const TimeOfDay(hour: 0, minute: 0),
    this.isFinished = false,
    this.isStar = false,
    this.priority = Priority.Unspecific,
    this.location = const Location(),
  }) : id = id ?? generateId() {
    date ??= DateTime.now().dayTime;
  }

  static final Uuid _uuid = Uuid();

  static String generateId() {
    return _uuid.v4();
  }

  String get timeString {
    String dateString = date?.compareTo(DateTime.now()) == 0
        ? '今天'
        : '${date?.year}-${date?.month}-${date?.day}';

    return '$dateString ${startTime.hour}:${startTime.minute} - ${endTime.hour}:${endTime.minute}';
  }
}

class Location {
  final double lat;
  final double lng;
  final String desc; // 位置描述

  const Location({this.lat = 0, this.lng = 0, this.desc = ""});

  Location.fromDesc(this.desc) : lat = 0, lng = 0;
}

class Priority {
  final int value; // 优先级值
  final String desc; // 优先级描述
  final Color color; // 优先级颜色

  const Priority._(this.value, this.desc, this.color);

  @override
  bool operator ==(other) {
    return (other is Priority && other.value == value) || other == value;
  }

  //重载==运算符必须同时重载 hashCode
  @override
  int get hashCode => value;

  //谁的 value 值更小，谁的优先级就更高
  bool isHigher(Priority other) {
    return other.value > value;
  }

  //支持用整型值创建 Priority 对象
  factory Priority(int priority) {
    return values.firstWhere((e) => e.value == priority, orElse: () => Low);
  }

  // 定义优先级的常量
  static const Priority High = Priority._(0, '高优先级', Color(0xFFE53B3B));
  static const Priority Medium = Priority._(1, '中优先级', Color(0xFFFF9400));
  static const Priority Low = Priority._(2, '低优先级', Color(0xFF14D4F4));
  static const Priority Unspecific = Priority._(3, '无优先级', Color(0xFF50D2C2));

  static const List<Priority> values = [High, Medium, Low, Unspecific];
}
