import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oviora/features/learn/widget/learn_category.dart';

class Learn extends ConsumerStatefulWidget {
  const Learn({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _LearnState();
}

class _LearnState extends ConsumerState<Learn> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                'Learn',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Learn, grow and take charge of \nyour PCOS journey',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: .6),
                  fontSize: 12,
                ),
              ),
              SizedBox(height: 20),

              Text(
                'Categories',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: .bold),
              ),

              SizedBox(height: 20),
              learnCategory(context: context),
            ],
          ),
        ),
      ),
    );
  }
}
