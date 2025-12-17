import 'package:flutter/material.dart';

class Reporter extends StatefulWidget {
  Reporter({Key? key}) : super(key: key);

  @override
  _ReporterState createState() => _ReporterState();
}

class _ReporterState extends State<Reporter> {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Reporter'));
  }
}
