import 'package:flutter/material.dart';

Widget manageWidget({
  required BuildContext context,
  required title,
  required description,
  String? number,
  String? heading,
  String? heading2,

  Widget? child,
  Widget? child2,
}) {
  return Row(
    crossAxisAlignment: .start,
    children: [
      if (number != null) ...[
        CircleAvatar(
          child: Text(
            number,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontWeight: .bold, fontSize: 12),
          ),
        ),
        SizedBox(width: 10),
      ],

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
            SizedBox(height: 10),
            heading2 != null
                ? Text(
                    heading2,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 12,
                      color: Colors.white70,
                    ),
                  )
                : SizedBox.shrink(),
            (child2 ?? SizedBox.shrink()),
          ],
        ),
      ),
    ],
  );
}
