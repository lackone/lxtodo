import 'package:flutter/material.dart';

class Keepalive extends StatefulWidget {
  Widget child;
  Keepalive({Key? key, required this.child}) : super(key: key);

  @override
  _KeepaliveState createState() => _KeepaliveState();
}

class _KeepaliveState extends State<Keepalive>
    with AutomaticKeepAliveClientMixin {
  @override
  Widget build(BuildContext context) {
    return widget.child;
  }

  @override
  bool get wantKeepAlive => true;
}
