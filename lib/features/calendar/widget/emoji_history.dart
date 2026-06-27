import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:oviora/model/daily_log.dart';
import 'package:timeline_tile/timeline_tile.dart';

Widget emojiHistory({
  required BuildContext context,
  required List<EmojiInfo>? emojiHistory,
}) {
  return Container(
    width: double.infinity,
    padding: EdgeInsets.all(15),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      color: Theme.of(context).colorScheme.surface.withValues(blue: .25),
    ),
    child: Column(
      crossAxisAlignment: .start,
      children: [
        Row(
          children: [
            SvgPicture.asset(
              'assets/svgs/smile.svg',
              height: 24,
              colorFilter: ColorFilter.mode(
                Theme.of(context).colorScheme.primary,
                BlendMode.srcIn,
              ),
            ),
            SizedBox(width: 10),
            Text(
              'Mood Timeline',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontWeight: .bold),
            ),
          ],
        ),
        SizedBox(height: 10),
        (emojiHistory == null || emojiHistory.isEmpty)
            ? Center(
                child: Text(
                  'No notes were logged on this day',
                  textAlign: .center,
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: .75),
                    fontSize: 12,
                  ),
                ),
              )
            : ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: emojiHistory.length,
                itemBuilder: (context, index) {
                  final mood = emojiHistory[index];
                  final isStart = index == 0;
                  final isEnd = index == emojiHistory.length - 1;
                  final logTime = mood.timestamp ?? DateTime.now();

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: TimelineTile(
                      alignment: TimelineAlign.manual,
                      lineXY: .20,
                      isFirst: isStart,
                      isLast: isEnd,
                      indicatorStyle: IndicatorStyle(
                        width: 40,
                        height: 40,
                        indicator: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Theme.of(
                              context,
                            ).colorScheme.primary.withValues(alpha: .18),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                          child: Text(
                            mood.emoji ?? '',
                            style: TextStyle(fontSize: 20),
                          ),
                        ),
                      ),
                      beforeLineStyle: LineStyle(
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withValues(alpha: .20),
                        thickness: 2,
                      ),
                      afterLineStyle: LineStyle(
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withValues(alpha: .20),
                        thickness: 2,
                      ),
                      startChild: Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              DateFormat('h:mm').format(logTime),
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSurface,
                                    fontSize: 12,
                                  ),
                            ),
                            Text(
                              DateFormat('a').format(logTime),
                              textAlign: .center,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    fontSize: 10,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurface
                                        .withValues(alpha: .55),
                                  ),
                            ),
                          ],
                        ),
                      ),
                      endChild: Container(
                        margin: const EdgeInsets.only(left: 12, bottom: 6),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: Theme.of(
                            context,
                          ).colorScheme.surface.withValues(blue: .2),
                          border: Border.all(
                            color: Theme.of(
                              context,
                            ).colorScheme.primary.withValues(alpha: .2),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              mood.Label ?? 'No label',
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: Theme.of(
                                      context,
                                    ).colorScheme.onSurface,
                                  ),
                            ),
                            if ((mood.note ?? '').trim().isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  mood.note!.trim(),
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSurface
                                            .withValues(alpha: .7),
                                      ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),

        // history is  not empty
      ],
    ),
  );
}
