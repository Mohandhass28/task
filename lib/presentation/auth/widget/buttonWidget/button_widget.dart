import 'package:flutter/material.dart';
import 'package:flutter_task/core/theme/app_color.dart';

class ButtonWidget extends StatefulWidget {
  const ButtonWidget({
    super.key,
    required this.onTap,
    required this.textWidget,
  });

  final Function()? onTap;
  final Widget textWidget;

  @override
  State<ButtonWidget> createState() => _ButtonWidgetState();
}

class _ButtonWidgetState extends State<ButtonWidget> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(
        minimumSize: WidgetStatePropertyAll(
          Size(MediaQuery.of(context).size.width, 55),
        ),
        backgroundColor: WidgetStatePropertyAll(AppColor.primaryColor),
      ),

      onPressed: widget.onTap,
      child: widget.textWidget,
    );
  }
}
