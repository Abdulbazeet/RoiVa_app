import 'package:dashed_border/dashed_border.dart';
import 'package:flutter/material.dart';

Widget periodInfo({
  required BuildContext context,
  required String periodType,
  required Color color,
  bool isSpool = false,
}) {
  return Row(
    children: [
      Container(
        height: 25,
        width: 25,
        decoration: BoxDecoration(
          color: isSpool ? Colors.transparent : color,
          shape: BoxShape.circle,
          border: isSpool
              ? DashedBorder(
                  color: Theme.of(context).colorScheme.primary,
                  dashGap: 3,
                )
              : null,
        ),
      ),
      SizedBox(width: 5),
      Text(
        periodType,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          fontSize: 10,
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    ],
  );
}
