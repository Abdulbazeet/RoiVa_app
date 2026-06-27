import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:oviora/config/enums.dart';
import 'package:oviora/features/insights/notifier/insights_notifier.dart';

class CycleFullHistory extends ConsumerStatefulWidget {
  const CycleFullHistory({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _CycleFullHistoryState();
}

class _CycleFullHistoryState extends ConsumerState<CycleFullHistory> {
  @override
  Widget build(BuildContext context) {
    var history = ref.watch(cycleHistoryProvider(TimePeriod.allTime));
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                Row(
                  //   mainAxisAlignment: .spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        context.pop();
                      },
                      child: Icon(
                        Icons.arrow_back_ios,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                    SizedBox(width: 20),
                    Text(
                      'Cycle History',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                      //     textAlign: .center,
                    ),
                  ],
                ),
                SizedBox(height: 20),

                history.when(
                  data: (data) => Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Theme.of(
                        context,
                      ).colorScheme.surface.withValues(blue: .25),
                    ),
                    child: ListView.separated(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      separatorBuilder: (context, index) => Divider(
                        color: Theme.of(
                          context,
                        ).colorScheme.primary.withValues(alpha: .25),
                      ),
                      itemCount: data.length,
                      itemBuilder: (context, index) => Container(
                        padding: EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: .start,
                              children: [
                                Text(
                                  "${DateFormat('MMMM d').format(data[index].startDate)} - ${DateFormat('MMMM d').format(data[index].endDate)}",
                                  // 'MARCH 20 - APRIL 7',
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(fontWeight: .bold),
                                ),
                                SizedBox(height: 5),
                                Text(
                                  "${DateFormat('yyyy').format(data[index].endDate)} ",
                                  style: TextStyle(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurface
                                        .withValues(alpha: .75),
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                Text(
                                  '${data[index].duration} ${data[index].duration > 1 ? 'days' : 'day'}',
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(fontWeight: .bold),
                                ),
                                Text(
                                  'Duration',
                                  style: TextStyle(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSurface
                                        .withValues(alpha: .75),
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  error: (e, s) => Text('Error loading cycle history'),
                  loading: () => CircularProgressIndicator(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
