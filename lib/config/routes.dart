import 'package:go_router/go_router.dart';
import 'package:oviora/features/dashboard/screen/dashboard.dart';
import 'package:oviora/features/home/screen/home.dart';
import 'package:oviora/features/calendar/screen/calendar.dart';
import 'package:oviora/features/insights/screen/cycle_history.dart';
import 'package:oviora/features/insights/screen/insights.dart';
import 'package:oviora/features/learn/screen/common_symptoms.dart';
import 'package:oviora/features/learn/screen/fertility_screen.dart';
import 'package:oviora/features/learn/screen/learn.dart';
import 'package:oviora/features/learn/screen/manage_pcos.dart';
import 'package:oviora/features/learn/screen/nutrition.dart';
import 'package:oviora/features/learn/screen/pcos_basics.dart';
import 'package:oviora/features/learn/screen/video_library.dart';
import 'package:oviora/features/learn/screen/what_causes_pcos.dart';
import 'package:oviora/features/learn/screen/what_is_pcos.dart';
import 'package:oviora/features/onboard/screen/onboard.dart';
import 'package:oviora/features/onboard/screen/user_details.dart';
import 'package:oviora/features/onboard/screen/notifications_setup.dart';
import 'package:oviora/features/onboard/screen/questionaire.dart';
import 'package:oviora/features/profile/screen/profile.dart';
import 'package:oviora/features/settings/screen/settings.dart';
import 'package:oviora/features/splash/screen/splash.dart';
import 'package:oviora/features/track/screen/track.dart';

class AppRoutes {
  static GoRouter goRoute = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
      GoRoute(
        path: '/questionaire',
        builder: (context, state) => const QuestionaireScreen(),
      ),
      GoRoute(
        path: '/onboard',
        builder: (context, state) => const OnboardScreen(),
      ),
      GoRoute(
        path: '/notifications-setup',
        builder: (context, state) => const NotificationsSetup(),
      ),
      GoRoute(
        path: '/user-details',
        builder: (context, state) => UserDetails(),
      ),
      GoRoute(path: '/home', builder: (context, state) => Home()),
      GoRoute(path: '/dashboard', builder: (context, state) => DashBoard()),
      GoRoute(path: '/track', builder: (context, state) => Track()),
      GoRoute(path: '/calendar', builder: (context, state) => Calendar()),
      GoRoute(path: '/learn', builder: (context, state) => Learn()),
      GoRoute(path: '/profile', builder: (context, state) => Profile()),
      GoRoute(path: '/insights', builder: (context, state) => Insights()),
      GoRoute(
        path: '/cycle-history',
        builder: (context, state) => CycleFullHistory(),
      ),
      GoRoute(path: '/pcos-basic', builder: (context, state) => PcosBasics()),
      GoRoute(path: '/what-is-pcos', builder: (context, state) => WhatIsPcos()),
      GoRoute(
        path: '/common-symptoms',
        builder: (context, state) => CommonSymptoms(),
      ),
      GoRoute(
        path: '/what-causes-pcos',
        builder: (context, state) => WhatCausesPcos(),
      ),
      GoRoute(path: '/manage-pcos', builder: (context, state) => ManagePcos()),
      GoRoute(
        path: '/fertility',
        builder: (context, state) => FertilityScreen(),
      ),
      GoRoute(
        path: '/nutrition',
        builder: (context, state) => Nutrition(),
      ),
      GoRoute(path: '/video-library', builder: (context, state) => VideoLibrary()),
      GoRoute(
        path: '/settings',
        builder: (context, state) => Settings(),
      ),


    ],
  );
}
