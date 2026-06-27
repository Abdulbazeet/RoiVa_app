import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:shared_preferences/shared_preferences.dart';

class Utils {
  static SharedPreferences? _prefs;

  /// Call once during app startup to ensure prefs are ready.
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<SharedPreferences> _getPrefs() async {
    return _prefs ??= await SharedPreferences.getInstance();
  }

  static List<Map<String, dynamic>> carouselmages = [
    {
      "image": "assets/1.png",
      "title": "Understand Your PCOS Journey",
      "subtitle":
          "PCOS affects more than your cycle; it impacts hormones, mood, and metabolism. RoiVa helps you understand your body with clarity and confidence.",
    },
    {
      "image": "assets/2.png",
      "title": "Track Symptoms. Discover Patterns.",
      "subtitle":
          "Log your cycle, symptoms, mood, and weight. Visual insights help you notice patterns and make informed lifestyle choices.",
    },
    {
      "image": "assets/3.png",
      "title": "Support for Your Body and Mind",
      "subtitle":
          "Receive gentle reminders, lifestyle guidance, and daily affirmations designed to help you feel supported — never alone.",
    },
  ];
  static List<String> symptoms = [
    "Acne",
    "Hair loss",
    "Fatigue",
    "Insomnia",
    "Pelvic pain",
    "Weight gain",
    "Mood swings",
  ];

  // 0  means user just signed in but hasn't completed the questionaire
  // 1 means user completed questionaire but hasn't completed profile
  static Future<int> getSetupPage() async {
    final sharedPreferences = await _getPrefs();
    int page = sharedPreferences.getInt('page') ?? 0;

    return page;
  }

  static Future<void> setSetupPage(int page) async {
    final sharedPreferences = await _getPrefs();
    await sharedPreferences.setInt('page', page);
  }

  static List<Map<String, dynamic>> emotions = [
    {"emotion": "😊", "label": "Happy"},
    {"emotion": "😌", "label": "Calm"},
    {"emotion": "😢", "label": "Sad"},
    {"emotion": "😡", "label": "Angry"},
    {"emotion": "😟", "label": "Anxious"},
    {"emotion": "😴", "label": "Tired"},
    {"emotion": "😰", "label": "Stressed"},
    {"emotion": "😠", "label": "Irritated"},
    {"emotion": "✨", "label": "Hopeful"},
    {"emotion": "🥱", "label": "Tired"},
  ];
  static List<String> cyclePhases = [
    "Heavy bleeding",
    "Normal bleeding",
    "Light bleeding",
    'Spotting',
    'No bleeding',
  ];
  static List<String> exercises = [
    "Walking",
    "Yoga",

    "Pilates",
    "Swimming",
    "Cycling",
    "Dancing",
    "Strength training",
  ];
  static List<String> exerciseTimes = [
    '15 min',
    '30 min',
    '45 min',
    '1 hr',
    '1 hr 30 min',
    '2 hr',
  ];

  static final List<String> dailyDietHabits = [
    "Had a protein-rich breakfast",
    "Included vegetables or fruits in my meals",
    "Ate balanced meals (protein + vegetables + healthy fats)",
    "Ate mindfully (no phone or TV while eating)",
    "Avoided sugary drinks (no Coke, Fanta, sweetened juice)",
    "Avoided sweets, pastries and added sugar",
    "Limited white bread, white rice and processed carbs",
    "Avoided fried foods and fast food",
    "Did not eat after 8 PM",
  ];

  static String friendlyAuthError(Object error) {
    if (error is FirebaseAuthException) {
      print(error);
      switch (error.code) {
        case 'account-exists-with-different-credential':
          return 'An account already exists with this email. Sign in with the original provider.';
        case 'invalid-credential':
          return 'The sign-in credential is invalid or expired. Please try again.';
        case 'operation-not-allowed':
          return 'Google sign-in is not enabled in Firebase console.';
        case 'user-disabled':
          return 'This account has been disabled. Contact support.';
        case 'network-request-failed':
          return 'No internet connection. Check your network and try again.';
        case 'too-many-requests':
          return 'Too many attempts. Please wait a moment and try again.';
        case 'popup-closed-by-user':
        case 'web-context-cancelled':
          return 'Sign-in was canceled before completion.';
        case 'popup-blocked':
          return 'Sign-in popup was blocked by the browser. Allow popups and try again.';
        case 'cancelled-popup-request':
          return 'A sign-in attempt is already in progress. Please wait.';
        case 'unauthorized-domain':
          return 'This app domain is not authorized for Firebase sign-in.';
        case 'web-storage-unsupported':
          return 'Browser storage is unavailable. Enable cookies/local storage.';
        case 'admin-restricted-operation':
          return 'This sign-in method is restricted. Contact your administrator.';
        case 'internal-error':
          return 'Something went wrong on our side. Please try again.';
        default:
          return error.message?.trim().isNotEmpty == true
              ? error.message!
              : 'Unable to sign in right now. Please try again.';
      }
    }

    if (error is PlatformException) {
      print(error);

      switch (error.code) {
        case 'sign_in_canceled':
        case 'sign_in_cancelled':
          return 'Google sign-in was canceled.';
        case 'network_error':
          return 'No internet connection. Check your network and try again.';
        case 'sign_in_failed':
          return 'Google sign-in failed. Please try again.';
        case 'sign_in_required':
          return 'Please choose a Google account to continue.';
        default:
          return error.message?.trim().isNotEmpty == true
              ? error.message!
              : 'Unable to complete Google sign-in. Please try again.';
      }
    }

    if (error is FirebaseException) {
      print(error);

      switch (error.code) {
        case 'permission-denied':
          return 'Permission denied. Please contact support.';
        case 'unavailable':
          return 'Service is temporarily unavailable. Please try again.';
        case 'deadline-exceeded':
          return 'Request timed out. Please try again.';
        default:
          return error.message?.trim().isNotEmpty == true
              ? error.message!
              : 'A Firebase error occurred. Please try again.';
      }
    }

    final message = error.toString();
    if (message.contains('SocketException')) {
      return 'No internet connection. Check your network and try again.';
    }

    return 'Unable to sign in right now.Please try again.';
  }

  static List<String> notifiations = [
    "Progress over perfection.",
    "Small healthy choices create meaningful change.",
    "Healing takes time and consistency.",
    "Balance develops gradually.",
    "Rest supports recovery and strength.",
    "Effort matters, even when results feel slow.",
    "The body responds to care and patience.",
    "Each day brings a new opportunity to improve.",
    "Consistency builds long-term wellness.",
    "Difficult days are part of the journey.",

    "Growth happens step by step.",
    "Healthy routines create stability.",
    "Kindness toward the body supports healing.",
    "Energy returns with proper care.",
    "Nourishment supports balance and strength.",
    "Change takes time, but progress is happening.",
    "A calm mind supports a healthy body.",
    "Patience allows space for healing.",
    "Strength develops through persistence.",
    "Every effort contributes to well-being.",

    "Balance is built through daily actions.",
    "Recovery is not linear, but progress continues.",
    "The body adapts and improves over time.",
    "Healthy habits lead to lasting results.",
    "Consistency creates visible change.",
    "Care and attention support internal balance.",
    "Well-being grows with intentional actions.",
    "Support and healing go hand in hand.",
    "Each step forward matters.",
    "Sustainable habits create lasting health.",

    "Rest and movement both have value.",
    "Gradual progress leads to strong results.",
    "Emotional balance is part of overall health.",
    "Healing involves both body and mind.",
    "Small wins deserve recognition.",
    "Positive routines build a stronger foundation.",
    "Stability grows with consistency.",
    "Better days are built through small actions.",
    "Focus on steady improvement.",
    "Wellness is a continuous journey.",

    "The process is just as important as the outcome.",
    "Time and effort bring meaningful results.",
    "Balanced choices support long-term health.",
    "Progress may be slow, but it is real.",
    "Care today supports a healthier tomorrow.",
    "Consistency strengthens both body and mind.",
    "Every healthy choice adds up.",
    "Improvement happens with patience.",
    "Well-being develops over time.",
    "A healthier future is being built daily.",
  ];
  static const List<String> affirmations = [
    "You are stronger than your struggles.",
    "You are in control of your healing journey.",
    "You are worthy of care, patience, and love.",
    "You are allowed to rest without guilt.",
    "You are becoming healthier each day.",
    "You are not defined by your symptoms.",
    "You are making progress even when it feels slow.",
    "You are capable of building healthy habits.",
    "You are deserving of balance and peace.",
    "You are doing your best, and that is enough.",
    "You are resilient in every phase of your journey.",
    "You are allowed to listen to your body.",
    "You are growing stronger through every challenge.",
    "You are not alone in this journey.",
    "You are learning to take better care of yourself.",
    "You are worthy of a healthy and peaceful life.",
    "You are in sync with your healing process.",
    "You are building discipline step by step.",
    "You are capable of managing your health wisely.",
    "You are deserving of compassion from yourself.",
    "You are allowed to move at your own pace.",
    "You are becoming more balanced every day.",
    "You are greater than your setbacks.",
    "You are capable of consistency and growth.",
    "You are creating a better lifestyle for yourself.",
    "You are in charge of your wellness decisions.",
    "You are stronger than yesterday.",
    "You are worthy of healing and happiness.",
    "You are developing healthier patterns.",
    "You are not stuck; you are evolving.",
    "You are capable of overcoming discomfort.",
    "You are learning patience with your body.",
    "You are making mindful choices daily.",
    "You are allowed to take things one step at a time.",
    "You are becoming more aware of your needs.",
    "You are building a life that supports you.",
    "You are worthy of feeling good in your body.",
    "You are improving even when progress feels invisible.",
    "You are capable of maintaining balance.",
    "You are allowed to prioritize your well-being.",
    "You are strong even on difficult days.",
    "You are worthy of a peaceful mind and body.",
    "You are creating sustainable health habits.",
    "You are not your diagnosis.",
    "You are learning to trust your healing process.",
    "You are capable of emotional stability and calm.",
    "You are becoming more in tune with your body.",
    "You are allowed to celebrate small wins.",
    "You are building a healthier future for yourself.",
    "You are enough exactly as you are today.",
  ];
 
