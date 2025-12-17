import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../model/todo.dart';

class TodoItem extends StatefulWidget {
  final Todo todo;
  Function? onStar;
  Function? onFinished;
  Function? onTap;
  Function? onLongPress;
  TodoItem({
    Key? key,
    required this.todo,
    this.onStar,
    this.onFinished,
    this.onTap,
    this.onLongPress,
  }) : super(key: key);

  @override
  _TodoItemState createState() => _TodoItemState();
}

class _TodoItemState extends State<TodoItem> {
  late Todo _todo;

  @override
  void initState() {
    super.initState();
    _todo = widget.todo;
  }

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: _todo.isFinished ? 0.5 : 1.0,
      child: GestureDetector(
        onTap: () {
          if (widget.onTap != null) {
            widget.onTap!(_todo);
          }
        },
        onLongPress: () {
          if (widget.onLongPress != null) {
            widget.onLongPress!(_todo);
          }
        },
        child: Container(
          margin: EdgeInsets.only(bottom: 10.w),
          padding: EdgeInsets.all(10.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(5.r),
            border: Border(
              left: BorderSide(color: _todo.priority.color, width: 5.w),
            ),
          ),
          child: Column(
            children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: GestureDetector(
                  onTap: () {
                    if (widget.onFinished != null) {
                      widget.onFinished!(_todo);
                    }
                  },
                  child: Image.asset(
                    _todo.isFinished
                        ? 'assets/images/rect_selected.png'
                        : 'assets/images/rect.png',
                    width: 25,
                    height: 25,
                  ),
                ),
                title: Text(_todo.title, style: TextStyle(fontSize: 16.sp)),
                trailing: GestureDetector(
                  onTap: () {
                    if (widget.onStar != null) {
                      widget.onStar!(_todo);
                    }
                  },
                  child: Image.asset(
                    _todo.isStar
                        ? 'assets/images/star.png'
                        : 'assets/images/star_normal.png',
                    width: 25,
                    height: 25,
                  ),
                ),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Image.asset(
                  'assets/images/group.png',
                  width: 25,
                  height: 25,
                ),
                title: Text(
                  _todo.timeString,
                  style: TextStyle(fontSize: 14.sp),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
