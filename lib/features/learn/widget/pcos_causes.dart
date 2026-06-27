import 'package:flutter/material.dart';

Widget pcosCauses({
  required BuildContext context,
  required title,
  required description,
  required String number,
  String? heading,
  Widget? child,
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
            heading != null
                ? Text(
                    heading,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 12,
                      color: Colors.white70,
                    ),
                  )
                : SizedBox.shrink(),

            (child ?? SizedBox.shrink()),
          ],
        ),
      ),
    ],
  );
}