  static final List<Map<String, dynamic>> learnCategories = [
    {
      "title": "PCOS Basics",
      "subtitle": "Understand symptoms, causes and management",
      "icon": Icons.health_and_safety_rounded,
      "iconColor": const Color(0xFFFF7A8A),
      "containerColor": const Color(0x33FF7A8A),
    },
    {
      "title": "Cycle & Fertility",
      "subtitle": "Learn about ovulation and fertile windows",
      "icon": Icons.favorite_rounded,
      "iconColor": const Color(0xFFFF6BB5),
      "containerColor": const Color(0x33FF6BB5),
    },
    {
      "title": "Nutrition & Diet",
      "subtitle": "Healthy eating for hormone balance",
      "icon": Icons.restaurant_rounded,
      "iconColor": const Color(0xFF7ED957),
      "containerColor": const Color(0x337ED957),
    },

    {
      "title": "Video Library",
      "subtitle": "Watch expert videos and guides",
      "icon": Icons.play_circle_fill_rounded,
      "iconColor": const Color(0xFFFF5252),
      "containerColor": const Color(0x33FF5252),
    },
    // {
    //   "title": "Daily Affirmations",
    //   "subtitle": "Positive words for your journey",
    //   "icon": Icons.auto_awesome_rounded,
    //   "iconColor": const Color(0xFFFF77D9),
    //   "containerColor": const Color(0x33FF77D9),
    // },
    // {
    //   "title": "Hydration & Sleep",
    //   "subtitle": "Improve recovery and hormone health",
    //   "icon": Icons.nightlight_round,
    //   "iconColor": const Color(0xFF00D4FF),
    //   "containerColor": const Color(0x3300D4FF),
    // },
    // {
    //   "title": "FAQs",
    //   "subtitle": "Answers to common questions",
    //   "icon": Icons.quiz_rounded,
    //   "iconColor": const Color(0xFFFFC857),
    //   "containerColor": const Color(0x33FFC857),
    // },
  ];
  static final List<Map<String, dynamic>> pcosBasicsTopics = [
    {
      "title": "What is PCOS?",
      "subtitle": "Learn what Polycystic Ovary Syndrome is",
      "icon": Icons.info_rounded,
      "iconColor": const Color(0xFFFF7A8A),
      "containerColor": const Color(0x33FF7A8A),
    },
    {
      "title": "Common Symptoms",
      "subtitle": "Recognize signs and symptoms of PCOS",
      "icon": Icons.health_and_safety_rounded,
      "iconColor": const Color(0xFFFF9F68),
      "containerColor": const Color(0x33FF9F68),
    },
    {
      "title": "What Causes PCOS?",
      "subtitle": "Understand possible contributing factors",
      "icon": Icons.biotech_rounded,
      "iconColor": const Color(0xFF7ED957),
      "containerColor": const Color(0x337ED957),
    },

    {
      "title": "Can PCOS Be Managed?",
      "subtitle": "Lifestyle and treatment approaches",
      "icon": Icons.lightbulb_rounded,
      "iconColor": const Color(0xFFFFC857),
      "containerColor": const Color(0x33FFC857),
    },
  ];
  static final List<Map<String, dynamic>> pcosEffects = [
    {
      "title": "Periods",
      "subtitle": "Irregular or missed periods",
      "icon": Icons.calendar_month_outlined,
      "iconColor": const Color(0xFFFF5C93),
      "containerColor": const Color(0x26FF5C93),
    },
    {
      "title": "Fertility",
      "subtitle": "Ovulation & fertility may be affected",
      "icon": Icons.favorite_border_rounded,
      "iconColor": const Color(0xFFB05CFF),
      "containerColor": const Color(0x26B05CFF),
    },
    {
      "title": "Weight",
      "subtitle": "Difficulty managing weight",
      "icon": Icons.monitor_weight_outlined,
      "iconColor": const Color(0xFFB7E35A),
      "containerColor": const Color(0x26B7E35A),
    },
    {
      "title": "Skin",
      "subtitle": "Acne and oily skin",
      "icon": Icons.sentiment_satisfied_alt_outlined,
      "iconColor": const Color(0xFFFFC247),
      "containerColor": const Color(0x26FFC247),
    },
    {
      "title": "Hair",
      "subtitle": "Hair thinning or excess growth",
      "icon": Icons.spa_outlined,
      "iconColor": const Color(0xFFA58BFF),
      "containerColor": const Color(0x26A58BFF),
    },
    {
      "title": "Mood",
      "subtitle": "Stress, anxiety and mood swings",
      "icon": Icons.sentiment_dissatisfied_outlined,
      "iconColor": const Color(0xFF67C7FF),
      "containerColor": const Color(0x2667C7FF),
    },

    // Page 2
    {
      "title": "Fatigue",
      "subtitle": "Persistent tiredness",
      "icon": Icons.bedtime_outlined,
      "iconColor": const Color(0xFFFF8A65),
      "containerColor": const Color(0x26FF8A65),
    },
    {
      "title": "Sleep",
      "subtitle": "Sleep disturbances",
      "icon": Icons.nightlight_outlined,
      "iconColor": const Color(0xFF7986CB),
      "containerColor": const Color(0x267986CB),
    },
    {
      "title": "Cravings",
      "subtitle": "Increased food cravings",
      "icon": Icons.restaurant_outlined,
      "iconColor": const Color(0xFFFFB74D),
      "containerColor": const Color(0x26FFB74D),
    },
    {
      "title": "Insulin",
      "subtitle": "Insulin resistance risk",
      "icon": Icons.water_drop_outlined,
      "iconColor": const Color(0xFF4FC3F7),
      "containerColor": const Color(0x264FC3F7),
    },
    {
      "title": "Dark Skin",
      "subtitle": "Dark patches may appear",
      "icon": Icons.palette_outlined,
      "iconColor": const Color(0xFF8D6E63),
      "containerColor": const Color(0x268D6E63),
    },
    {
      "title": "Headaches",
      "subtitle": "Hormonal headaches",
      "icon": Icons.psychology_outlined,
      "iconColor": const Color(0xFFEF5350),
      "containerColor": const Color(0x26EF5350),
    },
  ];
  static Map<String, List<Map<String, String>>> lessonVideos = {
    "what_is_pcos": [
      {
        "title": "A Fertility Doctor Explains Polycystic Ovarian Syndrome",
        "description": "What is PCOS",
        "youtubeId": "As4V7KyErZw",
      },
      {
        "title": "Polycystic Ovary Syndrome Made Easy (PCOS Explained)",
        "description": "What is PCOS",
        "youtubeId": "YVQzolMgNp0",
      },
      {
        "title":
            "What Is Polycystic Ovary Syndrome? | Ask Cleveland Clinic’s Expert",
        "description": "What is PCOS",
        "youtubeId": "HzG-zaMYZZ8",
      },
      {
        "title": "What's Your PCOS Type? | Causes, Risks, and Treatments",
        "description": "Understanding different PCOS types",
        "youtubeId": "fwVsRIkOzmM",
      },
    ],

    "common_symptoms": [
      {
        "title": "8 Common Symptoms of PCOS",
        "description": "The common symptoms of PCOS",
        "youtubeId": "fyNfLXPTdDs",
      },
      {
        "title": "How Many of These Less Common Symptoms of PCOS Do You Have?",
        "description": "Unusual PCOS symptoms",
        "youtubeId": "DuYdI0lNLNg",
      },
      {
        "title": "Common PCOS Signs and Symptoms",
        "description": "The common symptoms of PCOS",
        "youtubeId": "ST64veijoPA",
      },
      {
        "title":
            "Polycystic Ovary Syndrome (PCOS) Signs & Symptoms | Why They Occur",
        "description": "PCOS signs and symptoms explained",
        "youtubeId": "ZJnoVxCq7Ik",
      },
    ],

    "what_causes_pcos": [
      {
        "title":
            "3 Causes of Polycystic Ovarian Syndrome (PCOS) & High Androgens",
        "description": "Understanding major causes of PCOS",
        "youtubeId": "qz4V_oNoclY",
      },
      {
        "title": "What Really Causes PCOS (Polycystic Ovarian Syndrome)",
        "description": "A deeper look into PCOS causes",
        "youtubeId": "mpM-5BtUg6Q",
      },
      {
        "title": "Polycystic Ovary Syndrome – Causes, Symptoms & Treatment",
        "description": "PCOS overview",
        "youtubeId": "0d6IVtXvK1I",
      },
    ],

    "pcos_management": [
      {
        "title": "PCOS: What Every Woman Needs to Know",
        "description": "How to manage PCOS",
        "youtubeId": "F6JBFWrEvFc",
      },
      {
        "title":
            "A Doctor's Guide to PCOS: How to Lose Weight, Regulate Cycles, and Improve Fertility",
        "description": "A guide to managing PCOS",
        "youtubeId": "ouAOGSC0GVk",
      },
    ],

    "cycle_and_fertility": [
      {
        "title":
            "HOW TO CONCEIVE WITH POLYCYSTIC OVARIAN SYNDROME, GET PREGNANT WITH PCOS",
        "description": "How to conceive with PCOS",
        "youtubeId": "Ylm2c2opUUE",
      },
      {
        "title": "PCOS & Ovulation Induction: How Can You Ovulate With PCOS?",
        "description": "Can you ovulate with PCOS?",
        "youtubeId": "9NPFHY3_fYM",
      },
      {
        "title": "Getting Pregnant with PCOS | Fertility Doctor Explains",
        "description": "Fertility in PCOS",
        "youtubeId": "HPF9arIyvLU",
      },
      {
        "title":
            "PCOS & Menstrual Cycle Explained - Symptoms, Infertility, Causes & Treatment",
        "description": "PCOS and the menstrual cycle",
        "youtubeId": "RMWy9_CQZxc",
      },
    ],

    "nutrition_and_diet": [
      {
        "title":
            "PCOS Diet Plans - Which Natural Diet Is Best for Weight Loss & Fertility?",
        "description": "What diet to follow with PCOS",
        "youtubeId": "ayc8xrglizM",
      },
      {
        "title": "PCOS Diet, Supplements, Herbs & Lifestyle Recommendations",
        "description": "Nutrition and lifestyle recommendations",
        "youtubeId": "VrFaw0J7p_E",
      },
    ],
  };







