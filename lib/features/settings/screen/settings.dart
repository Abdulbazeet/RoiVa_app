import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:oviora/features/onboard/notifier/auth_controller.dart';
import 'package:oviora/features/settings/widgets/not_card.dart';
import 'package:oviora/features/settings/widgets/settings_card.dart';
import 'package:oviora/model/user_model.dart';

class Settings extends ConsumerStatefulWidget {
  const Settings({super.key});

  @override
  ConsumerState<Settings> createState() => _SettingsState();
}

class _SettingsState extends ConsumerState<Settings> {
  String _safeUsername(UserModel? userModel) {
    final name = userModel?.username?.trim();
    if (name == null || name.isEmpty) {
      return 'there';
    }
    return name;
  }

  String _safeAge(UserModel? userModel) {
    final dob = userModel?.dob;
    if (dob == null) {
      return 'Not specified';
    }

    final today = DateTime.now();
    var age = today.year - dob.year;

    final hasHadBirthdayThisYear =
        today.month > dob.month ||
        (today.month == dob.month && today.day >= dob.day);

    if (!hasHadBirthdayThisYear) {
      age--;
    }

    return age.toString();
  }

  String _safeWeight(UserModel? userModel) {
    final weight = userModel?.weight;
    if (weight == null || weight <= 0) {
      return 'Not specified';
    }
    return '${weight} kg';
  }

  String _initialFromName(String name) {
    if (name == 'there' || name.isEmpty) {
      return 'O';
    }
    return name[0].toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(profileProvider);

    final userModel = profile.value;
    final username = _safeUsername(userModel);
    final initial = _initialFromName(username);
    final age = _safeAge(userModel);
    final weight = _safeWeight(userModel);

    ref.listen(authNotifierProvider, (previous, next) {
      next.whenOrNull(
        data: (user) {
          if (user == null && context.mounted) {
            context.go('/onboard');
          }
        },
        error: (e, st) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Could not log out. Please try again.')),
          );
        },
      );
    });
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Settings',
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
          padding: EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: CircleAvatar(
                  radius: 40,
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  child: Text(
                    initial,
                    style: Theme.of(
                      context,
                    ).textTheme.headlineSmall?.copyWith(fontWeight: .bold),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Center(
                child: Text(
                  username,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    //  fontSize: 12,
                    fontWeight: .bold,
                  ),
                  textAlign: .center,
                ),
              ),
              SizedBox(height: 10),

              Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Theme.of(
                    context,
                  ).colorScheme.surface.withValues(blue: .25),
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Column(
                  crossAxisAlignment: .start,

                  children: [
                    Text(
                      "Profile",
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(fontWeight: .bold),
                    ),

                    SizedBox(height: 10),
                    settingsCard(
                      icon: Icons.person,
                      context: context,
                      text: username,
                      title: "Username",
                      onTap: () {
                        //      context.push('/edit-profile');
                      },
                    ),
                    SizedBox(height: 20),
                    settingsCard(
                      context: context,
                      title: "Age",
                      text: "${age}",
                      icon: Icons.cake,
                      onTap: () {},
                    ),
                    SizedBox(height: 20),
                    settingsCard(
                      context: context,
                      title: "Weight",
                      text: "${weight}",
                      icon: Icons.monitor_weight,
                      onTap: () {},
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),
              GestureDetector(
                onTap: () {
                  // Handle logout action
                  ref.read(authNotifierProvider.notifier).logout();
                },
                child: Container(
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: .25),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: .min,
                    children: [
                      Icon(Icons.logout),
                      Text(
                        'Log out',
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium?.copyWith(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
