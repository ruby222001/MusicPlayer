// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class NeuBox extends StatelessWidget {
  final Widget? child;

  const NeuBox({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.background,
          boxShadow: [
            BoxShadow(
                color: Colors.grey.shade500,
                blurRadius: 2,
                offset: const Offset(1, 1)),
            const BoxShadow(
                color: Colors.white, blurRadius: 2, offset: Offset(-1, -1))
          ]),
      padding: const EdgeInsets.all(12),
      child: child,
    );
  }
}
