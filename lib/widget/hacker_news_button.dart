import 'package:flutter/material.dart';

class HackerNewsButton extends StatelessWidget {
  final String buttonText;
  const HackerNewsButton({super.key, required this.buttonText});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        padding: EdgeInsets.zero,
        minimumSize: const Size(0, 0),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      onPressed: () {},
      child: Text(
        buttonText,
        style: TextStyle(color: Colors.black, fontWeight: FontWeight.w800),
      ),
    );
  }
}
