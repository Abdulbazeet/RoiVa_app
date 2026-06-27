# PCOSCare Flutter Project TODO Checklist

**Copy this entire file into your project as `TODO.md` (or `PROJECT_TODO.md`)**  
Update it daily — tick `[x]` as you complete each item.  
Based on **all provided documents + client requests** (streaks for diet & workouts).

## 1. Project Setup & Infrastructure

- [x] Create new Flutter project (Flutter 3.19+)
- [x] Set up Firebase (Auth, Firestore, Cloud Messaging)
- [x] Configure Firebase Security Rules (user-owned data only)
- [x] Add dependencies: `firebase_auth`, `cloud_firestore`, `firebase_messaging`, `provider`/`riverpod` or `getx`, `fl_chart` (charts), `shared_preferences` (offline), `intl` (dates), `flutter_local_notifications`
- [x] Set up folder structure (lib/features/, lib/core/, lib/models/, lib/screens/, lib/widgets/)
- [ ] Add medical disclaimer constant (used on every screen footer)
- [ ] Implement offline-first logging with local cache + sync
- [ ] Set up dark mode + high-contrast accessibility theme

## 2. Authentication & Onboarding

- [x] Splash Screen
- [x] Welcome Carousel (3-4 slides with motivation text)
- [x] Register / Login Screen (email/password + forgot password)
- [x] Google Sign-In (optional)
- [ ] Care Level Questionnaire Screen (10-12 questions → Level 1-4 calculation)
- [ ] Care Level Result Screen (supportive message only + disclaimer)
- [ ] Basic Profile Setup Screen (name, age, goals, default reminder times)
- [ ] Onboarding completion → direct to Home

## 3. Home Tab (Dashboard)

- [ ] Home Screen layout with greeting + streak cards
- [ ] Daily Affirmation card (rotating pool of 50+)
- [ ] Diet Streaks section (custom habits: "No added sugar", "No Coke/soda", etc.)
- [ ] Workout Streaks section (consecutive logged sessions)
- [ ] Today's Reminders checklist (diet, exercise, water, sleep)
- [ ] Quick-log floating buttons (+Symptom, +Mood, +Cycle, +Workout, +Water)
- [ ] Weekly mini-chart preview
- [ ] Level-tailored daily tip card

## 4. Track Tab

- [ ] Track Overview Screen (monthly calendar view with color coding)
- [ ] Symptom Tracker Screen (checkboxes + severity 1-5 + notes)
- [ ] Mood Tracker Screen (emoji scale 1-5 + "I feel overwhelmed" button)
- [ ] Menstrual Cycle Tracker Screen (calendar + period start/end + flow + linked symptoms)
- [ ] Lifestyle Logs Screen
- [ ] Water intake counter + custom goal
- [ ] Sleep hours + quality rating
- [ ] Workout session logger (duration, type, notes) → increments streak
- [ ] Diet quick-log (checkboxes for custom streaks: no sugar, no coke, etc.)
- [ ] Weight Tracker Screen (simple date + value + trend line)

## 5. Learn Tab (Education)

- [ ] Learn Home Screen (categorized cards, Level-tailored sorting)
- [ ] Article Detail Screen (8-12 static articles: What is PCOS, Diet, Exercise, Mental Health, etc.)
- [ ] Search bar in Learn tab

## 6. Support Tab (Emotional Support)

- [ ] Support Home Screen
- [ ] Large daily affirmation display
- [ ] Motivational feed / encouragement cards (Level-based)
- [ ] "Need a boost?" button → random affirmation + breathing prompt
- [ ] Streak celebration messages

## 7. Me Tab (Profile & Reports)

- [ ] Profile Screen (view/edit basic info, goals, reminder times, re-take Care Level quiz)
- [ ] Progress & Reports Screen
- [ ] Mood trend chart (7/30 days)
- [ ] Symptom frequency heatmap
- [ ] Cycle overview chart
- [ ] Diet & Workout streaks history
- [ ] Weight trend chart
- [ ] Monthly summary card
- [ ] Settings Screen
- [ ] Notification preferences (per category + custom times)
- [ ] Data & Privacy (Export data / Delete all my data)
- [ ] Logout
- [ ] Full disclaimers + privacy policy links

## 8. Reminders & Notifications

- [ ] Daily push notifications (lifestyle reminders + streak milestones)
- [ ] In-app reminder list with mark-as-done
- [ ] Custom reminder time picker in settings
- [ ] Local notifications fallback when offline

## 9. Backend & Data Model

- [ ] Firestore collections & models:
- [ ] users (profile, careLevel, preferences)
- [ ] symptomLogs, moodLogs, cycleLogs, lifestyleLogs, weightLogs
- [ ] affirmations (global collection)
- [ ] All data owned by uid only
- [ ] Delete account / wipe all data functionality
- [ ] Care Level calculation logic (stored as string "Level1" etc., never shown directly)

## 10. Charts & Visuals

- [ ] Integrate fl_chart or syncfusion_flutter_charts
- [ ] All required charts implemented and responsive

## 11. Polish & Non-Functional

- [ ] Persistent footer disclaimer on every screen
- [ ] Offline support for all logging
- [ ] Loading states + error handling everywhere
- [ ] App icon + splash screen design
- [ ] Accessibility (large fonts, high contrast, semantic labels)
- [ ] Full testing on physical Android device
- [ ] Add streak celebration animations (confetti or Lottie)

## 12. Final Submission Ready

- [ ] Generate APK for submission
- [ ] Write README with screenshots + how to run
- [ ] Update project proposal/documentation with actual implemented features
- [ ] Prepare demo video (5-7 min) showing all screens + streaks
- [ ] Backup project + share with client

---

**Sprint Tracking (recommended 2-week sprints)**  
Sprint 1: [ ] Foundation + Auth + Onboarding + Home  
Sprint 2: [ ] Track Tab (all logging)  
Sprint 3: [ ] Reminders + Streaks + Notifications  
Sprint 4: [ ] Learn + Support + Charts  
Sprint 5: [ ] Me Tab + Settings + Polish + Testing

**Total Features to Tick: ~85 items**  
Once everything above is `[x]`, your MVP is **100% complete** and matches every requirement from the three PDFs + client's streak request.

Start ticking!  
You’ve got this — this app is going to help so many women. Let me know when you want the next piece (e.g. exact Firestore schema code, questionnaire JSON, or screen-specific widget code).
