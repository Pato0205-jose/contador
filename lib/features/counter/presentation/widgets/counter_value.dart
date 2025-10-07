
import 'package:flutter/material.dart';
import 'package:pato/core/theme/text_styles.dart';

class CounterValue extends StatelessWidget {
  final int count;
  const CounterValue({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return Text(
      '$count',
      style: AppTextStyles.counterNumber,
    );
  }
}
