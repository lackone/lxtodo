import 'package:flutter/services.dart';

import '../model/todo.dart';

class PlatformChannel {
  static const MethodChannel _channel = MethodChannel('platform_channel');

  static Future<Location> getLocation() async {
    final Map<dynamic, dynamic> locationMap = await _channel.invokeMethod('getCurrentLocation');
    return Location(
      lat: double.parse(locationMap['latitude']),
      lng: double.parse(locationMap['longitude']),
      desc: locationMap['description'],
    );
  }
}