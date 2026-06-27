import 'package:flutter/material.dart';

Widget symptomsWidget({
  required BuildContext context,
  required title,
  required description,
  required String number,
  required Widget child,
}) {
  return Row(
    crossAxisAlignment: .start,
    children: [
      CircleAvatar(
        child: Text(
          number,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(fontWeight: .bold, fontSize: 12),
        ),
      ),
      SizedBox(width: 10),
      Expanded(
        child: Column(
          crossAxisAlignment: .start,
          children: [
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontWeight: .bold, fontSize: 12),
            ),
            Text(
              description,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 12,
                color: Colors.white70,
              ),
            ),
            SizedBox(height: 5),
            Text(
              'You may notice:',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 12,
                color: Colors.white70,
              ),
            ),

            child,
          ],
        ),
      ),
    ],
  );
}
