import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:oviora/config/utils.dart';
import 'package:oviora/features/learn/screen/pcos_lesson.dart';
import 'package:oviora/model/pcosEffect_model.dart';
import 'package:oviora/model/videos.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class WhatIsPcos extends StatefulWidget {
  const WhatIsPcos({super.key});

  @override
  State<WhatIsPcos> createState() => _WhatIsPcosState();
}

class _WhatIsPcosState extends State<WhatIsPcos> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'What is PCOS?',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new),
        ),
        centerTitle: false,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                'PCOS Basics',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 12,
                  fontWeight: .bold,
                ),
              ),

              Text(
                '5 mins read   ',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 12,
                  color: Colors.white70,
                ),
              ),
              Center(child: Image.asset("assets/ovaries.png", height: 120)),
              Text(
                'What is PCOS?',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 12,
                  fontWeight: .bold,
                ),
              ),
              Text(
                "Polycystic Ovary Syndrome (PCOS) is a hormonal condition that affects women during their reproductive years.It may affect menstrual cycles, ovulation, fertility, skin health, weight and emotional wellbeing.PCOS is one of the most common hormonal conditions affecting women.",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 12,
                  color: Colors.white70,
                ),
              ),
              SizedBox(height: 10),
              Divider(),
              SizedBox(height: 10),
              Text(
                "Understanding PCOS",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: .bold,
                  fontSize: 12,
                ),
              ),
              Text(
                "PCOS occurs when hormone levels become imbalanced. These hormonal changes can affect how the ovaries function and may interfere with regular ovulation.",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 12,
                  color: Colors.white70,
                ),
              ),
              SizedBox(height: 10),
              Divider(),
              SizedBox(height: 10),
              Text(
                "How PCOS Can Affect The Body",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 12,
                  fontWeight: .bold,
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 5,
                              height: 5,
                              margin: const EdgeInsets.only(top: 7),
                              decoration: const BoxDecoration(
                                color: Color(0xFFB04CFF),
                                shape: BoxShape.circle,
                              ),
                            ),
                            SizedBox(width: 5),
                            Text(
                              "Irregular periods",
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    fontSize: 12,
                                    color: Colors.white70,
                                  ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Container(
                              width: 5,
                              height: 5,
                              margin: const EdgeInsets.only(top: 7),
                              decoration: const BoxDecoration(
                                color: Color(0xFFB04CFF),
                                shape: BoxShape.circle,
                              ),
                            ),
                            SizedBox(width: 5),
                            Text(
                              "Acne and skin changes",
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    fontSize: 12,
                                    color: Colors.white70,
                                  ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Container(
                              width: 5,
                              height: 5,
                              margin: const EdgeInsets.only(top: 7),
                              decoration: const BoxDecoration(
                                color: Color(0xFFB04CFF),
                                shape: BoxShape.circle,
                              ),
                            ),
                            SizedBox(width: 5),
                            Text(
                              "Weight gain",
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    fontSize: 12,
                                    color: Colors.white70,
                                  ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Container(
                              width: 5,
                              height: 5,
                              margin: const EdgeInsets.only(top: 7),
                              decoration: const BoxDecoration(
                                color: Color(0xFFB04CFF),
                                shape: BoxShape.circle,
                              ),
                            ),
                            SizedBox(width: 5),
                            Text(
                              "Hair thinning",
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    fontSize: 12,
                                    color: Colors.white70,
                                  ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  //
                  Expanded(
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 5,
                              height: 5,
                              margin: const EdgeInsets.only(top: 7),
                              decoration: const BoxDecoration(
                                color: Color(0xFFB04CFF),
                                shape: BoxShape.circle,
                              ),
                            ),
                            SizedBox(width: 5),
                            Text(
                              "Excess facial or body hair",
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    fontSize: 12,
                                    color: Colors.white70,
                                  ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Container(
                              width: 5,
                              height: 5,
                              margin: const EdgeInsets.only(top: 7),
                              decoration: const BoxDecoration(
                                color: Color(0xFFB04CFF),
                                shape: BoxShape.circle,
                              ),
                            ),
                            SizedBox(width: 5),
                            Text(
                              "Fatigue",
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    fontSize: 12,
                                    color: Colors.white70,
                                  ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Container(
                              width: 5,
                              height: 5,
                              margin: const EdgeInsets.only(top: 7),
                              decoration: const BoxDecoration(
                                color: Color(0xFFB04CFF),
                                shape: BoxShape.circle,
                              ),
                            ),
                            SizedBox(width: 5),
                            Text(
                              "Mood changes",
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    fontSize: 12,
                                    color: Colors.white70,
                                  ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Container(
                              width: 5,
                              height: 5,
                              margin: const EdgeInsets.only(top: 7),
                              decoration: const BoxDecoration(
                                color: Color(0xFFB04CFF),
                                shape: BoxShape.circle,
                              ),
                            ),
                            SizedBox(width: 5),
                            Text(
                              "Fertility challenges",
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    fontSize: 12,
                                    color: Colors.white70,
                                  ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Text(
                "PCOS can affect each person differently. Some may experience only a few symptoms, while others may have many. Understanding the various ways PCOS can impact the body is important for managing the condition effectively.",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 12,
                  color: Colors.white70,
                  fontStyle: .italic,
                ),
              ),
              SizedBox(height: 10),
              Divider(),
              SizedBox(height: 10),
              Text(
                'Can PCOS be managed?',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 12,
                  fontWeight: .bold,
                ),
              ),
              Text(
                "Although PCOS is a long-term condition, many women successfully manage symptoms through healthy lifestyle habits and professional medical support. Topics such as nutrition, exercise, sleep and stress management can play an important role.",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 12,
                  color: Colors.white70,
                ),
              ),
              SizedBox(height: 10),
              Divider(),
              SizedBox(height: 10),
              PcosLessonVideos(topicKey: LessonVideoKeys.whatIsPcos),

              Container(
                width: double.infinity,
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color:
                      //  Theme.of(context).colorScheme.primary,
                      Theme.of(
                        context,
                      ).colorScheme.surface.withValues(blue: .25),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    CircleAvatar(child: Icon(Icons.menu_book)),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          'Next Lesson',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                //fontWeight: FontWeight.bold,
                                fontSize: 11,
                              ),
                        ),
                        Text(
                          'Common Symptoms',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                        ),
                      ],
                    ),
                    Spacer(),
                    ElevatedButton(
                      onPressed: () {
                        context.push('/common-symptoms');
                      },
                      style: ElevatedButton.styleFrom(),
                      child: Row(
                        children: [
                          Text(
                            'Continue',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(fontSize: 12, fontWeight: .bold),
                          ),
                          SizedBox(width: 5),
                          Icon(Icons.arrow_forward),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
