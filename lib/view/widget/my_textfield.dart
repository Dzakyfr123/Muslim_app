import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  final String textHint;
  final IconData icon;

  const MyTextField({
    Key? key,
    required this.textHint,
    required this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: TextField(
        decoration: InputDecoration(

          hintText: textHint,
          filled: true,
          fillColor: Colors.grey.shade300,
          prefixIcon: Icon(icon),
          enabledBorder: OutlineInputBorder(            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: Colors.grey.shade300,
            )
          ),
          contentPadding: EdgeInsets.symmetric(vertical: 24)
        ),
      ),
    );
  }
}
