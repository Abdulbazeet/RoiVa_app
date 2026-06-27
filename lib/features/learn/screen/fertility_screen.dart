import 'package:flutter/material.dart';
import 'package:oviora/features/learn/screen/pcos_lesson.dart';
import 'package:oviora/features/learn/widget/manage_widget.dart';
import 'package:oviora/model/videos.dart';

class FertilityScreen extends StatefulWidget {
  const FertilityScreen({super.key});

  @override
  State<FertilityScreen> createState() => _FertilityScreenState();
}

class _FertilityScreenState extends State<FertilityScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Cycle & Fertility',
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
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                'Understanding Your Menstrual Cycle',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 12,
                  fontWeight: .bold,
                ),
              ),

              Text(
                '7 mins read   ',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 12,
                  color: Colors.white70,
                ),
              ),
              SizedBox(height: 10),
              Divider(),
              SizedBox(height: 10),
              Text(
                'What Is A Menstrual Cycle?',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: .bold,
                  fontSize: 12,
                ),
              ),
              Text(
                "The menstrual cycle is a natural process that prepares the body for a possible pregnancy each month. \nHormones work together to regulate changes in the ovaries and uterus throughout the cycle. \nWhile many people think a menstrual cycle only refers to a period, the cycle actually includes several stages that occur before and after menstruation. \nUnderstanding your cycle can help you better recognize patterns in your body and track changes over time.",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 12,
                  color: Colors.white70,
                ),
              ),
              SizedBox(height: 10),
              Divider(),
              SizedBox(height: 10),
              manageWidget(
                context: context,
                title: "Why Does The Menstrual Cycle Matter?",
                description:
                    "The menstrual cycle is an important indicator of reproductive health.",
                heading: "It can provide useful information about:",
                heading2:
                    "Tracking your cycle can help you better understand what is normal for your body.",
                child: Row(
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
                                "Hormone activity",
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
                                "Ovulation",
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
                                "Fertility",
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
                                "Reproductive health",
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
              ),
              SizedBox(height: 10),
              Divider(),
              SizedBox(height: 10),
              manageWidget(
                context: context,
                title: "How Long Is A Menstrual Cycle?",
                description:
                    "Many people assume every cycle lasts exactly 28 days. In reality, cycle length varies from person to person. \nIt is usually between 21 - 35 days.\nSome cycles are shorter while some are longer. Both can be normal depending on the individual. ",
              ),
              //     SizedBox(height: 10),
              Divider(),
              SizedBox(height: 10),
              manageWidget(
                context: context,
                title: "What Happens During A Cycle?",
                description:
                    "Throughout the menstrual cycle, the body goes through several important changes. These changes are controlled by hormones that prepare the body for a possible pregnancy.",

                heading: "The cycle generally includes:",
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        //    mainAxisAlignment: ,
                        children: [
                          Row(
                            crossAxisAlignment: .center,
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
                                "Menstrual Phase",
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(
                                      fontSize: 12,
                                      color: Colors.white70,
                                    ),
                              ),
                            ],
                          ),
                          Row(
                            crossAxisAlignment: .center,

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
                                "Follicular Phase",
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
                            crossAxisAlignment: .center,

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
                                "Ovulation Phase",
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(
                                      fontSize: 12,
                                      color: Colors.white70,
                                    ),
                              ),
                            ],
                          ),
                          Row(
                            crossAxisAlignment: .center,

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
                                "Luteal Phase",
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
              ),
              SizedBox(height: 10),
              Divider(),
              SizedBox(height: 10),
              PcosLessonVideos(topicKey: LessonVideoKeys.cycleAndFertility),
            ],
          ),
        ),
      ),
    );
  }
}
