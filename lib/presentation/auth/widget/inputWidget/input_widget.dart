import 'package:flutter/material.dart';

class InputWidget extends StatefulWidget {
  const InputWidget({
    super.key,
    required this.obscureText,
    required this.isEmail,
    required this.hintText,
    this.validator,
    required this.controller,
  });

  final bool obscureText;
  final bool isEmail;
  final String hintText;
  final TextEditingController controller;
  final String? Function(String?)? validator;

  @override
  State<InputWidget> createState() => _InputWidgetState();
}

class _InputWidgetState extends State<InputWidget> {
  bool showText = false;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    setState(() {
      showText = true;
    });
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return FormField<String>(
      validator: widget.validator,
      initialValue: widget.controller.text,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      builder: (FormFieldState<String> field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          spreadRadius: 2,
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          spreadRadius: 1,
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: TextFormField(
                      controller: widget.controller,
                      focusNode: _focusNode,
                      onChanged: (value) {
                        field.didChange(value);
                      },
                      decoration: InputDecoration(
                        fillColor: Colors.transparent,
                        filled: true,
                        contentPadding: EdgeInsets.only(
                          left: 80,
                          top: 18,
                          bottom: 18,
                        ),
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        hintText: widget.hintText,
                        suffixIcon: widget.obscureText
                            ? IconButton(
                                onPressed: () {
                                  setState(() {
                                    showText = !showText;
                                  });
                                },
                                icon: Icon(
                                  showText
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                ),
                              )
                            : null,
                      ),
                      obscureText: showText && widget.obscureText,
                    ),
                  ),
                ),
                Positioned(
                  top: -8,
                  bottom: -8,
                  left: 0,
                  width: 75,
                  child: Container(
                    padding: EdgeInsets.symmetric(),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 255, 255, 255),
                      borderRadius: BorderRadius.circular(100),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          spreadRadius: 2,
                          blurRadius: 8,
                          offset: const Offset(0, 0),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Icon(
                        widget.isEmail
                            ? Icons.email_outlined
                            : Icons.lock_outlined,
                        size: 34,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            if (field.hasError)
              Padding(
                padding: const EdgeInsets.only(
                  left: 75,
                  top: 4,
                  right: 16,
                ),
                child: Text(
                  field.errorText ?? '',
                  style: const TextStyle(
                    color: Colors.red,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
