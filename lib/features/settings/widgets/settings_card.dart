import 'package:flutter/material.dart';

Widget settingsCard({
  required BuildContext context,
  required String title,
  required String text,
  required IconData icon,
  required Function() onTap,
}) {
  return SizedBox(
    height: 40,
    child: Row(
      children: [
        Icon(icon),
        SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 11,
                  color: Colors.white70,
                ),
              ),
              Text(
                text,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 12,
                  //   color: Colors.white70,
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 10),
        // ElevatedButton(
        //   onPressed: onTap,

        //  style: ElevatedButton.styleFrom(
        //     //  shape: CircleBorder(),
        //     padding: EdgeInsets.all(5),
        //     minimumSize: Size(40, 30),
        //     backgroundColor: Theme.of(context).colorScheme.primary,
        //   ),
        //   child: Text(
        //     'Edit',
        //     style: Theme.of(
        //       context,
        //     ).textTheme.bodyMedium?.copyWith(fontSize: 12, color: Colors.white),
        //   ),
        // ),
      ],
    ),
  );
}