  /// PCOS-Optimised 90-Day Nigerian Meal Plan
  /// Each day provides 3 meal options per meal time.
  /// Selections prioritise: low-GI carbs, high fibre, anti-inflammatory foods,
  /// balanced protein, and healthy fats — all aligned with PCOS management.
  static final List<Map<String, List<List<String>>>> mealPlans = [
    // ── Day 1 ──────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Pap (Ogi)", "2 Boiled Eggs", "Garden Egg"],
        ["Oats (Steel-cut)", "Groundnuts", "Green Tea (No Sugar)"],
        ["Moi Moi", "Cucumber Slices", "Warm Lemon Water"],
      ],
      "lunch": [
        ["Brown Rice", "Grilled Mackerel", "Steamed Spinach & Tomato Sauce"],
        ["Unripe Plantain Porridge", "Grilled Catfish", "Shredded Ugwu"],
        ["Ofada Rice (Small Portion)", "Fish Stew", "Steamed Mixed Vegetables"],
      ],
      "dinner": [
        ["Beans Porridge (No Palm Oil Excess)", "Wilted Spinach", "Garden Egg"],
        ["Vegetable Soup (Egusi Light)", "Wheat Swallow (Small)"],
        ["Garden Egg Sauce", "Boiled Egg", "Sliced Cucumber"],
      ],
    },

    // ── Day 2 ──────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Oats", "Chia Seeds", "Sliced Apple (No Sugar)"],
        ["Moi Moi", "Green Tea", "Groundnuts (Handful)"],
        ["Boiled Sweet Potato", "Scrambled Eggs", "Warm Water with Lemon"],
      ],
      "lunch": [
        ["Unripe Plantain Porridge", "Smoked Fish", "Chopped Ugu Leaf"],
        ["Brown Rice", "Grilled Chicken (Skinless)", "Mixed Vegetable Stew"],
        ["Native Ofada Rice", "Ofada Sauce (Light Palm Oil)", "Grilled Fish"],
      ],
      "dinner": [
        ["Vegetable Soup (Oha / Ugu)", "Wheat Swallow (Small)"],
        ["Beans and Corn (Adalu)", "Sliced Tomatoes & Cucumber"],
        ["Okra Soup", "Wheat Swallow (Small)", "Grilled Fish"],
      ],
    },

    // ── Day 3 ──────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Moi Moi", "Green Tea (No Sugar)", "Sliced Watermelon"],
        ["Oatmeal", "Flaxseeds", "Unsweetened Almond Milk or Water"],
        ["Boiled Eggs (x2)", "Avocado Slices", "Cucumber"],
      ],
      "lunch": [
        ["Ofada Rice", "Fish Stew (Tomato-based)", "Steamed Leafy Greens"],
        [
          "Efo Riro (Reduced Palm Oil)",
          "Wheat Swallow (Small)",
          "Grilled Fish",
        ],
        ["Yam Porridge (Cocoyam or Ofada Yam)", "Ugwu Leaves", "Smoked Fish"],
      ],
      "dinner": [
        ["Garden Egg Salad", "Boiled Egg", "Groundnuts"],
        ["Vegetable Stir Fry (Carrots, Beans, Ugu)", "Grilled Tilapia"],
        ["Okra Soup (Light)", "Wheat Swallow (Small)"],
      ],
    },

    // ── Day 4 ──────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Boiled Sweet Potato", "Egg Sauce (No Excess Oil)", "Green Tea"],
        ["Oats", "Groundnuts", "Sliced Banana (Half)"],
        ["Unsweetened Yogurt (Plain)", "Chia Seeds", "Sliced Pear"],
      ],
      "lunch": [
        ["Efo Riro", "Wheat Swallow (Small)", "Grilled Chicken"],
        ["Beans and Unripe Plantain", "Smoked Fish", "Spinach Sauce"],
        ["Brown Rice (Small Portion)", "Vegetable Stew", "Grilled Catfish"],
      ],
      "dinner": [
        ["Beans and Corn (Adalu)", "Wilted Ugwu", "Sliced Cucumber"],
        ["Vegetable Soup", "Boiled Egg", "Wheat Swallow (Small)"],
        ["Garden Egg Sauce", "Grilled Fish", "Steamed Broccoli"],
      ],
    },

    // ── Day 5 ──────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Oatmeal", "Sliced Banana (Half)", "Groundnuts"],
        ["Moi Moi", "Boiled Egg", "Green Tea (No Sugar)"],
        ["Akara (Baked / Shallow-fried)", "Unsweetened Pap", "Cucumber Slices"],
      ],
      "lunch": [
        [
          "Brown Rice (Small Portion)",
          "Grilled Chicken",
          "Tomato Vegetable Sauce",
        ],
        ["Unripe Plantain Porridge", "Smoked Mackerel", "Ugu Leaf"],
        [
          "Vegetable Jollof Rice (Small Portion)",
          "Grilled Fish",
          "Coleslaw (No Mayo)",
        ],
      ],
      "dinner": [
        ["Okra Soup", "Wheat Swallow (Small)", "Grilled Catfish"],
        ["Beans Porridge", "Steamed Spinach", "Garden Egg Salad"],
        ["Vegetable Stir Fry (Carrot, Green Pepper, Ugwu)", "Boiled Egg"],
      ],
    },

    // ── Day 6 ──────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Yogurt (Plain)", "Groundnuts", "Sliced Apple"],
        ["Oats", "Flaxseeds", "Green Tea"],
        ["Boiled Sweet Potato", "Boiled Egg", "Sliced Cucumber"],
      ],
      "lunch": [
        [
          "Yam Porridge",
          "Mixed Vegetables (Ugu, Tomato, Pepper)",
          "Smoked Fish",
        ],
        ["Native Rice", "Fish Stew (Tomato-based)", "Steamed Leafy Greens"],
        ["Ofada Rice", "Grilled Chicken", "Mixed Vegetable Sauce"],
      ],
      "dinner": [
        [
          "Vegetable Salad (Carrots, Cucumber, Tomato)",
          "Grilled Fish",
          "Boiled Egg",
        ],
        ["Efo Riro (Light)", "Wheat Swallow (Small)"],
        ["Garden Egg Sauce", "Grilled Tilapia", "Steamed Broccoli"],
      ],
    },

    // ── Day 7 ──────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Moi Moi", "Green Tea (No Sugar)", "Sliced Cucumber"],
        ["Oatmeal", "Chia Seeds", "Sliced Orange Segments"],
        ["Boiled Egg (x2)", "Avocado Slices", "Warm Lemon Water"],
      ],
      "lunch": [
        ["Brown Rice", "Vegetable Stew", "Grilled Chicken"],
        ["Beans Porridge", "Smoked Fish", "Ugwu Sauce"],
        ["Unripe Plantain Porridge", "Grilled Tilapia", "Chopped Vegetables"],
      ],
      "dinner": [
        ["Mixed Fruits (Pawpaw, Watermelon, Guava)", "Groundnuts"],
        ["Vegetable Soup", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Beans Porridge", "Spinach", "Cucumber Slices"],
      ],
    },

    // ── Day 8 ──────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Oats", "Sliced Apple", "Groundnuts"],
        ["Moi Moi", "Boiled Egg", "Warm Green Tea"],
        ["Unsweetened Pap", "Boiled Groundnuts", "Cucumber Slices"],
      ],
      "lunch": [
        ["Beans Porridge", "Smoked Catfish", "Wilted Spinach"],
        ["Ofada Rice", "Fish Stew", "Steamed Vegetables"],
        ["Brown Rice", "Grilled Chicken", "Garden Egg Sauce"],
      ],
      "dinner": [
        ["Vegetable Soup", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Okra Soup (Light)", "Boiled Egg", "Wheat Swallow (Small)"],
        ["Stir-fried Vegetables (Ugu, Carrot, Pepper)", "Grilled Tilapia"],
      ],
    },

    // ── Day 9 ──────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Boiled Yam (Small Portion)", "Egg Sauce (Light Oil)", "Green Tea"],
        ["Oatmeal", "Flaxseeds", "Sliced Pear"],
        ["Moi Moi", "Boiled Egg", "Sliced Cucumber"],
      ],
      "lunch": [
        ["Brown Rice", "Grilled Chicken (Skinless)", "Tomato Vegetable Sauce"],
        ["Unripe Plantain Porridge", "Smoked Fish", "Ugwu Leaf"],
        ["Ofada Rice", "Fish Stew", "Steamed Broccoli & Carrots"],
      ],
      "dinner": [
        ["Garden Egg Sauce", "Grilled Catfish", "Steamed Spinach"],
        ["Vegetable Soup", "Wheat Swallow (Small)"],
        ["Beans Porridge", "Sliced Garden Egg", "Boiled Egg"],
      ],
    },

    // ── Day 10 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Pap", "Boiled Egg", "Sliced Watermelon"],
        ["Oats", "Chia Seeds", "Groundnuts"],
        ["Boiled Sweet Potato", "Egg Sauce", "Green Tea"],
      ],
      "lunch": [
        ["Unripe Plantain Porridge", "Smoked Fish", "Vegetable Sauce"],
        ["Efo Riro (Reduced Palm Oil)", "Wheat Swallow (Small)", "Chicken"],
        ["Native Rice", "Fish Stew", "Mixed Greens"],
      ],
      "dinner": [
        [
          "Vegetable Salad (Cucumber, Tomato, Carrot)",
          "Boiled Egg",
          "Groundnuts",
        ],
        ["Okra Soup", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Garden Egg Salad", "Grilled Chicken (Skinless)"],
      ],
    },

    // ── Day 11 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Moi Moi", "Green Tea (No Sugar)", "Sliced Orange"],
        ["Oatmeal", "Groundnuts", "Sliced Apple"],
        ["Boiled Eggs (x2)", "Avocado", "Cucumber Slices"],
      ],
      "lunch": [
        ["Ewedu Soup", "Amala (Small)", "Grilled Fish"],
        ["Beans Porridge", "Mixed Vegetables", "Smoked Mackerel"],
        ["Brown Rice", "Vegetable Stew", "Grilled Chicken"],
      ],
      "dinner": [
        ["Beans Porridge", "Ugwu Sauce", "Sliced Cucumber"],
        ["Stir-fried Mixed Vegetables", "Boiled Egg", "Groundnuts"],
        ["Vegetable Soup", "Wheat Swallow (Small)", "Grilled Fish"],
      ],
    },

    // ── Day 12 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Oatmeal", "Chia Seeds", "Sliced Banana (Half)"],
        ["Moi Moi", "Boiled Egg", "Warm Lemon Water"],
        ["Unsweetened Yogurt (Plain)", "Groundnuts", "Sliced Pear"],
      ],
      "lunch": [
        ["Ofada Rice", "Grilled Catfish", "Steamed Vegetables"],
        ["Yam Porridge", "Smoked Fish", "Ugu Leaf"],
        ["Unripe Plantain Porridge", "Grilled Chicken", "Mixed Greens"],
      ],
      "dinner": [
        ["Okra Soup", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Vegetable Stir Fry (Carrot, Ugu, Pepper)", "Grilled Tilapia"],
        ["Beans Porridge", "Spinach", "Cucumber Slices"],
      ],
    },

    // ── Day 13 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Boiled Sweet Potato", "Scrambled Eggs", "Green Tea"],
        ["Oats", "Flaxseeds", "Sliced Apple"],
        ["Moi Moi", "Sliced Cucumber", "Groundnuts"],
      ],
      "lunch": [
        [
          "Vegetable Jollof Rice (Small Portion)",
          "Grilled Chicken",
          "Garden Egg",
        ],
        ["Brown Rice", "Fish Stew", "Steamed Spinach"],
        ["Ofada Rice", "Ofada Sauce (Light)", "Grilled Mackerel"],
      ],
      "dinner": [
        ["Mixed Fruits (Pawpaw, Guava, Pear)", "Groundnuts"],
        ["Vegetable Salad", "Boiled Egg", "Unsweetened Yogurt"],
        ["Garden Egg Sauce", "Grilled Fish", "Wilted Ugwu"],
      ],
    },

    // ── Day 14 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Yogurt (Plain)", "Groundnuts", "Sliced Apple"],
        ["Oatmeal", "Chia Seeds", "Sliced Banana (Half)"],
        ["Moi Moi", "Boiled Egg", "Green Tea"],
      ],
      "lunch": [
        ["Native Rice", "Grilled Fish", "Spinach Sauce"],
        ["Efo Riro", "Wheat Swallow (Small)", "Grilled Chicken"],
        ["Beans Porridge", "Smoked Fish", "Ugwu Leaf"],
      ],
      "dinner": [
        ["Vegetable Soup (Light)", "Grilled Tilapia"],
        ["Garden Egg Salad", "Boiled Egg", "Groundnuts"],
        ["Okra Soup", "Wheat Swallow (Small)", "Smoked Catfish"],
      ],
    },

    // ── Day 15 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Oats", "Sliced Banana (Half)", "Groundnuts"],
        ["Boiled Yam (Small)", "Egg Sauce (Light)", "Green Tea"],
        ["Unsweetened Pap", "Boiled Egg", "Sliced Cucumber"],
      ],
      "lunch": [
        ["Brown Rice", "Grilled Fish", "Mixed Vegetable Stew"],
        ["Ofada Rice", "Fish Stew", "Steamed Leafy Greens"],
        ["Unripe Plantain Porridge", "Smoked Mackerel", "Chopped Ugwu"],
      ],
      "dinner": [
        ["Vegetable Soup", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Okra Soup (Light)", "Boiled Egg", "Sliced Cucumber"],
        ["Stir-fried Vegetables", "Grilled Chicken", "Sliced Avocado"],
      ],
    },

    // ── Day 16 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Moi Moi", "Green Tea (No Sugar)", "Sliced Apple"],
        ["Oatmeal", "Flaxseeds", "Groundnuts"],
        ["Boiled Eggs (x2)", "Sliced Avocado", "Warm Lemon Water"],
      ],
      "lunch": [
        ["Yam Porridge", "Smoked Fish", "Ugu & Spinach Mix"],
        ["Brown Rice (Small Portion)", "Grilled Chicken", "Vegetable Sauce"],
        ["Ofada Rice", "Grilled Catfish", "Mixed Greens"],
      ],
      "dinner": [
        ["Cucumber Salad", "Boiled Egg", "Groundnuts"],
        ["Vegetable Soup", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Efo Riro (Light)", "Grilled Tilapia"],
      ],
    },

    // ── Day 17 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Pap", "Scrambled Eggs", "Sliced Cucumber"],
        ["Oats", "Chia Seeds", "Sliced Pear"],
        ["Moi Moi", "Boiled Egg", "Green Tea"],
      ],
      "lunch": [
        ["Beans Porridge", "Smoked Catfish", "Wilted Spinach"],
        ["Brown Rice", "Vegetable Stew", "Grilled Chicken"],
        ["Unripe Plantain Porridge", "Fish", "Chopped Vegetables"],
      ],
      "dinner": [
        ["Efo Riro (Light)", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Okra Soup", "Boiled Egg", "Sliced Cucumber"],
        ["Garden Egg Sauce", "Grilled Tilapia", "Steamed Broccoli"],
      ],
    },

    // ── Day 18 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Boiled Sweet Potato", "Egg Sauce (Light Oil)", "Green Tea"],
        ["Oatmeal", "Groundnuts", "Sliced Apple"],
        ["Moi Moi", "Sliced Cucumber", "Warm Lemon Water"],
      ],
      "lunch": [
        ["Native Rice", "Grilled Chicken (Skinless)", "Spinach Stew"],
        ["Yam Porridge", "Smoked Fish", "Mixed Greens"],
        ["Ofada Rice", "Fish Stew", "Steamed Vegetables"],
      ],
      "dinner": [
        ["Garden Egg Salad", "Boiled Egg", "Groundnuts"],
        ["Vegetable Stir Fry", "Grilled Catfish"],
        ["Okra Soup (Light)", "Wheat Swallow (Small)"],
      ],
    },

    // ── Day 19 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Oatmeal", "Sliced Apple", "Chia Seeds"],
        ["Moi Moi", "Boiled Egg", "Green Tea (No Sugar)"],
        ["Unsweetened Yogurt", "Groundnuts", "Sliced Guava"],
      ],
      "lunch": [
        ["Ofada Rice", "Grilled Fish", "Steamed Mixed Vegetables"],
        ["Efo Riro (Light)", "Wheat Swallow (Small)", "Grilled Chicken"],
        ["Brown Rice", "Fish Stew", "Ugwu & Tomato Sauce"],
      ],
      "dinner": [
        ["Okra Soup (Light)", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Stir-fried Vegetables (Ugu, Carrot, Pepper)", "Boiled Egg"],
        ["Fruit Salad (Pawpaw, Guava, Watermelon)", "Groundnuts"],
      ],
    },

    // ── Day 20 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Yogurt (Plain)", "Tigernuts", "Sliced Pear"],
        ["Oats", "Flaxseeds", "Sliced Orange"],
        ["Boiled Eggs (x2)", "Avocado Slices", "Cucumber"],
      ],
      "lunch": [
        ["Unripe Plantain Porridge", "Smoked Fish", "Ugu Leaf"],
        ["Native Rice", "Grilled Chicken", "Vegetable Sauce"],
        ["Brown Rice", "Fish Stew", "Steamed Spinach"],
      ],
      "dinner": [
        ["Vegetable Salad (Cucumber, Tomato, Carrot)", "Grilled Chicken"],
        ["Garden Egg Sauce", "Smoked Fish", "Wilted Ugwu"],
        ["Beans Porridge", "Steamed Vegetables", "Sliced Cucumber"],
      ],
    },

    // ── Day 21 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Boiled Yam (Small)", "Boiled Egg", "Green Tea"],
        ["Oatmeal", "Chia Seeds", "Sliced Apple"],
        ["Moi Moi", "Groundnuts", "Sliced Cucumber"],
      ],
      "lunch": [
        ["Rice and Beans (Half-Half Portion)", "Grilled Fish", "Spinach Sauce"],
        ["Ofada Rice", "Fish Stew", "Steamed Broccoli & Carrots"],
        ["Brown Rice", "Grilled Chicken", "Vegetable Stew"],
      ],
      "dinner": [
        ["Steamed Vegetables (Ugwu, Carrot, Ugu)", "Grilled Tilapia"],
        ["Okra Soup", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Avocado Salad", "Boiled Egg", "Groundnuts"],
      ],
    },

    // ── Day 22 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Akara (Baked)", "Unsweetened Pap (Light)", "Sliced Cucumber"],
        ["Moi Moi", "Boiled Egg", "Green Tea"],
        ["Oats", "Groundnuts", "Sliced Pear"],
      ],
      "lunch": [
        [
          "Boiled Unripe Plantain",
          "Fish Stew (Tomato-based)",
          "Steamed Greens",
        ],
        ["Efo Riro", "Wheat Swallow (Small)", "Grilled Chicken"],
        ["Native Rice", "Grilled Fish", "Vegetable Sauce"],
      ],
      "dinner": [
        ["Avocado Salad", "Boiled Egg", "Groundnuts"],
        ["Vegetable Soup (Ugu/Oha)", "Grilled Fish"],
        ["Cucumber & Garden Egg Salad", "Boiled Egg", "Unsweetened Yogurt"],
      ],
    },

    // ── Day 23 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Whole Wheat Bread (1 Slice)", "Boiled Eggs (x2)", "Green Tea"],
        ["Oatmeal", "Chia Seeds", "Sliced Apple"],
        ["Boiled Sweet Potato", "Egg Sauce (Light)", "Warm Lemon Water"],
      ],
      "lunch": [
        ["Garden Egg Sauce", "Grilled Catfish", "Steamed Ugu"],
        ["Brown Rice", "Fish Stew", "Steamed Leafy Greens"],
        ["Ofada Rice", "Grilled Chicken", "Vegetable Sauce"],
      ],
      "dinner": [
        ["Vegetable Stir Fry (Carrot, Ugwu, Green Pepper)", "Grilled Fish"],
        ["Okra Soup (Light)", "Wheat Swallow (Small)"],
        ["Beans Porridge", "Spinach", "Sliced Cucumber"],
      ],
    },

    // ── Day 24 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        [
          "Fruit Salad (Pawpaw, Watermelon, Guava)",
          "Unsweetened Yogurt",
          "Groundnuts",
        ],
        ["Oats", "Flaxseeds", "Sliced Banana (Half)"],
        ["Moi Moi", "Boiled Egg", "Green Tea"],
      ],
      "lunch": [
        [
          "Vegetable Stir Fry",
          "Grilled Chicken (Skinless)",
          "Brown Rice (Small)",
        ],
        ["Unripe Plantain Porridge", "Smoked Fish", "Ugu Leaf"],
        ["Ofada Rice", "Fish Stew", "Steamed Broccoli"],
      ],
      "dinner": [
        ["Boiled Unripe Plantain", "Vegetable Sauce", "Grilled Fish"],
        ["Garden Egg Sauce", "Smoked Mackerel", "Steamed Spinach"],
        ["Vegetable Soup", "Wheat Swallow (Small)", "Boiled Egg"],
      ],
    },

    // ── Day 25 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Oats", "Sliced Pear", "Groundnuts"],
        ["Boiled Eggs (x2)", "Avocado Slices", "Green Tea"],
        ["Moi Moi", "Sliced Apple", "Warm Lemon Water"],
      ],
      "lunch": [
        ["Beans Porridge", "Smoked Fish", "Wilted Spinach"],
        ["Brown Rice", "Grilled Chicken", "Tomato & Ugwu Sauce"],
        ["Vegetable Jollof Rice (Small)", "Grilled Fish", "Garden Egg Salad"],
      ],
      "dinner": [
        ["Cucumber and Garden Egg Salad", "Boiled Egg", "Groundnuts"],
        ["Vegetable Soup", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Okra Soup (Light)", "Grilled Tilapia"],
      ],
    },

    // ── Day 26 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Moi Moi", "Sliced Apple", "Green Tea (No Sugar)"],
        ["Oatmeal", "Groundnuts", "Chia Seeds"],
        ["Boiled Sweet Potato", "Scrambled Eggs", "Sliced Cucumber"],
      ],
      "lunch": [
        ["Vegetable Soup (Oha)", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Native Rice", "Grilled Chicken", "Spinach Stew"],
        ["Brown Rice", "Fish Stew", "Steamed Mixed Vegetables"],
      ],
      "dinner": [
        ["Mixed Fruits (Pawpaw, Guava, Pear)", "Groundnuts"],
        ["Garden Egg Sauce", "Grilled Fish", "Wilted Ugu"],
        ["Beans Porridge", "Steamed Spinach"],
      ],
    },

    // ── Day 27 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Pap", "Groundnuts", "Sliced Cucumber"],
        ["Oats", "Chia Seeds", "Sliced Apple"],
        ["Moi Moi", "Boiled Egg", "Warm Green Tea"],
      ],
      "lunch": [
        ["Native Rice", "Smoked Catfish", "Spinach Sauce"],
        ["Ofada Rice", "Fish Stew", "Steamed Vegetables"],
        ["Unripe Plantain Porridge", "Grilled Chicken", "Chopped Ugu"],
      ],
      "dinner": [
        ["Mixed Fruits (Watermelon, Guava, Pawpaw)", "Groundnuts"],
        ["Vegetable Soup", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Okra Soup (Light)", "Boiled Egg"],
      ],
    },

    // ── Day 28 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Boiled Sweet Potato", "Green Tea (No Sugar)", "Sliced Cucumber"],
        ["Oatmeal", "Flaxseeds", "Sliced Pear"],
        ["Moi Moi", "Boiled Egg", "Groundnuts"],
      ],
      "lunch": [
        ["Brown Rice", "Grilled Chicken", "Vegetable Stew"],
        ["Beans Porridge", "Smoked Fish", "Ugwu Leaf"],
        ["Ofada Rice", "Fish Stew", "Mixed Greens"],
      ],
      "dinner": [
        ["Vegetable Salad (Cucumber, Carrot, Tomato)", "Grilled Fish"],
        ["Garden Egg Sauce", "Boiled Egg", "Steamed Spinach"],
        ["Okra Soup", "Wheat Swallow (Small)", "Grilled Catfish"],
      ],
    },

    // ── Day 29 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Yogurt (Plain)", "Sliced Apple", "Groundnuts"],
        ["Oats", "Chia Seeds", "Sliced Orange"],
        ["Boiled Eggs (x2)", "Avocado", "Green Tea"],
      ],
      "lunch": [
        ["Beans Porridge", "Grilled Chicken", "Spinach Sauce"],
        ["Brown Rice (Small)", "Fish Stew", "Steamed Ugu"],
        ["Native Rice", "Grilled Catfish", "Mixed Vegetable Stew"],
      ],
      "dinner": [
        ["Okra Soup", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Vegetable Stir Fry", "Boiled Egg", "Sliced Avocado"],
        ["Garden Egg Salad", "Groundnuts", "Unsweetened Yogurt"],
      ],
    },

    // ── Day 30 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Oatmeal", "Sliced Orange", "Groundnuts"],
        ["Moi Moi", "Green Tea (No Sugar)", "Sliced Cucumber"],
        ["Boiled Sweet Potato", "Scrambled Eggs", "Warm Lemon Water"],
      ],
      "lunch": [
        ["Ofada Rice", "Fish Stew", "Steamed Mixed Vegetables"],
        ["Brown Rice", "Grilled Chicken", "Garden Egg Sauce"],
        ["Unripe Plantain Porridge", "Smoked Fish", "Ugwu Leaf"],
      ],
      "dinner": [
        ["Beans Porridge", "Spinach", "Sliced Cucumber"],
        ["Vegetable Soup", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Stir-fried Ugu & Carrot", "Grilled Tilapia", "Sliced Avocado"],
      ],
    },

    // ── Day 31 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Oats", "Sliced Watermelon", "Groundnuts"],
        ["Moi Moi", "Boiled Egg", "Green Tea"],
        ["Unsweetened Pap", "Boiled Groundnuts", "Sliced Cucumber"],
      ],
      "lunch": [
        ["Brown Rice", "Turkey (Skinless)", "Vegetable Salad"],
        ["Beans Porridge", "Grilled Fish", "Wilted Ugwu"],
        ["Ofada Rice", "Fish Stew", "Steamed Broccoli"],
      ],
      "dinner": [
        ["Vegetable Soup", "Grilled Fish", "Wheat Swallow (Small)"],
        ["Garden Egg Sauce", "Boiled Egg", "Steamed Ugu"],
        ["Okra Soup (Light)", "Grilled Catfish"],
      ],
    },

    // ── Day 32 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Pap", "Moi Moi", "Sliced Cucumber"],
        ["Oatmeal", "Chia Seeds", "Sliced Apple"],
        ["Boiled Eggs (x2)", "Avocado Slices", "Green Tea"],
      ],
      "lunch": [
        ["Beans Porridge", "Grilled Chicken", "Spinach Sauce"],
        ["Native Rice", "Smoked Fish", "Mixed Vegetable Stew"],
        ["Brown Rice", "Grilled Catfish", "Steamed Ugu"],
      ],
      "dinner": [
        ["Cucumber Salad", "Boiled Egg", "Groundnuts"],
        ["Vegetable Soup (Oha)", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Stir-fried Vegetables", "Grilled Tilapia"],
      ],
    },

    // ── Day 33 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Boiled Sweet Potato", "Groundnuts", "Green Tea"],
        ["Oats", "Flaxseeds", "Sliced Pear"],
        ["Moi Moi", "Sliced Cucumber", "Warm Lemon Water"],
      ],
      "lunch": [
        ["Native Rice", "Grilled Fish", "Spinach Sauce"],
        ["Brown Rice", "Vegetable Stew", "Grilled Chicken"],
        ["Ofada Rice", "Fish Stew", "Steamed Carrots & Ugu"],
      ],
      "dinner": [
        ["Steamed Vegetables (Carrot, Ugwu, Pepper)", "Grilled Chicken"],
        ["Okra Soup", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Garden Egg Salad", "Boiled Egg", "Groundnuts"],
      ],
    },

    // ── Day 34 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Yogurt (Plain)", "Sliced Pear", "Groundnuts"],
        ["Oatmeal", "Chia Seeds", "Sliced Orange"],
        ["Boiled Eggs (x2)", "Sliced Avocado", "Warm Green Tea"],
      ],
      "lunch": [
        ["Ofada Rice", "Turkey (Skinless)", "Steamed Mixed Vegetables"],
        ["Efo Riro (Light)", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Brown Rice", "Chicken Stew (Tomato-based)", "Steamed Greens"],
      ],
      "dinner": [
        ["Mixed Fruits (Guava, Pawpaw, Watermelon)", "Groundnuts"],
        ["Garden Egg Sauce", "Grilled Catfish", "Wilted Spinach"],
        ["Vegetable Soup", "Wheat Swallow (Small)"],
      ],
    },

    // ── Day 35 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Boiled Yam (Small)", "Grilled Fish", "Green Tea"],
        ["Oats", "Groundnuts", "Sliced Apple"],
        ["Moi Moi", "Boiled Egg", "Sliced Cucumber"],
      ],
      "lunch": [
        ["Unripe Plantain Porridge", "Grilled Chicken", "Chopped Ugu"],
        ["Brown Rice", "Fish Stew", "Steamed Vegetables"],
        ["Native Rice", "Grilled Catfish", "Spinach Stew"],
      ],
      "dinner": [
        ["Vegetable Salad (Tomato, Cucumber, Carrot)", "Grilled Fish"],
        ["Garden Egg Sauce", "Boiled Egg", "Steamed Broccoli"],
        ["Okra Soup", "Wheat Swallow (Small)", "Grilled Tilapia"],
      ],
    },

    // ── Day 36 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Oatmeal", "Sliced Apple", "Groundnuts"],
        ["Moi Moi", "Green Tea", "Boiled Egg"],
        ["Unsweetened Yogurt", "Tigernuts", "Sliced Pear"],
      ],
      "lunch": [
        ["Rice and Beans (Half-Half)", "Grilled Fish", "Spinach Stew"],
        ["Brown Rice", "Vegetable Stew", "Grilled Chicken"],
        ["Ofada Rice", "Fish Stew", "Steamed Mixed Greens"],
      ],
      "dinner": [
        ["Garden Egg Salad", "Groundnuts", "Unsweetened Yogurt"],
        ["Okra Soup", "Wheat Swallow (Small)", "Grilled Catfish"],
        ["Vegetable Stir Fry", "Boiled Egg", "Sliced Cucumber"],
      ],
    },

    // ── Day 37 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Moi Moi", "Sliced Orange", "Green Tea (No Sugar)"],
        ["Oats", "Chia Seeds", "Sliced Pear"],
        ["Boiled Sweet Potato", "Egg Sauce (Light)", "Warm Lemon Water"],
      ],
      "lunch": [
        ["Brown Rice", "Grilled Chicken", "Vegetable Stew"],
        ["Yam Porridge", "Smoked Fish", "Ugu Leaf"],
        ["Native Rice", "Grilled Catfish", "Spinach Stew"],
      ],
      "dinner": [
        ["Fruit Salad (Pawpaw, Guava, Watermelon)", "Groundnuts"],
        ["Vegetable Soup", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Okra Soup (Light)", "Boiled Egg"],
      ],
    },

    // ── Day 38 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Pap", "Boiled Egg", "Sliced Cucumber"],
        ["Oatmeal", "Flaxseeds", "Sliced Apple"],
        ["Moi Moi", "Groundnuts", "Green Tea"],
      ],
      "lunch": [
        ["Efo Riro", "Wheat Swallow (Small)", "Grilled Fish"],
        [
          "Vegetable Jollof Rice (Small)",
          "Grilled Chicken",
          "Sliced Garden Egg",
        ],
        ["Brown Rice", "Fish Stew", "Steamed Broccoli & Carrots"],
      ],
      "dinner": [
        ["Vegetable Stir Fry (Ugwu, Carrot, Ugu)", "Grilled Fish"],
        ["Beans Porridge", "Spinach", "Sliced Cucumber"],
        ["Okra Soup", "Wheat Swallow (Small)", "Grilled Tilapia"],
      ],
    },

    // ── Day 39 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Yogurt (Plain)", "Sliced Banana (Half)", "Chia Seeds"],
        ["Oats", "Groundnuts", "Sliced Orange"],
        ["Boiled Eggs (x2)", "Avocado Slices", "Warm Green Tea"],
      ],
      "lunch": [
        [
          "Efo Riro (Reduced Palm Oil)",
          "Wheat Swallow (Small)",
          "Grilled Chicken",
        ],
        ["Native Rice", "Fish Stew", "Steamed Greens"],
        ["Unripe Plantain Porridge", "Smoked Fish", "Chopped Ugwu"],
      ],
      "dinner": [
        ["Vegetable Stir Fry (Carrot, Pepper, Ugu)", "Grilled Tilapia"],
        ["Beans Porridge", "Steamed Spinach", "Sliced Cucumber"],
        ["Garden Egg Sauce", "Grilled Fish", "Wilted Ugu"],
      ],
    },

    // ── Day 40 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        [
          "Akara (Baked / Shallow-fried)",
          "Unsweetened Pap (Light)",
          "Green Tea",
        ],
        ["Moi Moi", "Boiled Egg", "Sliced Cucumber"],
        ["Oats", "Chia Seeds", "Sliced Apple"],
      ],
      "lunch": [
        ["Native Rice", "Grilled Chicken", "Spinach Sauce"],
        ["Brown Rice", "Fish Stew", "Steamed Vegetables"],
        ["Ofada Rice", "Grilled Catfish", "Mixed Greens"],
      ],
      "dinner": [
        ["Vegetable Soup (Ugu)", "Grilled Fish"],
        ["Okra Soup (Light)", "Wheat Swallow (Small)", "Grilled Catfish"],
        ["Cucumber & Garden Egg Salad", "Boiled Egg", "Groundnuts"],
      ],
    },

    // ── Day 41 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Oats", "Sliced Orange", "Groundnuts"],
        ["Boiled Sweet Potato", "Egg Sauce (Light)", "Green Tea"],
        ["Moi Moi", "Boiled Egg", "Sliced Cucumber"],
      ],
      "lunch": [
        ["Brown Rice", "Grilled Fish", "Vegetable Stew"],
        ["Beans Porridge", "Grilled Chicken", "Wilted Ugwu"],
        ["Native Rice", "Smoked Fish", "Garden Egg Sauce"],
      ],
      "dinner": [
        ["Steamed Vegetables", "Grilled Chicken (Skinless)"],
        ["Okra Soup", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Avocado Salad", "Boiled Egg", "Groundnuts"],
      ],
    },

    // ── Day 42 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Moi Moi", "Green Tea (No Sugar)", "Sliced Apple"],
        ["Oatmeal", "Flaxseeds", "Sliced Banana (Half)"],
        ["Boiled Eggs (x2)", "Sliced Avocado", "Warm Lemon Water"],
      ],
      "lunch": [
        ["Ofada Rice", "Fish Stew", "Steamed Mixed Greens"],
        ["Efo Riro (Light)", "Wheat Swallow (Small)", "Grilled Chicken"],
        ["Brown Rice", "Grilled Catfish", "Ugwu & Tomato Sauce"],
      ],
      "dinner": [
        ["Mixed Fruits (Guava, Pawpaw, Pear)", "Groundnuts"],
        ["Garden Egg Sauce", "Boiled Egg", "Steamed Ugu"],
        ["Okra Soup", "Wheat Swallow (Small)", "Grilled Tilapia"],
      ],
    },

    // ── Day 43 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Boiled Yam (Small)", "Egg Sauce (Light)", "Green Tea"],
        ["Oats", "Chia Seeds", "Sliced Apple"],
        ["Unsweetened Yogurt", "Groundnuts", "Sliced Pear"],
      ],
      "lunch": [
        ["Yam Porridge", "Grilled Fish", "Ugwu Leaf"],
        ["Native Rice", "Grilled Chicken", "Vegetable Sauce"],
        ["Brown Rice", "Fish Stew", "Steamed Ugu"],
      ],
      "dinner": [
        ["Fruit Bowl (Guava, Pawpaw, Watermelon)", "Groundnuts"],
        ["Vegetable Soup (Light)", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Cucumber Salad", "Boiled Egg", "Unsweetened Yogurt"],
      ],
    },

    // ── Day 44 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Pap", "Boiled Egg", "Sliced Orange"],
        ["Oatmeal", "Groundnuts", "Chia Seeds"],
        ["Moi Moi", "Sliced Cucumber", "Warm Green Tea"],
      ],
      "lunch": [
        ["Beans Porridge", "Grilled Chicken", "Spinach Sauce"],
        ["Brown Rice", "Vegetable Stew", "Smoked Fish"],
        ["Ofada Rice", "Fish Stew", "Mixed Vegetables"],
      ],
      "dinner": [
        ["Vegetable Salad", "Grilled Chicken (Skinless)", "Sliced Avocado"],
        ["Okra Soup (Light)", "Wheat Swallow (Small)"],
        ["Garden Egg Sauce", "Grilled Tilapia"],
      ],
    },

    // ── Day 45 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Yogurt (Plain)", "Groundnuts", "Sliced Apple"],
        ["Oats", "Flaxseeds", "Sliced Banana (Half)"],
        ["Akara (Baked)", "Green Tea (No Sugar)", "Sliced Cucumber"],
      ],
      "lunch": [
        ["Beans Porridge", "Smoked Fish", "Ugwu Leaf"],
        ["Native Rice", "Grilled Catfish", "Spinach Stew"],
        ["Brown Rice (Small)", "Grilled Chicken", "Mixed Vegetable Sauce"],
      ],
      "dinner": [
        ["Garden Egg Salad", "Boiled Egg", "Groundnuts"],
        ["Vegetable Stir Fry", "Grilled Fish"],
        ["Okra Soup", "Wheat Swallow (Small)", "Grilled Catfish"],
      ],
    },

    // ── Day 46 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Pap", "Groundnuts", "Sliced Cucumber"],
        ["Moi Moi", "Boiled Egg", "Green Tea"],
        ["Oats", "Chia Seeds", "Sliced Pear"],
      ],
      "lunch": [
        ["Rice and Beans (Half-Half)", "Grilled Chicken", "Spinach Sauce"],
        ["Ofada Rice", "Fish Stew", "Steamed Mixed Greens"],
        ["Brown Rice", "Grilled Catfish", "Vegetable Stew"],
      ],
      "dinner": [
        ["Okra Soup (Light)", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Stir-fried Ugwu & Carrot", "Boiled Egg"],
        ["Fruit Salad (Guava, Pawpaw, Pear)", "Unsweetened Yogurt"],
      ],
    },

    // ── Day 47 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Oatmeal", "Sliced Pear", "Groundnuts"],
        ["Boiled Sweet Potato", "Boiled Egg", "Green Tea"],
        ["Moi Moi", "Sliced Apple", "Warm Lemon Water"],
      ],
      "lunch": [
        ["Brown Rice", "Turkey (Skinless)", "Vegetable Stew"],
        ["Beans Porridge", "Smoked Fish", "Wilted Ugwu"],
        ["Native Rice", "Grilled Chicken", "Spinach Sauce"],
      ],
      "dinner": [
        ["Fruit Salad (Pawpaw, Watermelon, Guava)", "Unsweetened Yogurt"],
        ["Garden Egg Sauce", "Grilled Fish", "Steamed Ugu"],
        ["Vegetable Soup", "Wheat Swallow (Small)"],
      ],
    },

    // ── Day 48 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Moi Moi", "Apple", "Green Tea (No Sugar)"],
        ["Oats", "Groundnuts", "Sliced Orange"],
        ["Unsweetened Yogurt", "Tigernuts", "Sliced Cucumber"],
      ],
      "lunch": [
        ["Native Rice", "Grilled Fish", "Ugu Sauce"],
        ["Brown Rice", "Grilled Chicken", "Mixed Vegetable Stew"],
        ["Ofada Rice", "Fish Stew", "Steamed Broccoli"],
      ],
      "dinner": [
        ["Boiled Unripe Plantain", "Vegetable Sauce", "Grilled Fish"],
        ["Okra Soup", "Wheat Swallow (Small)", "Grilled Catfish"],
        ["Cucumber Salad", "Boiled Egg", "Groundnuts"],
      ],
    },

    // ── Day 49 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Yogurt (Plain)", "Tigernuts", "Sliced Pear"],
        ["Oats", "Flaxseeds", "Sliced Apple"],
        ["Boiled Eggs (x2)", "Avocado", "Warm Green Tea"],
      ],
      "lunch": [
        ["Unripe Plantain Porridge", "Smoked Fish", "Ugu & Spinach"],
        ["Brown Rice (Small)", "Grilled Chicken", "Garden Egg Sauce"],
        ["Ofada Rice", "Fish Stew", "Steamed Vegetables"],
      ],
      "dinner": [
        ["Mixed Fruits (Guava, Watermelon, Pawpaw)", "Groundnuts"],
        ["Vegetable Stir Fry", "Grilled Tilapia"],
        ["Beans Porridge", "Steamed Ugu", "Sliced Cucumber"],
      ],
    },

    // ── Day 50 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Pap", "Boiled Eggs (x2)", "Sliced Cucumber"],
        ["Oatmeal", "Chia Seeds", "Sliced Banana (Half)"],
        ["Moi Moi", "Groundnuts", "Green Tea"],
      ],
      "lunch": [
        ["Beans Porridge", "Turkey (Skinless)", "Wilted Ugwu"],
        ["Native Rice", "Grilled Fish", "Mixed Vegetable Sauce"],
        ["Brown Rice", "Grilled Chicken", "Spinach Stew"],
      ],
      "dinner": [
        ["Vegetable Soup (Ugu)", "Grilled Fish"],
        ["Garden Egg Salad", "Boiled Egg", "Unsweetened Yogurt"],
        ["Okra Soup (Light)", "Wheat Swallow (Small)"],
      ],
    },

    // ── Day 51 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Oats", "Sliced Banana (Half)", "Groundnuts"],
        ["Moi Moi", "Boiled Egg", "Green Tea (No Sugar)"],
        ["Boiled Sweet Potato", "Egg Sauce (Light)", "Sliced Cucumber"],
      ],
      "lunch": [
        ["Brown Rice", "Smoked Fish", "Vegetable Salad"],
        ["Ofada Rice", "Grilled Chicken", "Ugu Sauce"],
        ["Unripe Plantain Porridge", "Grilled Catfish", "Mixed Greens"],
      ],
      "dinner": [
        ["Garden Egg Salad", "Boiled Egg", "Groundnuts"],
        ["Vegetable Soup", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Stir-fried Vegetables (Carrot, Ugu, Pepper)", "Grilled Tilapia"],
      ],
    },

    // ── Day 52 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Akara (Baked)", "Green Tea (No Sugar)", "Sliced Cucumber"],
        ["Oatmeal", "Flaxseeds", "Sliced Pear"],
        ["Unsweetened Yogurt", "Groundnuts", "Sliced Apple"],
      ],
      "lunch": [
        ["Ofada Rice", "Grilled Chicken", "Steamed Ugu"],
        ["Native Rice", "Fish Stew", "Mixed Vegetables"],
        ["Brown Rice", "Grilled Catfish", "Garden Egg Sauce"],
      ],
      "dinner": [
        ["Fruit Bowl (Guava, Pawpaw, Pear)", "Groundnuts"],
        ["Okra Soup", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Beans Porridge", "Steamed Spinach"],
      ],
    },

    // ── Day 53 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Boiled Yam (Small)", "Boiled Egg", "Green Tea"],
        ["Oats", "Chia Seeds", "Sliced Orange"],
        ["Moi Moi", "Sliced Cucumber", "Warm Lemon Water"],
      ],
      "lunch": [
        ["Vegetable Jollof Rice (Small)", "Grilled Fish", "Sliced Garden Egg"],
        ["Brown Rice", "Grilled Chicken", "Ugu & Tomato Sauce"],
        ["Ofada Rice", "Fish Stew", "Steamed Broccoli"],
      ],
      "dinner": [
        ["Steamed Mixed Vegetables", "Grilled Catfish"],
        ["Vegetable Soup", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Garden Egg Salad", "Boiled Egg", "Groundnuts"],
      ],
    },

    // ── Day 54 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Boiled Sweet Potato", "Sliced Apple", "Green Tea"],
        ["Oatmeal", "Groundnuts", "Sliced Banana (Half)"],
        ["Moi Moi", "Boiled Egg", "Warm Lemon Water"],
      ],
      "lunch": [
        ["Rice and Beans (Half-Half)", "Grilled Fish", "Spinach Sauce"],
        ["Brown Rice", "Turkey (Skinless)", "Vegetable Stew"],
        ["Native Rice", "Grilled Chicken", "Mixed Greens"],
      ],
      "dinner": [
        ["Vegetable Salad (Tomato, Cucumber, Carrot)", "Grilled Fish"],
        ["Okra Soup", "Wheat Swallow (Small)", "Grilled Catfish"],
        ["Beans Porridge", "Steamed Ugu", "Sliced Cucumber"],
      ],
    },

    // ── Day 55 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Pap", "Moi Moi", "Sliced Cucumber"],
        ["Oats", "Flaxseeds", "Sliced Pear"],
        ["Unsweetened Yogurt", "Groundnuts", "Sliced Apple"],
      ],
      "lunch": [
        ["Native Rice", "Turkey (Skinless)", "Vegetable Sauce"],
        ["Ofada Rice", "Grilled Fish", "Steamed Vegetables"],
        ["Brown Rice (Small)", "Grilled Chicken", "Garden Egg Sauce"],
      ],
      "dinner": [
        ["Okra Soup (Light)", "Wheat Swallow (Small)"],
        ["Vegetable Stir Fry", "Grilled Fish"],
        ["Fruit Salad (Guava, Watermelon, Pawpaw)", "Groundnuts"],
      ],
    },

    // ── Day 56 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Yogurt (Plain)", "Sliced Orange", "Groundnuts"],
        ["Oatmeal", "Chia Seeds", "Sliced Banana (Half)"],
        ["Moi Moi", "Boiled Egg", "Green Tea"],
      ],
      "lunch": [
        ["Beans Porridge", "Grilled Chicken", "Spinach Sauce"],
        ["Brown Rice", "Fish Stew", "Steamed Ugwu & Tomato"],
        ["Ofada Rice", "Grilled Catfish", "Mixed Vegetables"],
      ],
      "dinner": [
        ["Vegetable Soup", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Garden Egg Sauce", "Boiled Egg", "Wilted Ugu"],
        ["Stir-fried Carrots & Ugu", "Grilled Tilapia"],
      ],
    },

    // ── Day 57 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Oatmeal", "Groundnuts", "Sliced Apple"],
        ["Moi Moi", "Sliced Pear", "Green Tea (No Sugar)"],
        ["Boiled Sweet Potato", "Scrambled Eggs", "Sliced Cucumber"],
      ],
      "lunch": [
        ["Yam Porridge", "Grilled Chicken", "Ugu Leaf"],
        ["Native Rice", "Fish Stew", "Mixed Greens"],
        ["Brown Rice", "Grilled Catfish", "Vegetable Sauce"],
      ],
      "dinner": [
        ["Garden Egg Sauce", "Grilled Fish", "Steamed Spinach"],
        ["Okra Soup", "Wheat Swallow (Small)", "Grilled Catfish"],
        ["Beans Porridge", "Sliced Cucumber", "Groundnuts"],
      ],
    },

    // ── Day 58 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Pap", "Boiled Egg", "Sliced Cucumber"],
        ["Oats", "Chia Seeds", "Sliced Apple"],
        ["Moi Moi", "Groundnuts", "Warm Lemon Water"],
      ],
      "lunch": [
        ["Ofada Rice", "Turkey (Skinless)", "Steamed Vegetables"],
        ["Brown Rice", "Grilled Chicken", "Garden Egg Sauce"],
        ["Beans Porridge", "Smoked Fish", "Wilted Ugwu"],
      ],
      "dinner": [
        ["Cucumber Salad", "Boiled Egg", "Unsweetened Yogurt"],
        ["Vegetable Soup", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Okra Soup (Light)", "Grilled Tilapia"],
      ],
    },

    // ── Day 59 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Oats", "Sliced Apple", "Groundnuts"],
        ["Boiled Yam (Small)", "Grilled Fish", "Green Tea"],
        ["Moi Moi", "Boiled Egg", "Sliced Cucumber"],
      ],
      "lunch": [
        ["Brown Rice", "Fish Stew", "Vegetable Salad"],
        ["Native Rice", "Grilled Chicken", "Ugu Sauce"],
        ["Unripe Plantain Porridge", "Smoked Catfish", "Mixed Greens"],
      ],
      "dinner": [
        ["Beans Porridge", "Steamed Spinach", "Sliced Cucumber"],
        ["Vegetable Soup", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Garden Egg Salad", "Boiled Egg", "Groundnuts"],
      ],
    },

    // ── Day 60 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Pap", "Boiled Egg", "Sliced Cucumber"],
        ["Oatmeal", "Flaxseeds", "Sliced Pear"],
        ["Moi Moi", "Green Tea (No Sugar)", "Sliced Orange"],
      ],
      "lunch": [
        ["Native Rice", "Grilled Chicken", "Spinach Stew"],
        ["Rice and Beans (Half-Half)", "Grilled Fish", "Mixed Greens"],
        ["Ofada Rice", "Fish Stew", "Steamed Broccoli"],
      ],
      "dinner": [
        ["Garden Egg Salad", "Boiled Egg", "Groundnuts"],
        ["Okra Soup", "Wheat Swallow (Small)", "Grilled Catfish"],
        ["Vegetable Stir Fry (Ugwu, Carrot, Pepper)", "Grilled Tilapia"],
      ],
    },

    // ── Day 61 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Moi Moi", "Green Tea (No Sugar)", "Sliced Cucumber"],
        ["Oats", "Groundnuts", "Sliced Apple"],
        ["Boiled Eggs (x2)", "Avocado Slices", "Warm Lemon Water"],
      ],
      "lunch": [
        ["Brown Rice", "Fish Stew", "Steamed Ugu & Tomato"],
        ["Yam Porridge", "Smoked Fish", "Ugwu Leaf"],
        ["Native Rice", "Grilled Chicken (Skinless)", "Vegetable Sauce"],
      ],
      "dinner": [
        ["Vegetable Soup (Ugu)", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Garden Egg Sauce", "Boiled Egg", "Steamed Spinach"],
        ["Okra Soup (Light)", "Grilled Catfish"],
      ],
    },

    // ── Day 62 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Moi Moi", "Green Tea", "Sliced Pear"],
        ["Oatmeal", "Chia Seeds", "Groundnuts"],
        ["Unsweetened Yogurt", "Tigernuts", "Sliced Apple"],
      ],
      "lunch": [
        ["Rice and Beans (Half-Half)", "Grilled Fish", "Steamed Greens"],
        ["Brown Rice", "Grilled Chicken", "Garden Egg Sauce"],
        ["Ofada Rice", "Fish Stew", "Mixed Vegetables"],
      ],
      "dinner": [
        ["Garden Egg Salad", "Boiled Egg", "Groundnuts"],
        ["Vegetable Stir Fry (Carrot, Ugwu, Pepper)", "Grilled Tilapia"],
        ["Okra Soup", "Wheat Swallow (Small)", "Grilled Catfish"],
      ],
    },

    // ── Day 63 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Boiled Sweet Potato", "Egg Sauce (Light)", "Green Tea"],
        ["Oats", "Flaxseeds", "Sliced Orange"],
        ["Moi Moi", "Sliced Cucumber", "Warm Green Tea"],
      ],
      "lunch": [
        ["Brown Rice", "Turkey (Skinless)", "Vegetable Stew"],
        ["Ofada Rice", "Fish Stew", "Steamed Broccoli & Ugu"],
        ["Unripe Plantain Porridge", "Grilled Catfish", "Mixed Greens"],
      ],
      "dinner": [
        ["Fruit Bowl (Guava, Pawpaw, Watermelon)", "Groundnuts"],
        ["Vegetable Soup", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Cucumber & Garden Egg Salad", "Boiled Egg"],
      ],
    },

    // ── Day 64 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Yogurt (Plain)", "Groundnuts", "Sliced Pear"],
        ["Oatmeal", "Chia Seeds", "Sliced Apple"],
        ["Boiled Yam (Small)", "Egg Sauce (Light)", "Warm Lemon Water"],
      ],
      "lunch": [
        ["Ofada Rice", "Turkey (Skinless)", "Vegetable Sauce"],
        ["Brown Rice", "Grilled Catfish", "Spinach Stew"],
        ["Native Rice", "Grilled Chicken", "Mixed Greens"],
      ],
      "dinner": [
        ["Vegetable Stir Fry", "Grilled Fish"],
        ["Beans Porridge", "Ugwu Sauce", "Sliced Cucumber"],
        ["Garden Egg Salad", "Boiled Egg", "Unsweetened Yogurt"],
      ],
    },

    // ── Day 65 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Akara (Baked)", "Unsweetened Pap (Light)", "Green Tea"],
        ["Moi Moi", "Boiled Egg", "Sliced Cucumber"],
        ["Oats", "Groundnuts", "Sliced Apple"],
      ],
      "lunch": [
        ["Beans Porridge", "Grilled Chicken", "Spinach & Ugwu Sauce"],
        ["Brown Rice", "Fish Stew", "Steamed Vegetables"],
        ["Ofada Rice", "Grilled Catfish", "Garden Egg Sauce"],
      ],
      "dinner": [
        ["Cucumber Salad", "Boiled Egg", "Groundnuts"],
        ["Okra Soup", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Vegetable Soup (Ugu)", "Grilled Tilapia"],
      ],
    },

    // ── Day 66 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Oatmeal", "Sliced Banana (Half)", "Groundnuts"],
        ["Moi Moi", "Green Tea (No Sugar)", "Sliced Orange"],
        ["Boiled Sweet Potato", "Boiled Egg", "Warm Lemon Water"],
      ],
      "lunch": [
        ["Brown Rice", "Grilled Chicken", "Vegetable Stew"],
        ["Native Rice", "Smoked Fish", "Spinach Sauce"],
        ["Ofada Rice", "Fish Stew", "Steamed Mixed Greens"],
      ],
      "dinner": [
        ["Okra Soup (Light)", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Fruit Salad (Guava, Pawpaw, Pear)", "Groundnuts"],
        ["Stir-fried Vegetables (Ugwu, Carrot)", "Grilled Catfish"],
      ],
    },

    // ── Day 67 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Pap", "Groundnuts", "Sliced Cucumber"],
        ["Oats", "Chia Seeds", "Sliced Pear"],
        ["Moi Moi", "Boiled Egg", "Green Tea"],
      ],
      "lunch": [
        ["Vegetable Jollof Rice (Small)", "Grilled Fish", "Sliced Garden Egg"],
        ["Brown Rice", "Grilled Chicken", "Ugu Stew"],
        ["Beans Porridge", "Smoked Fish", "Wilted Spinach"],
      ],
      "dinner": [
        ["Vegetable Salad (Tomato, Cucumber, Carrot)", "Grilled Fish"],
        ["Garden Egg Sauce", "Boiled Egg", "Steamed Ugwu"],
        ["Okra Soup", "Wheat Swallow (Small)", "Grilled Tilapia"],
      ],
    },

    // ── Day 68 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Boiled Yam (Small)", "Egg Sauce (Light)", "Green Tea"],
        ["Oatmeal", "Flaxseeds", "Sliced Apple"],
        ["Moi Moi", "Sliced Cucumber", "Warm Lemon Water"],
      ],
      "lunch": [
        ["Unripe Plantain Porridge", "Grilled Chicken", "Chopped Ugu"],
        ["Ofada Rice", "Fish Stew", "Steamed Broccoli"],
        ["Brown Rice", "Turkey (Skinless)", "Vegetable Sauce"],
      ],
      "dinner": [
        ["Vegetable Soup (Light)", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Beans Porridge", "Steamed Ugu", "Sliced Cucumber"],
        ["Garden Egg Salad", "Boiled Egg", "Groundnuts"],
      ],
    },

    // ── Day 69 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Yogurt (Plain)", "Tigernuts", "Sliced Pear"],
        ["Oats", "Groundnuts", "Sliced Orange"],
        ["Boiled Eggs (x2)", "Avocado", "Green Tea (No Sugar)"],
      ],
      "lunch": [
        ["Rice and Beans (Half-Half)", "Grilled Fish", "Mixed Greens"],
        ["Native Rice", "Grilled Chicken", "Spinach Sauce"],
        ["Brown Rice (Small)", "Smoked Catfish", "Vegetable Stew"],
      ],
      "dinner": [
        ["Garden Egg Sauce", "Grilled Fish", "Steamed Ugwu"],
        ["Okra Soup (Light)", "Wheat Swallow (Small)"],
        ["Stir-fried Mixed Vegetables", "Boiled Egg", "Groundnuts"],
      ],
    },

    // ── Day 70 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Oats", "Sliced Apple", "Groundnuts"],
        ["Moi Moi", "Boiled Egg", "Green Tea"],
        ["Boiled Sweet Potato", "Egg Sauce (Light)", "Sliced Cucumber"],
      ],
      "lunch": [
        ["Brown Rice", "Grilled Fish", "Vegetable Salad"],
        ["Ofada Rice", "Grilled Chicken", "Garden Egg Sauce"],
        ["Beans Porridge", "Smoked Fish", "Wilted Ugwu"],
      ],
      "dinner": [
        ["Vegetable Stir Fry (Carrot, Ugu, Pepper)", "Grilled Tilapia"],
        ["Okra Soup", "Wheat Swallow (Small)", "Grilled Catfish"],
        ["Fruit Salad (Guava, Pawpaw, Watermelon)", "Groundnuts"],
      ],
    },

    // ── Day 71 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Moi Moi", "Orange Segments", "Green Tea"],
        ["Oatmeal", "Chia Seeds", "Sliced Apple"],
        ["Unsweetened Yogurt", "Groundnuts", "Sliced Guava"],
      ],
      "lunch": [
        ["Brown Rice", "Grilled Chicken", "Vegetable Sauce"],
        ["Rice and Beans (Half-Half)", "Grilled Fish", "Steamed Ugu"],
        ["Ofada Rice", "Fish Stew", "Steamed Mixed Greens"],
      ],
      "dinner": [
        ["Okra Soup (Light)", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Garden Egg Salad", "Boiled Egg", "Groundnuts"],
        ["Beans Porridge", "Steamed Spinach", "Sliced Cucumber"],
      ],
    },

    // ── Day 72 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Pap", "Boiled Egg", "Sliced Cucumber"],
        ["Oats", "Flaxseeds", "Sliced Banana (Half)"],
        ["Moi Moi", "Green Tea (No Sugar)", "Sliced Pear"],
      ],
      "lunch": [
        ["Yam Porridge", "Grilled Chicken", "Ugu Leaf"],
        ["Brown Rice", "Fish Stew", "Mixed Vegetables"],
        ["Native Rice", "Grilled Catfish", "Spinach Sauce"],
      ],
      "dinner": [
        ["Vegetable Soup (Ugu)", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Garden Egg Sauce", "Smoked Fish", "Steamed Broccoli"],
        ["Cucumber Salad", "Boiled Egg", "Unsweetened Yogurt"],
      ],
    },

    // ── Day 73 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Oatmeal", "Sliced Apple", "Chia Seeds"],
        ["Moi Moi", "Boiled Egg", "Green Tea"],
        ["Boiled Yam (Small)", "Egg Sauce (Light)", "Sliced Cucumber"],
      ],
      "lunch": [
        [
          "Vegetable Jollof Rice (Small)",
          "Grilled Chicken",
          "Sliced Garden Egg",
        ],
        ["Brown Rice", "Grilled Catfish", "Ugu Stew"],
        ["Ofada Rice", "Fish Stew", "Steamed Carrots & Spinach"],
      ],
      "dinner": [
        ["Cucumber & Garden Egg Salad", "Boiled Egg", "Groundnuts"],
        ["Okra Soup", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Vegetable Stir Fry", "Grilled Tilapia"],
      ],
    },

    // ── Day 74 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Yogurt (Plain)", "Sliced Apple", "Groundnuts"],
        ["Oats", "Groundnuts", "Sliced Pear"],
        ["Boiled Sweet Potato", "Boiled Egg", "Warm Green Tea"],
      ],
      "lunch": [
        ["Brown Rice", "Turkey (Skinless)", "Garden Egg Sauce"],
        ["Unripe Plantain Porridge", "Grilled Fish", "Chopped Ugu"],
        ["Native Rice", "Grilled Chicken", "Mixed Greens"],
      ],
      "dinner": [
        ["Beans Porridge", "Steamed Spinach"],
        ["Garden Egg Sauce", "Grilled Catfish", "Wilted Ugu"],
        ["Vegetable Soup", "Wheat Swallow (Small)", "Grilled Fish"],
      ],
    },

    // ── Day 75 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Moi Moi", "Green Tea (No Sugar)", "Sliced Cucumber"],
        ["Oatmeal", "Flaxseeds", "Sliced Orange"],
        ["Boiled Eggs (x2)", "Avocado Slices", "Warm Lemon Water"],
      ],
      "lunch": [
        ["Beans Porridge", "Fish", "Wilted Spinach"],
        ["Brown Rice", "Grilled Chicken", "Vegetable Stew"],
        ["Ofada Rice", "Turkey (Skinless)", "Steamed Mixed Greens"],
      ],
      "dinner": [
        ["Okra Soup (Light)", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Stir-fried Ugu & Carrot", "Boiled Egg"],
        ["Mixed Fruits (Guava, Pawpaw, Watermelon)", "Groundnuts"],
      ],
    },

    // ── Day 76 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Oats", "Sliced Orange", "Groundnuts"],
        ["Boiled Sweet Potato", "Egg Sauce (Light)", "Green Tea"],
        ["Moi Moi", "Sliced Cucumber", "Warm Lemon Water"],
      ],
      "lunch": [
        ["Brown Rice", "Grilled Fish", "Steamed Ugu & Tomato Sauce"],
        ["Native Rice", "Grilled Chicken", "Spinach Stew"],
        ["Ofada Rice", "Fish Stew", "Mixed Vegetables"],
      ],
      "dinner": [
        ["Garden Egg Sauce", "Boiled Egg", "Steamed Ugwu"],
        ["Vegetable Soup", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Beans Porridge", "Spinach", "Sliced Cucumber"],
      ],
    },

    // ── Day 77 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Yogurt (Plain)", "Groundnuts", "Sliced Apple"],
        ["Oatmeal", "Chia Seeds", "Sliced Banana (Half)"],
        ["Akara (Baked)", "Green Tea (No Sugar)", "Sliced Pear"],
      ],
      "lunch": [
        ["Ofada Rice", "Grilled Chicken", "Ugu Sauce"],
        ["Brown Rice", "Fish Stew", "Garden Egg Stew"],
        ["Beans Porridge", "Smoked Catfish", "Wilted Ugwu"],
      ],
      "dinner": [
        ["Fruit Salad (Pawpaw, Guava, Pear)", "Unsweetened Yogurt"],
        ["Okra Soup", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Vegetable Stir Fry (Ugwu, Carrot)", "Grilled Tilapia"],
      ],
    },

    // ── Day 78 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Moi Moi", "Sliced Apple", "Green Tea"],
        ["Oats", "Groundnuts", "Sliced Pear"],
        ["Boiled Yam (Small)", "Boiled Egg", "Warm Lemon Water"],
      ],
      "lunch": [
        ["Native Rice", "Fish", "Ugu Sauce"],
        ["Brown Rice (Small)", "Grilled Chicken", "Vegetable Stew"],
        ["Ofada Rice", "Turkey (Skinless)", "Steamed Broccoli & Carrots"],
      ],
      "dinner": [
        ["Garden Egg Salad", "Boiled Egg", "Groundnuts"],
        ["Vegetable Soup (Oha)", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Stir-fried Mixed Vegetables", "Grilled Catfish"],
      ],
    },

    // ── Day 79 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Pap", "Boiled Egg", "Sliced Cucumber"],
        ["Oatmeal", "Flaxseeds", "Sliced Apple"],
        ["Moi Moi", "Green Tea (No Sugar)", "Groundnuts"],
      ],
      "lunch": [
        ["Beans Porridge", "Fish", "Steamed Spinach"],
        ["Brown Rice", "Grilled Chicken", "Vegetable Sauce"],
        ["Unripe Plantain Porridge", "Smoked Mackerel", "Chopped Ugwu"],
      ],
      "dinner": [
        ["Mixed Fruits (Guava, Pawpaw, Watermelon)", "Groundnuts"],
        ["Okra Soup (Light)", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Garden Egg Sauce", "Boiled Egg", "Steamed Ugu"],
      ],
    },

    // ── Day 80 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Yogurt (Plain)", "Groundnuts", "Sliced Pear"],
        ["Oats", "Chia Seeds", "Sliced Apple"],
        ["Boiled Sweet Potato", "Egg Sauce (Light)", "Green Tea"],
      ],
      "lunch": [
        ["Ofada Rice", "Grilled Fish", "Steamed Mixed Greens"],
        ["Brown Rice", "Turkey (Skinless)", "Vegetable Stew"],
        ["Native Rice", "Grilled Chicken", "Garden Egg Sauce"],
      ],
      "dinner": [
        ["Beans Porridge", "Spinach", "Cucumber Slices"],
        ["Vegetable Stir Fry (Carrot, Ugu, Pepper)", "Grilled Tilapia"],
        ["Okra Soup", "Wheat Swallow (Small)", "Grilled Catfish"],
      ],
    },

    // ── Day 81 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Moi Moi", "Green Tea (No Sugar)", "Sliced Cucumber"],
        ["Oatmeal", "Groundnuts", "Sliced Orange"],
        ["Boiled Eggs (x2)", "Avocado Slices", "Warm Lemon Water"],
      ],
      "lunch": [
        ["Brown Rice", "Grilled Chicken", "Ugu & Tomato Sauce"],
        ["Yam Porridge", "Smoked Fish", "Ugwu Leaf"],
        ["Ofada Rice", "Fish Stew", "Steamed Broccoli"],
      ],
      "dinner": [
        ["Vegetable Soup (Ugu)", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Garden Egg Sauce", "Boiled Egg", "Wilted Spinach"],
        ["Okra Soup (Light)", "Grilled Catfish"],
      ],
    },

    // ── Day 82 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Oats", "Sliced Apple", "Groundnuts"],
        ["Moi Moi", "Boiled Egg", "Sliced Cucumber"],
        ["Unsweetened Yogurt", "Tigernuts", "Sliced Banana (Half)"],
      ],
      "lunch": [
        ["Rice and Beans (Half-Half)", "Grilled Fish", "Spinach Stew"],
        ["Brown Rice", "Grilled Chicken", "Vegetable Sauce"],
        ["Native Rice", "Fish Stew", "Steamed Leafy Greens"],
      ],
      "dinner": [
        ["Okra Soup (Light)", "Wheat Swallow (Small)"],
        ["Fruit Salad (Guava, Pawpaw, Watermelon)", "Groundnuts"],
        ["Garden Egg Salad", "Boiled Egg", "Unsweetened Yogurt"],
      ],
    },

    // ── Day 83 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Moi Moi", "Tea (No Sugar)", "Sliced Cucumber"],
        ["Oatmeal", "Chia Seeds", "Sliced Pear"],
        ["Boiled Sweet Potato", "Boiled Egg", "Warm Green Tea"],
      ],
      "lunch": [
        ["Native Rice", "Grilled Chicken", "Mixed Vegetable Sauce"],
        ["Brown Rice", "Grilled Catfish", "Ugu Sauce"],
        ["Ofada Rice", "Fish Stew", "Steamed Broccoli & Carrots"],
      ],
      "dinner": [
        ["Vegetable Stir Fry (Ugwu, Carrot, Pepper)", "Grilled Fish"],
        ["Okra Soup", "Wheat Swallow (Small)", "Grilled Tilapia"],
        ["Beans Porridge", "Steamed Spinach"],
      ],
    },

    // ── Day 84 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Pap", "Boiled Egg", "Sliced Orange"],
        ["Oats", "Flaxseeds", "Groundnuts"],
        ["Moi Moi", "Sliced Cucumber", "Green Tea (No Sugar)"],
      ],
      "lunch": [
        ["Vegetable Soup (Oha)", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Brown Rice", "Grilled Chicken", "Garden Egg Sauce"],
        ["Ofada Rice", "Turkey (Skinless)", "Steamed Vegetables"],
      ],
      "dinner": [
        ["Mixed Fruits (Guava, Pawpaw, Pear)", "Groundnuts"],
        ["Vegetable Stir Fry", "Grilled Catfish"],
        ["Beans Porridge", "Spinach", "Sliced Cucumber"],
      ],
    },

    // ── Day 85 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Yogurt (Plain)", "Sliced Apple", "Chia Seeds"],
        ["Oatmeal", "Groundnuts", "Sliced Orange"],
        ["Boiled Yam (Small)", "Egg Sauce (Light)", "Warm Lemon Water"],
      ],
      "lunch": [
        ["Brown Rice", "Grilled Fish", "Ugu & Tomato Sauce"],
        ["Native Rice", "Grilled Chicken", "Mixed Greens"],
        ["Beans Porridge", "Smoked Catfish", "Wilted Ugwu"],
      ],
      "dinner": [
        ["Garden Egg Salad", "Boiled Egg", "Groundnuts"],
        ["Vegetable Soup", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Okra Soup (Light)", "Grilled Tilapia"],
      ],
    },

    // ── Day 86 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Boiled Yam (Small)", "Boiled Egg", "Green Tea"],
        ["Oats", "Chia Seeds", "Sliced Pear"],
        ["Moi Moi", "Groundnuts", "Sliced Apple"],
      ],
      "lunch": [
        ["Ofada Rice", "Grilled Catfish", "Steamed Ugu & Tomato"],
        ["Brown Rice", "Grilled Chicken", "Vegetable Stew"],
        ["Unripe Plantain Porridge", "Smoked Fish", "Chopped Greens"],
      ],
      "dinner": [
        ["Steamed Vegetables (Ugwu, Carrot, Green Pepper)", "Grilled Fish"],
        ["Okra Soup", "Wheat Swallow (Small)", "Grilled Catfish"],
        ["Fruit Bowl (Guava, Watermelon, Pawpaw)", "Groundnuts"],
      ],
    },

    // ── Day 87 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Moi Moi", "Sliced Orange", "Green Tea (No Sugar)"],
        ["Oatmeal", "Flaxseeds", "Sliced Apple"],
        ["Boiled Eggs (x2)", "Avocado", "Warm Green Tea"],
      ],
      "lunch": [
        ["Brown Rice", "Fish", "Mixed Vegetable Stew"],
        ["Native Rice", "Grilled Chicken", "Ugu Sauce"],
        ["Ofada Rice", "Turkey (Skinless)", "Steamed Vegetables"],
      ],
      "dinner": [
        ["Vegetable Stir Fry (Ugwu, Carrot)", "Grilled Fish"],
        ["Garden Egg Sauce", "Boiled Egg", "Steamed Ugu"],
        ["Beans Porridge", "Sliced Cucumber", "Groundnuts"],
      ],
    },

    // ── Day 88 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Unsweetened Pap", "Moi Moi", "Sliced Cucumber"],
        ["Oats", "Groundnuts", "Sliced Banana (Half)"],
        ["Unsweetened Yogurt", "Tigernuts", "Sliced Pear"],
      ],
      "lunch": [
        ["Rice and Beans (Half-Half)", "Chicken", "Spinach Sauce"],
        ["Brown Rice", "Grilled Catfish", "Garden Egg Sauce"],
        ["Ofada Rice", "Fish Stew", "Steamed Mixed Greens"],
      ],
      "dinner": [
        ["Okra Soup (Light)", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Fruit Salad (Guava, Pawpaw, Pear)", "Groundnuts"],
        ["Beans Porridge", "Steamed Ugu", "Cucumber Slices"],
      ],
    },

    // ── Day 89 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Oats", "Sliced Apple", "Groundnuts"],
        ["Moi Moi", "Green Tea (No Sugar)", "Boiled Egg"],
        ["Boiled Sweet Potato", "Egg Sauce (Light)", "Sliced Cucumber"],
      ],
      "lunch": [
        ["Native Rice", "Fish", "Ugu Sauce"],
        ["Brown Rice", "Grilled Chicken", "Vegetable Stew"],
        ["Ofada Rice", "Grilled Catfish", "Steamed Broccoli"],
      ],
      "dinner": [
        ["Vegetable Soup", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Garden Egg Salad", "Boiled Egg", "Unsweetened Yogurt"],
        ["Okra Soup", "Grilled Tilapia"],
      ],
    },

    // ── Day 90 ─────────────────────────────────────────────────────────────────
    {
      "breakfast": [
        ["Oatmeal", "Sliced Orange", "Chia Seeds"],
        ["Moi Moi", "Boiled Egg", "Warm Lemon Water"],
        ["Unsweetened Yogurt", "Groundnuts", "Sliced Apple"],
      ],
      "lunch": [
        ["Ofada Rice", "Fish Stew", "Steamed Mixed Vegetables"],
        ["Brown Rice", "Grilled Chicken", "Garden Egg Sauce"],
        ["Unripe Plantain Porridge", "Smoked Mackerel", "Chopped Ugwu"],
      ],
      "dinner": [
        ["Beans Porridge", "Steamed Spinach", "Sliced Cucumber"],
        ["Vegetable Soup", "Wheat Swallow (Small)", "Grilled Fish"],
        ["Stir-fried Ugu & Carrot", "Grilled Tilapia", "Sliced Avocado"],
      ],
    },
  ];
}
