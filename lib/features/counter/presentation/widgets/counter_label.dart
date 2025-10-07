
import 'package:flutter/material.dart';
import 'package:pato/core/theme/text_styles.dart';

class CounterLabel extends StatelessWidget {
  final int count;
  const CounterLabel({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return Text(
      count == 1 ? 'click...' : 'clicks...',
      style: AppTextStyles.counterLabel,
    );
  }
}
