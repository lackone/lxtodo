import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import '../routes/routes.dart';

class Register extends StatefulWidget {
  Register({Key? key}) : super(key: key);

  @override
  _RegisterState createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final _usernameFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();
  final _repasswordFocusNode = FocusNode();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _repasswordController = TextEditingController();
  final _picker = ImagePicker();
  File? _image;

  bool _canRegister = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _usernameFocusNode.dispose();
    _passwordFocusNode.dispose();
    _repasswordFocusNode.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _repasswordController.dispose();
    super.dispose();
  }

  void _getImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  void _checkRegister(_) {
    var isValid =
        _usernameController.text.length >= 6 &&
        _passwordController.text.length >= 6 &&
        _passwordController.text == _repasswordController.text;

    setState(() {
      _canRegister = isValid;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _usernameFocusNode.unfocus(); // 用户名框失去焦点
        _passwordFocusNode.unfocus(); // 密码框失去焦点
        _repasswordFocusNode.unfocus(); // 确认密码框失去焦点
        FocusManager.instance.primaryFocus?.unfocus(); // 收起键盘
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxHeight: ScreenUtil().screenHeight),
              child: Column(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        _getImage();
                      },
                      child: FractionallySizedBox(
                        widthFactor: 0.4,
                        heightFactor: 0.4,
                        child: Stack(
                          alignment: Alignment.center,
                          fit: StackFit.expand,
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.transparent,
                              radius: 48,
                              backgroundImage: _image != null ? FileImage(_image!) : AssetImage('assets/images/default_avatar.png'),
                            ),
                            Positioned(
                              right: 0,
                              top: 0,
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(17),
                                  ),
                                  color: Color.fromARGB(255, 80, 210, 194),
                                ),
                                child: Icon(
                                  Icons.add,
                                  size: 34,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Column(
                        children: [
                          TextField(
                            controller: _usernameController,
                            decoration: InputDecoration(
                              labelText: '用户名',
                              hintText: '请输入用户名,大于等于6位',
                            ),
                            focusNode: _usernameFocusNode,
                            textInputAction: TextInputAction.next,
                            onChanged: _checkRegister,
                          ),
                          TextField(
                            controller: _passwordController,
                            decoration: InputDecoration(
                              labelText: '密码',
                              hintText: '请输入密码,大于等于6位',
                            ),
                            obscureText: true,
                            focusNode: _passwordFocusNode,
                            textInputAction: TextInputAction.next,
                            onChanged: _checkRegister,
                          ),
                          TextField(
                            controller: _repasswordController,
                            decoration: InputDecoration(
                              labelText: '确认密码',
                              hintText: '请输入确认密码,两次密码一致',
                            ),
                            obscureText: true,
                            focusNode: _repasswordFocusNode,
                            textInputAction: TextInputAction.next,
                            onChanged: _checkRegister,
                          ),
                          SizedBox(height: 20.h),
                          TextButton(
                            style: TextButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(0.r),
                              ),
                              minimumSize: Size(double.infinity, 48.h),
                              backgroundColor: Color.fromRGBO(69, 202, 181, 1),
                              disabledBackgroundColor: Color.fromRGBO(
                                69,
                                202,
                                181,
                                0.5,
                              ),
                            ),
                            onPressed: _canRegister ? () {} : null,
                            child: Text(
                              "注册",
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          SizedBox(height: 20.h),
                          TextButton(
                            onPressed: () {
                              Navigator.pushNamed(context, LOGIN);
                            },
                            child: Text(
                              "已有账号？直接登录",
                              style: TextStyle(
                                fontSize: 16.sp,
                                color: Colors.grey[800],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
