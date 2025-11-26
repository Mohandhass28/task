import 'package:flutter/material.dart';

class InputFieldWidfet extends StatefulWidget {
  const InputFieldWidfet({
    super.key,
    required this.title,
    required this.controller,
    this.prefixIcon,
    this.suffixIcon,
    this.maxLines,
  });

  final String title;
  final TextEditingController controller;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final int? maxLines;
  @override
  State<InputFieldWidfet> createState() => _InputFieldWidfetState();
}

class _InputFieldWidfetState extends State<InputFieldWidfet> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      spacing: 14,
      children: [
        Text(
          widget.title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        TextFormField(
          maxLines: widget.maxLines,
          controller: widget.controller,
          onChanged: (value) {
            setState(() {});
          },
          decoration: InputDecoration(
            counterText: widget.maxLines != null
                ? "${widget.controller.text.length.toString()}/300"
                : null,
            prefixIcon: widget.prefixIcon,

            hintMaxLines: widget.maxLines != null ? 300 : null,
            suffixIcon: widget.suffixIcon,
            filled: true,
            fillColor: Colors.white,
            hintText: "Please Type",
            border: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(24),
            ),
          ),
        ),
      ],
    );
  }
}
