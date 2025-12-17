import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../ext/time_of_day.dart';
import '../ext/date_time.dart';
import '../model/todo.dart';
import '../platform_channel/platform_channel.dart';
import '../routes/route_param.dart';

class TodoEdit extends StatefulWidget {
  final Map? arguments;
  Function? onAdded;

  TodoEdit({Key? key, this.arguments, this.onAdded}) : super(key: key);

  @override
  _TodoEditState createState() => _TodoEditState();
}

class _OpenTypeConfig {
  final String title;
  final IconData icon;
  final Function onPressed;

  _OpenTypeConfig({
    required this.title,
    required this.icon,
    required this.onPressed,
  });
}

class _TodoEditState extends State<TodoEdit> {
  Todo? _todo;
  TodoOpenType? _openType;
  late Map _openTypeConfigMap;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _startTimeController = TextEditingController();
  final TextEditingController _endTimeController = TextEditingController();
  final TextEditingController _priorityController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _openTypeConfigMap = {
      TodoOpenType.PREVIEW: _OpenTypeConfig(
        title: '预览',
        icon: Icons.edit,
        onPressed: _edit,
      ),
      TodoOpenType.EDIT: _OpenTypeConfig(
        title: '编辑',
        icon: Icons.check,
        onPressed: _submit,
      ),
      TodoOpenType.ADD: _OpenTypeConfig(
        title: '添加',
        icon: Icons.check,
        onPressed: _added,
      ),
    };
    _initData();

    _dateController.text = _todo?.date?.dateString ?? '';
    _startTimeController.text = _todo?.startTime.timeString ?? '';
    _endTimeController.text = _todo?.endTime.timeString ?? '';
    _priorityController.text = _todo?.priority.desc ?? '';
    _locationController.text = _todo?.location.desc ?? '';
  }

  @override
  void dispose() {
    _dateController.dispose();
    _startTimeController.dispose();
    _endTimeController.dispose();
    _priorityController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(TodoEdit oldWidget) {
    super.didUpdateWidget(oldWidget);
    _initData();
  }

  void _initData() {
    if (widget.arguments != null) {
      _todo = widget.arguments!['todo'] as Todo?;
      _openType = widget.arguments!['open_type'] as TodoOpenType?;
    }
  }

  void _edit() {
    setState(() {
      _openType = TodoOpenType.EDIT;
    });
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      Navigator.of(context).pop(_todo);
    }
  }

  void _added() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      if (widget.onAdded != null) {
        widget.onAdded!(_todo!);
      }
    }
  }

  Widget _buildForm() {
    bool canEdit = _openType != TodoOpenType.PREVIEW;
    return SingleChildScrollView(
      child: IgnorePointer(
        ignoring: !canEdit,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque, // 点击空白区域 unfocus
          onTap: () {
            FocusManager.instance.primaryFocus?.unfocus(); // 点击空白区域 unfocus
          },
          child: Center(
            child: Container(
              padding: EdgeInsets.all(10.w),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      initialValue: _todo?.title,
                      decoration: InputDecoration(
                        labelText: '名称',
                        hintText: '任务名称',
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return '请输入任务名称';
                        }
                        return null;
                      },
                      onSaved: (value) {
                        _todo?.title = value!;
                      },
                    ),
                    SizedBox(height: 20.w),
                    TextFormField(
                      initialValue: _todo?.desc,
                      decoration: InputDecoration(
                        labelText: '描述',
                        hintText: '任务描述',
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return '请输入任务描述';
                        }
                        return null;
                      },
                      onSaved: (value) {
                        _todo?.desc = value!;
                      },
                    ),
                    SizedBox(height: 20.w),
                    TextFormField(
                      controller: _locationController,
                      decoration: InputDecoration(
                        labelText: '地点',
                        hintText: '任务地点',
                      ),
                      onTap: () async {
                        // Location location = await PlatformChannel.getLocation();
                        // setState(() {
                        //   _locationController.text = location.desc;
                        //   _todo?.location = location;
                        // });
                      },
                    ),
                    SizedBox(height: 20.w),
                    TextFormField(
                      controller: _dateController,
                      decoration: InputDecoration(
                        labelText: '日期',
                        hintText: '任务日期',
                      ),
                      onTap: () async {
                        DateTime? pickedDate = await showDatePicker(
                          context: context,
                          initialDate: _todo?.date ?? DateTime.now(),
                          firstDate: DateTime(1970),
                          lastDate: DateTime(2099),
                          initialDatePickerMode: DatePickerMode.day,
                        );
                        if (pickedDate != null) {
                          setState(() {
                            _todo?.date = pickedDate.dayTime;
                            _dateController.text = pickedDate.dateString;
                          });
                        }
                      },
                    ),
                    SizedBox(height: 20.w),
                    Container(
                      width: double.infinity,
                      child: Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _startTimeController,
                              decoration: InputDecoration(
                                labelText: '开始时间',
                                hintText: '开始时间',
                              ),
                              onTap: () async {
                                TimeOfDay? pickedTime = await showTimePicker(
                                  context: context,
                                  initialTime:
                                      _todo?.startTime ??
                                      TimeOfDay(hour: 0, minute: 0),
                                );
                                if (pickedTime != null) {
                                  setState(() {
                                    _todo?.startTime = pickedTime;
                                    _startTimeController.text =
                                        pickedTime.timeString;
                                  });
                                }
                              },
                            ),
                          ),
                          SizedBox(width: 30.w),
                          Expanded(
                            child: TextFormField(
                              controller: _endTimeController,
                              decoration: InputDecoration(
                                labelText: '终止时间',
                                hintText: '终止时间',
                              ),
                              onTap: () async {
                                TimeOfDay? pickedTime = await showTimePicker(
                                  context: context,
                                  initialTime:
                                      _todo?.endTime ??
                                      TimeOfDay(hour: 0, minute: 0),
                                );
                                if (pickedTime != null) {
                                  setState(() {
                                    _todo?.endTime = pickedTime;
                                    _endTimeController.text =
                                        pickedTime.timeString;
                                  });
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20.w),
                    TextFormField(
                      controller: _priorityController,
                      decoration: InputDecoration(
                        labelText: '优先级',
                        hintText: '任务优先级',
                        suffixIcon: PopupMenuButton(
                          icon: Container(
                            alignment: Alignment.center,
                            width: 100.w,
                            height: 50.w,
                            child: Container(
                              height: 5.w,
                              color: _todo?.priority.color ?? Priority.Unspecific.color,
                            ),
                          ),
                          onSelected: (value) {
                            if (_todo?.priority != value) {
                              setState(() {
                                _todo?.priority = value;
                                _priorityController.text = value.desc;
                              });
                            }
                          },
                          itemBuilder: (context) => Priority.values
                              .map(
                                (e) => PopupMenuItem(
                                  value: e,
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 10.w,
                                        height: 10.w,
                                        color: e.color,
                                      ),
                                      SizedBox(width: 10.w),
                                      Text(e.desc),
                                    ],
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_openTypeConfigMap[_openType]!.title),
        backgroundColor: Colors.white,
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              _openTypeConfigMap[_openType]!.onPressed();
            },
            icon: Icon(
              _openTypeConfigMap[_openType]!.icon,
              color: Colors.black87,
            ),
          ),
        ],
      ),
      body: _buildForm(),
    );
  }
}
