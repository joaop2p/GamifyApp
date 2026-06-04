import 'package:flutter/material.dart';

class DefaultCard extends Container {
  DefaultCard({super.key, required Widget child})
      : super(
          width: double.infinity,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFF07111B),
            borderRadius: BorderRadius.circular(8),
          ),
          child: child,
        );
}