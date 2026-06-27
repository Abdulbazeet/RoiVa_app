import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

String _formatWeight(double value) {
  return value % 1 == 0 ? value.toStringAsFixed(0) : value.toStringAsFixed(1);
}

String _formatSignedWeightDifference(double value) {
  final formattedValue = _formatWeight(value.abs());
  if (value > 0) {
    return '+$formattedValue';
  }
  if (value < 0) {
    return '-$formattedValue';
  }
  return '0';
}

Widget healthTrack({
  required BuildContext context,
  required Function? reduce,
  required Function? increase,
  required int glassOfWater,
  required double weight,
  required double previousWeight,
  required double weightDifference,
  required Function() showModal,
}) {
  final formattedDifference = _formatSignedWeightDifference(weightDifference);

  return Row(
    children: [
      /// Water Intake
      Expanded(
        child: Container(
          height: 190,
          padding: EdgeInsets.all(10),
          alignment: .center,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface.withValues(blue: .25),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisAlignment: .center,
            children: [
              Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  SvgPicture.asset(
                    'assets/svgs/water.svg',
                    height: 30,
                    colorFilter: ColorFilter.mode(
                      Theme.of(context).colorScheme.primary,
                      BlendMode.srcIn,
                    ),
                  ),
                  Text(
                    "$glassOfWater / 8 glasses",
                    style: TextStyle(
                      fontSize: 12,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              SizedBox(
                height: 70,
                width: 70,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: SizedBox(
                        child: CircularProgressIndicator(
                          strokeWidth: 10,
                          value: (glassOfWater / 8).clamp(0.0, 1.0),
                          backgroundColor: Theme.of(
                            context,
                          ).colorScheme.primary.withValues(alpha: .2),

                          year2023: false,
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.center,
                      child: Text(
                        '${(glassOfWater / 8 * 100).round()}%',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: .center,
                children: [
                  ElevatedButton(
                    onPressed: () => reduce!(),

                    //  glassOfWater > 0
                    //     ? () {
                    //         setState(() {
                    //           if (glassOfWater > 0) {
                    //             glassOfWater--;
                    //           }
                    //         });
                    //       }
                    //     : null,
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      shape: CircleBorder(),
                      padding: EdgeInsets.all(10),
                    ),
                    child: Icon(Icons.remove),
                  ),
                  SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () => increase!(),

                    // glassOfWater < 8
                    //     ? () {
                    //         setState(() {
                    //           if (glassOfWater < 8) {
                    //             glassOfWater++;
                    //           }
                    //         });
                    //       }
                    //     : null,
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      shape: CircleBorder(),
                      padding: EdgeInsets.all(10),
                    ),
                    child: Icon(Icons.add),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      SizedBox(width: 20),

      /// Weight Tracking
      Expanded(
        child: Container(
          height: 190,
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Theme.of(context).colorScheme.surface.withValues(blue: .25),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: .spaceBetween,

                children: [
                  SvgPicture.asset(
                    'assets/svgs/body.svg',
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      Theme.of(context).colorScheme.primary,
                      BlendMode.srcIn,
                    ),
                  ),
                  Text(
                    "$formattedDifference kg",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Text(
                    'Current Weight',
                    textAlign: .left,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: .bold,
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: .70),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: .center,
                crossAxisAlignment: .start,
                children: [
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: weight.toString(),
                          style: Theme.of(
                            context,
                          ).textTheme.headlineSmall?.copyWith(fontSize: 30),
                        ),
                        TextSpan(
                          text: ' kg',
                          style: TextStyle(
                            color: Theme.of(
                              context,
                            ).colorScheme.onSurface.withValues(alpha: .70),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (previousWeight > 0 && previousWeight != weight)
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: _formatWeight(previousWeight),
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  fontSize: 12,
                                  // decorationStyle: TextDecorationStyle.dashed,
                                  decoration: TextDecoration.lineThrough,
                                ),
                          ),
                          TextSpan(
                            text: ' kg',
                            style: TextStyle(
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurface.withValues(alpha: .70),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),

              SizedBox(height: 10),
              ElevatedButton(
                onPressed: showModal,
                child: Text('Update Weight'),
              ),
            ],
          ),
        ),
      ),
    ],
  );
}
