import 'package:flutter/material.dart';

class WhiteCloseIconButton extends StatelessWidget {
  const WhiteCloseIconButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(46, 0, 0, 0),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Icon(
        Icons.close,
        color: Color.fromRGBO(11, 115, 202, 1),
        size: 20,
      ),
    );
  }
}
