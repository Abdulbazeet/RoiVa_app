import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:oviora/features/learn/screen/pcos_lesson.dart';
import 'package:oviora/features/learn/widget/pcos_causes.dart';
import 'package:oviora/model/videos.dart';

class WhatCausesPcos extends StatefulWidget {
  const WhatCausesPcos({super.key});

  @override
  State<WhatCausesPcos> createState() => _WhatCausesPcosState();
}

class _WhatCausesPcosState extends State<WhatCausesPcos> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'What Causes PCOS?',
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
                'PCOS Basics',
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
                'Understanding the Causes of PCOS',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: .bold,
                  fontSize: 12,
                ),
              ),
              Text(
                "Researchers do not yet know the exact cause of PCOS. \nInstead, experts believe that several factors may work together to contribute to the condition. \nThese factors include genetics, hormones, insulin resistance, and environmental influences. \nUnderstanding these factors can help you better understand your body and the condition itself. \nMany factors involved in PCOS are beyond a person's control. Learning about these factors can help reduce self-blame and promote healthier management habits.",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 12,
                  color: Colors.white70,
                ),
              ),
              SizedBox(height: 10),
              Divider(),
              SizedBox(height: 10),
              pcosCauses(
                context: context,
                number: "1",
                title: "Genetics",

                description:
                    "Genes are instructions passed from parents to children. Researchers have found that PCOS often runs in families. \nIf a close family member has PCOS, you may have a higher chance of developing it. \nHaving a family history does not guarantee that someone will develop PCOS. It simply means the likelihood may be higher.",
              ),
              SizedBox(height: 10),
              Divider(),
              SizedBox(height: 10),
              pcosCauses(
                context: context,
                number: "2",
                title: "Hormonal Imbalance",
                description:
                    "Hormones are chemical messengers that regulate various bodily functions. They help to regulate the reproductive health and metabolism. \nIn PCOS, there is often an imbalance in reproductive hormones, including higher levels. Some women with PCOS may have higher levels of androgens. \nAndrogens are hormones that are often present in larger amounts in males but are also naturally produced by females.",
                heading: "This may contribute to:",
                child: Row(
                  children: [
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
                                "Acne",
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
                                "Excess hair growth",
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
                                "Ovulation difficulties",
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
              pcosCauses(
                context: context,
                number: "3",
                title: "Insulin Resistance",
                description:
                    "Insulin is a hormone that helps regulate blood sugar levels. Insulin resistance occurs when the body's cells do not respond effectively to insulin. \nThis can lead to higher insulin levels in the blood, which may contribute to hormonal imbalances and weight gain. \nInsulin resistance is often associated with PCOS, and managing it can be an important aspect of treatment.",

                heading: "Possible effect included:",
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
                                "Difficulty losing weight",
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
                                "Increased hunger",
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
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Divider(),
              SizedBox(height: 10),
              pcosCauses(
                context: context,
                number: "4",
                title: "Lifestyle & Environmental Factors",
                description:
                    "Lifestyle habits do not directly cause PCOS. However, certain habits may influence symptoms and overall health.. \nEnvironmental factors, such as exposure to endocrine-disrupting chemicals, may play a role in the development of PCOS. \nThese chemicals can interfere with hormone function and may contribute to hormonal imbalances. \nWhile more research is needed to fully understand the impact of environmental factors on PCOS, it is important to be aware of potential exposures and take steps to minimize them when possible.",

                heading: "Factors that may affect symptoms includes:",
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
                                "Sleep quality",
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
                                "Stress levels",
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
                                "Physical activity",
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
                                "Nutrition choices",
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
              PcosLessonVideos(topicKey: LessonVideoKeys.whatCausesPcos),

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
                          'Can PCOS be managed?',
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
                        context.push('/manage-pcos');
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
