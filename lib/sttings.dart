import 'package:flutter/material.dart';

Widget buildElevatedButton({
  required VoidCallback onPressed,
  required String text,
}) {
  return ElevatedButton(onPressed: onPressed, child: Text(text));
}
