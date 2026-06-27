import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:oviora/config/utils.dart';
import 'package:oviora/model/learn_model.dart';

Widget learnCategory({required BuildContext context}) {
  List<LearnCategory> categories = Utils.learnCategories
      .map((e) => LearnCategory.fromMap(e))
      .toList();

  return GridView.builder(
    gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
      maxCrossAxisExtent: 150,
      childAspectRatio: .72,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
    ),
    shrinkWrap: true,
    physics: NeverScrollableScrollPhysics(),
    itemCount: categories.length,
    itemBuilder: (context, index) {
      navigateToScreen() {
        switch (index) {
          case 0:
            context.push('/pcos-basic');
            break;
          case 1:
            context.push('/fertility');
            break;
          case 2:
            context.push('/nutrition');
            break;
              case 3:
            context.push('/video-library');
            break;

          default:
        }
      }

      return GestureDetector(
        onTap: () {
          navigateToScreen();
        },
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface.withValues(blue: .25),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              CircleAvatar(
                backgroundColor: categories[index].containerColor,
                radius: 20,
                child: Center(
                  child: Icon(
                    categories[index].icon,
                    color: categories[index].iconColor,
                  ),
                ),
              ),
              SizedBox(height: 5),
              Text(
                categories[index].title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: .bold,
                  fontSize: 12,
                ),
                textAlign: .center,
              ),
              SizedBox(height: 5),
              Text(
                categories[index].subtitle,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: .6),
                  fontSize: 12,
                ),
                textAlign: .center,
              ),
            ],
          ),
        ),
      );
    },
  );
}
