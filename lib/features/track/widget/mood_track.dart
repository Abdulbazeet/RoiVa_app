import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:oviora/config/utils.dart';
import 'package:oviora/model/daily_log.dart';
import 'package:timeline_tile/timeline_tile.dart';

Widget moodTrack({
  required BuildContext context,
  required List<EmojiInfo> emojiInfoList,
  required int? emojiIndex,
  required TextEditingController moodNoteController,
  required VoidCallback onLogMood,
}) {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.surface.withValues(blue: .25),
      borderRadius: BorderRadius.circular(10),
    ),
    padding: EdgeInsets.all(15),
    child: Column(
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
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: .bold,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        if (emojiInfoList.isEmpty) ...[
          Center(
            child: Text(
              'Click button below to log your emotions and thoughts for the moment.',
              style: TextStyle(
                fontSize: 12,

                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: .75),
              ),
              textAlign: .center,
            ),
          ),
        ],
        if (emojiInfoList.isNotEmpty) ...[
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: emojiInfoList.length,
            itemBuilder: (context, index) {
              final mood = emojiInfoList[index];
              final isStart = index == 0;
              final isEnd = index == emojiInfoList.length - 1;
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
                                color: Theme.of(context).colorScheme.onSurface,
                                fontSize: 12,
                              ),
                        ),
                        Text(
                          DateFormat('a').format(logTime),
                          textAlign: .center,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                fontSize: 10,
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurface.withValues(alpha: .55),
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
                                color: Theme.of(context).colorScheme.onSurface,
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
        ],
        SizedBox(height: 10),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                isScrollControlled: true,

                backgroundColor: Theme.of(
                  context,
                ).colorScheme.surface.withValues(blue: .25),
                builder: (context) {
                  return StatefulBuilder(
                    builder: (context, innerState) {
                      final keyboardInset = MediaQuery.of(
                        context,
                      ).viewInsets.bottom;

                      return AnimatedPadding(
                        duration: const Duration(milliseconds: 200),
                        curve: Curves.easeOut,
                        padding: EdgeInsets.only(
                          left: 10,
                          right: 10,
                          top: 10,
                          bottom: keyboardInset + 10,
                        ),
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Log your feelings',
                                    style: Theme.of(context).textTheme.bodyLarge
                                        ?.copyWith(fontWeight: .bold),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      final selectedEmojiIndex = emojiIndex;
                                      final noteText = moodNoteController.text
                                          .trim();

                                      FocusScope.of(context).unfocus();
                                      Navigator.pop(context);
                                      if (selectedEmojiIndex != null) {
                                        final newEmojiInfo = EmojiInfo(
                                          Label: Utils
                                              .emotions[selectedEmojiIndex]['label']!,
                                          emoji: Utils
                                              .emotions[selectedEmojiIndex]['emotion']!,
                                          note: noteText.isEmpty
                                              ? null
                                              : noteText,
                                          timestamp: DateTime.now(),
                                        );
                                        emojiInfoList.add(newEmojiInfo);
                                      }

                                      emojiIndex = null;
                                      moodNoteController.value =
                                          const TextEditingValue();
                                      onLogMood();
                                    },
                                    child: Text('Done'),
                                  ),
                                ],
                              ),
                              SizedBox(height: 10),
                              GridView.builder(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                gridDelegate:
                                    SliverGridDelegateWithMaxCrossAxisExtent(
                                      maxCrossAxisExtent: 65,
                                      mainAxisSpacing: 20,
                                      crossAxisSpacing: 20,
                                      childAspectRatio: .90,
                                    ),
                                itemCount: Utils.emotions.length,
                                itemBuilder: (context, index) {
                                  bool isSelected = index == emojiIndex;
                                  return GestureDetector(
                                    onTap: () {
                                      innerState(() {
                                        if (isSelected) {
                                          emojiIndex = null;
                                        } else {
                                          emojiIndex = index;
                                        }
                                      });
                                    },
                                    child: Container(
                                      alignment: .center,
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? Theme.of(
                                                context,
                                              ).colorScheme.primary
                                            : Colors.transparent,
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      child: Column(
                                        mainAxisSize: .min,
                                        children: [
                                          Text(
                                            Utils.emotions[index]['emotion']!,
                                          ),
                                          Text(
                                            Utils.emotions[index]['label']!,
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall
                                                ?.copyWith(
                                                  color: Theme.of(
                                                    context,
                                                  ).colorScheme.onSurface,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                              SizedBox(height: 10),
                              Row(
                                children: [
                                  Expanded(
                                    child: TextField(
                                      controller: moodNoteController,
                                      minLines: 4,
                                      maxLines: null,
                                      textInputAction: TextInputAction.newline,
                                      decoration: InputDecoration(
                                        hintText:
                                            'Write a few thoughts on how your day is going...',
                                        hintStyle: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .onSurface
                                                  .withValues(alpha: .5),
                                            ),
                                      ),
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            color: Theme.of(
                                              context,
                                            ).colorScheme.onSurface,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              );
            },
            child: Text('Log how you feel'),
          ),
        ),
      ],
    ),
  );
}
