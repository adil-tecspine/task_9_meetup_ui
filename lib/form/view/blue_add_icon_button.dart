import 'package:flutter/material.dart';
import 'package:task_9_meetup_ui/utils/dimens.dart';

class BlueAddIconButton extends StatelessWidget {
  const BlueAddIconButton({this.needSmallerSize = false, super.key});

  final bool needSmallerSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: needSmallerSize
          ? const EdgeInsets.all(Dimens.s28)
          : const EdgeInsets.all(Dimens.s12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color.fromRGBO(11, 115, 202, 1),
            Color.fromRGBO(3, 169, 244, 1),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),

        shape: BoxShape.circle,
      ),
      child: Icon(Icons.add, color: Colors.white, size: 20),
    );
  }
}
