import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:oviora/config/utils.dart';

Widget dashboardEmoji({required BuildContext context}) {
  return Container(
    padding: EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surface.withValues(blue: .25),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Column(
      children: [
        Row(
          children: [
            SvgPicture.asset(
              'assets/svgs/smile.svg',
              height: 30,
              colorFilter: ColorFilter.mode(
                Theme.of(context).colorScheme.primary,
                BlendMode.srcIn,
              ),
            ),
            SizedBox(width: 10),
            Text(
              'Log your emotions',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontWeight: .bold),
            ),
          ],
        ),
        SizedBox(height: 10),
        SizedBox(
          height: 80,
          child: ListView.builder(
            itemCount: 5,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            scrollDirection: .horizontal,

            itemBuilder: (context, index) {
              var emojis = Utils.emotions[index]['emotion'];
              var labels = Utils.emotions[index]['label'];

              return Container(
                width: 70,
                padding: EdgeInsets.all(10),
                margin: EdgeInsets.only(right: 10),

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(emojis, style: Theme.of(context).textTheme.bodyMedium),
                    SizedBox(height: 5),
                    Text(labels, style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    ),
  );
}
