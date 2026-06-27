import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_design/material_design.dart';
import 'package:oviora/config/utils.dart';
import 'package:oviora/features/onboard/notifier/profile_setup_controller.dart';
import 'package:oviora/features/track/repository/track_repo.dart';
import 'package:oviora/model/daily_log.dart';
import 'package:oviora/model/user_model.dart';
import 'package:oviora/features/onboard/notifier/notification_setup_controller.dart';
import 'package:oviora/service/notifications/notification_scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class UserDetails extends ConsumerStatefulWidget {
  const UserDetails({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _UserDetailsState();
}

class _UserDetailsState extends ConsumerState<UserDetails> {
  DateTime? lastPeriod;
  String lastPeriodDate = 'Select date';
  DateTime? _selectedDate;
  final username = TextEditingController();
  final weight = TextEditingController();

  String imageText = "";
  @override
  Widget build(BuildContext context) {
    final track = ref.watch(trackRepoProvider);
    final userDetails = ref.watch(profileSetupControlerNotifier.notifier);
    final periodDetailsState = ref.watch(profileSetupControlerNotifier);
    ref.listen(profileSetupControlerNotifier, (previous, next) {
      next.whenOrNull(
        data: (data) async {
          Utils.setSetupPage(1);

          

          context.go('/home');
        },

        error: (e, st) {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error saving period details: $e')),
          );
        },
      );
    });
    return Scaffold(
      resizeToAvoidBottomInset: false,

      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      SizedBox(height: 30),

                  
                      Center(
                        child: Text(
                          'Tell Us About Yourself',
                          style: Theme.of(context).textTheme.headlineSmall,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 20),

                      Text(
                        'We’ll use this information to personalize your experience and provide better insights.',

                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: 20),

                      Text(
                        'Username',
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium?.copyWith(fontWeight: .bold),
                      ),
                      SizedBox(height: 10),
                      TextField(
                        controller: username,
                        style: Theme.of(context).textTheme.bodySmall,
                        decoration: InputDecoration(
                          hintText: 'What should we call you?',
                          hintStyle: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurface.withValues(alpha: .5),
                              ),
                          prefixIcon: Icon(
                            Icons.person_outline,
                            color: Theme.of(context).colorScheme.onSurface,
                            size: 16,
                          ),
                          fillColor: Theme.of(context).colorScheme.surface,

                          // fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onChanged: (value) {
                          setState(() {
                            if (value.isNotEmpty) {
                              imageText = value[0];
                            }
                          });
                        },
                      ),
                      SizedBox(height: 30),
                      Text(
                        'Date of Birth',
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium?.copyWith(fontWeight: .bold),
                      ),
                      SizedBox(height: 10),
                      GestureDetector(
                        onTap: () {
                          showModalBottomSheet(
                            context: context,

                            builder: (context) {
                              DateTime tempSelectedDate =
                                  _selectedDate ??
                                  DateTime(DateTime.now().year - 20);
                              return Padding(
                                padding: const EdgeInsets.all(20),
                                child: Column(
                                  mainAxisSize: .min,
                                  children: [
                                    Row(
                                      mainAxisAlignment: .spaceBetween,
                                      children: [
                                        Text(
                                          'Select Date',
                                          style: Theme.of(
                                            context,
                                          ).textTheme.headlineSmall,
                                        ),
                                        TextButton(
                                          onPressed: () {
                                            setState(() {
                                              _selectedDate = tempSelectedDate;
                                            });
                                            context.pop();
                                          },
                                          child: Text('Done'),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 20),
                                    SizedBox(
                                      height: 200,
                                      width: double.infinity,
                                      child: CupertinoDatePicker(
                                        mode: CupertinoDatePickerMode.date,
                                        maximumDate: DateTime.now(),
                                        minimumDate: DateTime(1900),
                                        initialDateTime: tempSelectedDate,
                                        onDateTimeChanged: (DateTime value) {
                                          tempSelectedDate = value;
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                        child: Container(
                          // height: 50,
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 12,
                          ),
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: Theme.of(context).colorScheme.surface,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.calendar_today_outlined,
                                color: Theme.of(context).colorScheme.onSurface,
                                size: 16,
                              ),
                              SizedBox(width: 16),
                              _selectedDate != null
                                  ? Text(
                                      DateFormat(
                                        'MMMM d, yyyy',
                                      ).format(_selectedDate!),
                                      style: Theme.of(
                                        context,
                                      ).textTheme.bodySmall,
                                    )
                                  : Text(
                                      'Select your birth date',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            color: Theme.of(context)
                                                .colorScheme
                                                .onSurface
                                                .withValues(alpha: .5),
                                          ),
                                    ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 30),

                      Text(
                        'Last Menstratual Period',
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium?.copyWith(fontWeight: .bold),
                      ),
                      SizedBox(height: 10),
                      GestureDetector(
                        onTap: () async {
                          var newDate = await showDatePicker(
                            context: context,
                            firstDate: DateTime(DateTime.now().month - 1),
                            lastDate: DateTime.now(),
                          );
                          setState(() {
                            lastPeriod = newDate;
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: Theme.of(context).colorScheme.surface,
                          ),

                          child: Row(
                            mainAxisAlignment: .spaceBetween,
                            children: [
                              Icon(
                                Icons.calendar_month_outlined,
                                color: Theme.of(context).colorScheme.onSurface,
                                size: 16,
                              ),
                              SizedBox(width: 16),
                              Expanded(
                                child: lastPeriod == null
                                    ? Text(
                                        lastPeriodDate,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .onSurface
                                                  .withValues(alpha: .5),
                                            ),
                                      )
                                    : Text(
                                        DateFormat(
                                          'EEE d, MMMM',
                                        ).format(lastPeriod!),
                                        style: Theme.of(
                                          context,
                                        ).textTheme.bodySmall,
                                      ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 30),

                      Text(
                        'Weight (Optional)',
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium?.copyWith(fontWeight: .bold),
                      ),
                      SizedBox(height: 10),
                      Row(
                        //  mainAxisAlignment: .spaceBetween,
                        children: [
                          SizedBox(
                            width: 100,
                            child: TextField(
                              controller: weight,
                              style: Theme.of(context).textTheme.bodySmall,
                              keyboardType: TextInputType.numberWithOptions(
                                decimal: true,
                              ),
                              decoration: InputDecoration(
                                hintText: '32.5',
                                hintStyle: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurface
                                          .withValues(alpha: .5),
                                    ),
                                prefixIcon: Icon(
                                  Icons.person_outline,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.onSurface,
                                  size: 16,
                                ),
                                fillColor: Theme.of(
                                  context,
                                ).colorScheme.surface,

                                // fillColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              onChanged: (value) {
                                setState(() {
                                  if (value.isNotEmpty) {
                                    imageText = value[0];
                                  }
                                });
                              },
                            ),
                          ),
                          SizedBox(width: 10),
                          Text(
                            'KG',
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium?.copyWith(),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 20,
              right: 20,
              left: 20,
              child: ElevatedButton(
                onPressed:
                    username.text.isEmpty ||
                        _selectedDate == null ||
                        lastPeriod == null
                    ? null
                    : () async {
                        PeriodData periodData = PeriodData(
                          lastPeriodDate: lastPeriod,
                        );
                        UserModel userModel = UserModel().copyWith(
                          dob: _selectedDate,
                          username: username.text,
                          periodData: periodData,
                          weight: weight.text.isEmpty
                              ? null
                              : double.parse(weight.text),
                        );

                        userDetails.saveProfile(userModel);
                      },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Next'),
                    SizedBox(width: 10),
                    Icon(Icons.arrow_forward),
                  ],
                ),
              ),
            ),
            periodDetailsState.isLoading
                ? Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: .5),
                      ),
                      child: Center(
                        child: M3ELoadingIndicator(
                          containerColor: Colors.purple,
                        ),
                      ),
                    ),
                  )
                : Positioned.fill(child: SizedBox.shrink()),
          ],
        ),
      ),
    );
  }
}
