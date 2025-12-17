import 'package:flutter/material.dart';

class MyAlertDialog extends StatefulWidget {
  String? title;
  String? content;
  Function? onCancel;
  Function? onConfirm;

  MyAlertDialog({Key? key, this.title, this.content, this.onCancel, this.onConfirm}) : super(key: key);

  @override
  _MyAlertDialogState createState() => _MyAlertDialogState();
}

class _MyAlertDialogState extends State<MyAlertDialog> {
  late String? _title;
  late String? _content;
  Function? _onCancel;
  Function? _onConfirm;

  @override
  void initState() {
    super.initState();
    _title = widget.title;
    _content = widget.content;
    _onCancel = widget.onCancel;
    _onConfirm = widget.onConfirm;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(_title ?? ''),
      content: Text(_content ?? ''),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
            if (_onCancel != null) {
              _onCancel?.call();
            }
          },
          child: Text('取消'),
        ),
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
            if (_onConfirm != null) {
              _onConfirm?.call();
            }
          },
          child: Text('确定'),
        ),
      ],
    );
  }
}
