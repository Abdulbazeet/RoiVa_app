# OVIORA – UX ARCHITECTURE & DESIGN SPECIFICATION

## Complete Product Specification for Mobile Application

**Product:** Oviora – PCOS Support Digital Companion  
**Platform:** Mobile (iOS & Android)  
**Document Version:** 1.0  
**Last Updated:** March 2026

---

## EXECUTIVE SUMMARY

Oviora is a mobile-first digital health companion designed for PCOS (Polycystic Ovary Syndrome) patients. The application combines symptom tracking, personalized lifestyle reminders, educational content, and emotional support in an accessible, non-clinical interface. The UX prioritizes simplicity for daily tracking, encouragement through motivational messaging, and insight through visual progress reports.

**Key Design Principles:**

- **Accessibility First:** Designed for patients with varied technical literacy
- **Minimal Friction:** Core actions (tracking, reminding) require <3 taps
- **Progressive Disclosure:** Advanced features available but not overwhelming at first launch
- **Emotional Safety:** Supportive copy, inclusive language, privacy-first approach

---

## 1. INFORMATION ARCHITECTURE

### 1.1 Complete Sitemap

```
ROOT (Tab-Based Navigation)
│
├─ Dashboard (Home)
│   ├─ Daily Status Overview (active journal entry)
│   ├─ Today's Reminders Widget
│   ├─ Progress Snapshot
│   ├─ Quick-Log Menu (overlay/modal)
│   │   ├─ Log Symptom
│   │   ├─ Log Mood
│   │   ├─ Log Meal
│   │   ├─ Log Water
│   │   └─ Log Sleep
│   ├─ Motivational Message of the Day
│   └─ Education Card (rotating featured content)
│
├─ Tracker
│   ├─ Symptom Tracker
│   │   ├─ Symptom Checklist (daily view)
│   │   ├─ Symptom History (calendar/list view)
│   │   ├─ Symptom Detail Screen (tap symptom for notes)
│   │   └─ Add Custom Symptom
│   ├─ Mood Tracker
│   │   ├─ Daily Mood Logging
│   │   ├─ Mood History & Trends
│   │   └─ Mood Journaling
│   ├─ Lifestyle Tracker
│   │   ├─ Water Intake Log
│   │   ├─ Sleep Log
│   │   ├─ Exercise Log
│   │   └─ Meal/Diet Log
│   ├─ Cycle Tracking (if applicable)
│   │   ├─ Period Start/End
│   │   └─ Cycle Calendar View
│   └─ View Details (tap any logged item)
│
├─ Insights
│   ├─ Dashboard (summary view)
│   │   ├─ Weekly/Monthly/Yearly Toggle
│   │   ├─ Symptom Trends Chart
│   │   ├─ Mood Trends Chart
│   │   └─ Lifestyle Stats
│   ├─ Reports
│   │   ├─ Weekly Report (PDF export option)
│   │   ├─ Monthly Report (PDF export option)
│   │   └─ Custom Date Range Report
│   ├─ Correlated Insights (e.g., "Symptoms increase after high sugar intake")
│   └─ Insights Detail Screen (tap any chart for deeper view)
│
├─ Learn
│   ├─ Featured Content (home screen for Learn tab)
│   ├─ Education Library
│   │   ├─ PCOS Basics
│   │   ├─ Nutrition & Diet
│   │   ├─ Exercise & Movement
│   │   ├─ Stress & Sleep
│   │   ├─ Mental Health & Wellbeing
│   │   └─ Medication & Supplements
│   ├─ Article Reader Screen
│   ├─ Video Player Screen
│   ├─ Saved Articles / Bookmarks
│   └─ Search Results
│
├─ Account & Settings
│   ├─ Profile
│   │   ├─ Edit Personal Information
│   │   ├─ Edit Health Baseline
│   │   ├─ Goals & Preferences
│   │   └─ Emergency Contacts (optional)
│   ├─ Reminders & Notifications
│   │   ├─ Reminder Schedule Settings
│   │   │   ├─ Morning Routine Reminder (diet, water, goals)
│   │   │   ├─ Afternoon Check-in
│   │   │   ├─ Evening Reflection
│   │   │   └─ Sleep Reminder
│   │   ├─ Reminder Type Toggles
│   │   └─ Quiet Hours
│   ├─ App Preferences
│   │   ├─ Theme (Light/Dark)
│   │   ├─ Language
│   │   └─ Data & Privacy
│   ├─ Health & Privacy
│   │   ├─ Data Export (personal data download)
│   │   ├─ Delete Account
│   │   └─ Privacy Policy & Terms
│   ├─ About & Support
│   │   ├─ About Oviora
│   │   ├─ FAQ
│   │   ├─ Contact Support
│   │   └─ App Version
│   └─ Logout
│
├─ Onboarding (Only on first launch, accessible via Settings)
│   ├─ Welcome Screen
│   ├─ Login / Sign Up
│   │   ├─ Email Sign Up
│   │   ├─ Email Login
│   │   ├─ Reset Password
│   │   └─ Forgot Password
│   ├─ Health Baseline Setup
│   │   ├─ PCOS Diagnosis Info
│   │   ├─ Current Symptoms
│   │   ├─ Current Medications
│   │   └─ Health Goals
│   ├─ Goal Setting
│   ├─ Reminder Preferences
│   ├─ Privacy & Permissions
│   └─ Done / Enter Dashboard
│
└─ Modals / Overlays
    ├─ Quick Log (floating action or menu)
    ├─ Confirmation Dialogs
    ├─ Date Pickers
    └─ Permission Requests
```

---

### 1.2 Navigation Structure Recommendation

**Recommended Pattern: Bottom Tab Navigation + Contextual Navigation**

| Component         | Recommendation                               | Rationale                                                          |
| ----------------- | -------------------------------------------- | ------------------------------------------------------------------ |
| **Primary Nav**   | 5-Tab Bottom Navigation                      | Mobile-first, thumb-friendly. Each tab is a major content hub.     |
| **Tabs**          | Dashboard, Tracker, Insights, Learn, Account | Logical grouping; Dashboard & Tracker are most frequently accessed |
| **Secondary Nav** | Contextual headers with back buttons         | Reduces cognitive load; users always know where they are           |
| **Quick Actions** | Floating Action Button (FAB) for Quick Log   | Used 5+ times/day; deserves dedicated, findable location           |
| **Settings**      | Hamburger menu in Account tab                | Settings don't need tab prominence; account is clear location      |

**Why NOT:**

- Hamburger menu as primary nav: Hidden navigation leads to discoverability issues for health tracking app
- Side drawer: Takes up screen real estate; bottom nav better for mobile
- Top tabs: Harder to reach on mobile; slower interaction pattern

---

## 2. USER FLOWS

### 2.1 Onboarding & Account Creation Flow

```
START: User opens Oviora for first time
   ↓
[Welcome Screen]
   ├─ "Welcome to Oviora"
   ├─ Illustration of app benefits
   └─ CTA: "Get Started" or "Log In"

   ├─ EXISTING USER PATH:
   │   ↓
   │   [Login Screen]
   │   ├─ Email field
   │   ├─ Password field
   │   ├─ "Forgot Password?" link
   │   └─ Submit: "Log In"
   │       ├─ SUCCESS → Dashboard
   │       ├─ ERROR (wrong credentials) → Error message, try again
   │       ├─ ERROR (no internet) → Retry or continue offline
   │       └─ ERROR (account not found) → "Create new account" prompt
   │
   └─ NEW USER PATH:
       ↓
       [Sign Up Screen]
       ├─ Name field
       ├─ Email field
       ├─ Password field (with requirements: 8+ chars, 1 number, 1 symbol)
       ├─ Confirm password
       ├─ Agree to Terms checkbox
       └─ Submit: "Create Account"
           ├─ SUCCESS → Continue to Health Baseline
           ├─ VALIDATION ERROR (weak password) → Highlight field, show requirements
           ├─ VALIDATION ERROR (email already exists) → Offer login or password reset
           └─ ERROR (network) → Retry or save draft locally

       [Health Baseline Screen]
       ├─ "Tell us about your PCOS"
       ├─ PCOS Diagnosis: radio buttons (Yes, Suspected, Recently Diagnosed)
       ├─ How long diagnosed: dropdown (months/years)
       └─ Next: "Continue"
           ↓
       [Current Symptoms Screen]
       ├─ Multi-select checklist (8-12 most common PCOS symptoms)
       ├─ "You can add more later"
       ├─ Examples: Irregular periods, acne, weight gain, fatigue, hirsutism, etc.
       └─ Next: "Continue"
           ↓
       [Current Medications Screen]
       ├─ "Are you taking any medications?"
       ├─ Optional multi-select or freeform text
       ├─ Examples shown in helper text
       └─ Next: "Continue" (can skip)
           ↓
       [Health Goals Screen]
       ├─ Multi-select: Weight management, Better sleep, Clear skin, Regular cycles, etc.
       ├─ User selects 1-3 primary goals
       └─ Next: "Continue"
           ↓
       [Reminder Preferences Screen]
       ├─ "When should we remind you?"
       ├─ Toggle switches: Morning (time picker), Afternoon (time picker), Evening, Sleep reminder
       ├─ "You can change this anytime"
       └─ Next: "Continue"
           ↓
       [Privacy & Permissions Screen]
       ├─ Explanation of data usage
       ├─ Permission requests (optional): Calendar, Notifications, Health data
       ├─ "Continue without sharing" option
       └─ Next: "Let's Go!"
           ↓
       [Celebration Screen]
       ├─ Checkmark icon animation
       ├─ "Your profile is ready!"
       ├─ First motivational message
       └─ CTA: "Enter Dashboard"
           ↓
       DASHBOARD (Main app)
```

**Decisions & Paths:**

- **If user exits onboarding:** Either prompt to complete later or save progress
- **If user has weak password:** Real-time validation; don't let them proceed
- **If email exists:** Offer password reset or login instead
- **If offline:** Cache onboarding data locally; sync when connection returns

---

### 2.2 Core Action Flow: Daily Symptom & Mood Tracking

```
DAILY TASK: User wants to log daily symptoms and mood

ENTRY POINT A: From Dashboard
   ↓
[Dashboard]
├─ See "Quick Log" button/FAB
├─ User taps FAB
└─ Modal menu appears:
    ├─ Log Symptom
    ├─ Log Mood
    ├─ Log Meal
    ├─ Log Water
    └─ Log Sleep

    → SELECT "Log Symptom"
        ↓
    [Quick Log - Symptom Screen]
    ├─ Date field (defaults to today)
    ├─ Time field (defaults to now)
    ├─ Symptom checklist (pre-populated from user's tracked symptoms)
    │  ├─ Checkbox: Irregular periods
    │  ├─ Checkbox: Acne
    │  ├─ Checkbox: Fatigue
    │  ├─ + Add custom symptom (text field)
    │  └─ Severity slider (1-5) appears when symptom Is selected
    ├─ Notes field (optional textarea)
    └─ CTA: "Save Symptom"
        ├─ SUCCESS → Toast: "Symptom logged ✓"
        │  └─ Return to Dashboard OR offer quick log next item
        └─ ERROR (no symptom selected) → Highlight error, tooltip: "Select at least one symptom"

    → SELECT "Log Mood"
        ↓
    [Quick Log - Mood Screen]
    ├─ Date field (defaults to today)
    ├─ Time field (defaults to now)
    ├─ Mood selector (visual emoji or mood picker)
    │  ├─ Options: 😢 Sad, 😔 Down, 😐 Neutral, 🙂 Good, 😄 Great
    │  └─ Show selected mood large
    ├─ "What triggered this mood?" (optional tags or freeform text)
    │  ├─ Tags: Symptoms, Medication change, Social, Work, Sleep, Food, Other
    │  └─ User can select multiple
    ├─ Journal entry field (optional)
    └─ CTA: "Save Mood"
        └─ SUCCESS → Toast: "Mood logged ✓"

ENTRY POINT B: From Tracker Tab
   ↓
[Tracker - Symptom Tab]
└─ See [Today's Checklist]
   ├─ List of user's symptoms for today
   ├─ Empty state: "No symptoms logged yet"
   ├─ User checks off symptoms
   └─ Each symptom tap opens:
       [Add/Edit Symptom Modal]
       ├─ Symptom name
       ├─ Severity (1-5 slider or buttons)
       ├─ Time of day selector (Morning, Afternoon, Evening, Night)
       ├─ Notes field
       └─ Save button

COMPLETION / SUCCESS STATE:
   ↓
[Dashboard - next reload]
├─ Symptoms now show in "Today's Log" section
├─ Mood appears in "Mood Today"
├─ Motivational message displays (e.g., "Great job logging today! 🎉")
└─ Progress ring slightly advances

EDGE CASES:
- User logs past dates: Allow with date picker validation
- User wants to edit: Tap logged item → Edit screen → Save
- User wants to delete: Tap item → Swipe delete or delete button → Confirm → Delete
- User logs offline: Cache locally, sync when online
```

---

### 2.3 Settings & Profile Management Flow

```
USER WANTS: Update profile, change reminders, or adjust preferences

ENTRY POINT: Account Tab → Settings
   ↓
[Account Tab - Home]
├─ Profile card (name, avatar, "Edit Profile" button)
├─ Menu items:
│  ├─ Edit Profile
│  ├─ Reminders & Notifications
│  ├─ App Preferences
│  ├─ Health & Privacy
│  ├─ About & Support
│  └─ Logout

PATH 1: Edit Profile
   [Edit Profile Screen]
   ├─ Profile photo (tap to change)
   ├─ Name field (text input)
   ├─ Email (display, not editable here; offer "Change Email" if needed)
   ├─ Date of Birth (date picker)
   ├─ Current Symptoms (multi-select, editable)
   ├─ Health Goals (multi-select, editable)
   ├─ Current Medications (freeform)
   ├─ Additional Notes (freeform)
   └─ CTA: "Save Changes"
       ├─ SUCCESS → Toast: "Profile updated ✓" → return to Account tab
       └─ ERROR (network) → Toast: "Save failed. Try again?" with retry

PATH 2: Reminders & Notifications
   [Reminders Settings Screen]
   ├─ Description: "Customize when you'd like to be reminded"
   ├─ Section: Daily Reminders
   │  ├─ Morning Reminder
   │  │  ├─ Toggle ON/OFF
   │  │  └─ Time picker (if enabled)
   │  ├─ Afternoon Check-in
   │  │  ├─ Toggle ON/OFF
   │  │  └─ Time picker
   │  ├─ Evening Reflection
   │  │  ├─ Toggle ON/OFF
   │  │  └─ Time picker
   │  └─ Sleep Reminder
   │     ├─ Toggle ON/OFF
   │     └─ Time picker
   ├─ Section: Notification Preferences
   │  ├─ Push notifications (toggle)
   │  ├─ Sound (toggle)
   │  └─ Vibration (toggle)
   ├─ Quiet Hours
   │  ├─ Toggle ON/OFF
   │  ├─ Start time picker (if enabled)
   │  └─ End time picker
   └─ Changes auto-save with toast confirmation

PATH 3: App Preferences
   [App Preferences Screen]
   ├─ Theme
   │  ├─ Radio: Light
   │  ├─ Radio: Dark
   │  └─ Radio: System default
   ├─ Language
   │  ├─ Dropdown: English, Spanish, French (if applicable)
   ├─ Units
   │  ├─ Weight: KG / LBS
   │  └─ Height: CM / Feet/Inches
   └─ Changes auto-save

PATH 4: Health & Privacy
   [Health & Privacy Screen]
   ├─ Section: Your Data
   │  ├─ "Download My Data" CTA (export as JSON or CSV)
   │  │  └─ Tap → "Preparing your data..." → Download initiated
   │  └─ Explanation: "Get a copy of all your health data"
   ├─ Section: Danger Zone
   │  ├─ "Delete My Account" button (red styling)
   │  └─ Tap → Confirmation dialog:
   │     ├─ "Are you sure? This cannot be undone."
   │     ├─ "All your data will be permanently deleted."
   │     ├─ CTA: "Cancel" and "Delete My Account"
   │     └─ If confirm:
   │        ├─ Enter password to confirm
   │        ├─ SUCCESS → "Account deleted" → Logout → Welcome screen
   │        └─ ERROR → Error message, try again
   └─ Links: Privacy Policy, Terms of Service

PATH 5: Logout
   [Logout Confirmation]
   ├─ "Are you sure you want to log out?"
   ├─ Info: "You'll need to log in again to access your data."
   ├─ CTA: "Cancel" and "Log Out"
   └─ If confirm → Logout → Welcome screen

EDGE CASES:
- User changes email: May require verification email re-send
- User has reminders scheduled: Show warning if disabling all reminders
- User loses network while changing settings: Retry when connection returns
```

---

### 2.4 Error Recovery Flow

```
ERROR SCENARIOS & RECOVERY PATHS

SCENARIO 1: Failed Login
   [Login Screen] → User enters wrong email/password
   ↓
   [Error State - Login]
   ├─ Email field highlighted (red border)
   ├─ Error message: "Email or password is incorrect"
   ├─ Helper text: "Check your details and try again"
   ├─ CTA: "Try Again" (auto-focus email field)
   ├─ Secondary CTA: "Forgot Password?"
   └─ User retries:
      ├─ SUCCESS → Dashboard
      └─ ERROR (3+ failed attempts) → Offer password reset or contact support

SCENARIO 2: Weak Password
   [Sign Up Screen] → User enters weak password
   ↓
   [Error State - Password Validation]
   ├─ Password field highlighted (amber border)
   ├─ Error message: "Password must be at least 8 characters"
   ├─ Requirements list (dynamic, highlighting what's missing):
   │  ├─ ✓ At least 8 characters
   │  ├─ ✗ At least 1 number
   │  ├─ ✓ At least 1 special character (@, #, $, %, etc.)
   │  └─ ✗ At least 1 uppercase letter
   ├─ User updates password
   └─ Requirements auto-update in real-time

SCENARIO 3: Network Error / No Connection
   [Any data submission] → User offline
   ↓
   [Error State - Network]
   ├─ Toast notification: "No internet connection"
   ├─ Modal appears:
   │  ├─ Headline: "Connection Problem"
   │  ├─ Body: "Please check your connection and try again"
   │  ├─ CTA: "Retry" (attempts action again)
   │  └─ Secondary CTA: "Work Offline" (if applicable; save locally)
   ├─ If offline & user tries to continue:
   │  ├─ "Working offline" indicator appears at top
   │  ├─ Data is cached locally
   │  └─ When connection returns → Auto-sync with server
   └─ If critical action (login, data export) → "Retry" is only option

SCENARIO 4: Session Expired
   [User inactive for 30+ minutes] → Server logs them out
   ↓
   [Session Expired Modal]
   ├─ Headline: "Your session has expired"
   ├─ Body: "For your privacy, please log in again"
   ├─ CTA: "Log Back In"
   └─ Tap → [Login Screen] (pre-fills email if available)

SCENARIO 5: Permission Denied
   [App requests Calendar/Health Data permission]
   ↓
   CASE A: User denies permission
      ├─ Toast: "Permission Denied"
      └─ User can proceed without feature OR
         └─ Prompt: "You denied Calendar access. Go to Settings to enable?"

   CASE B: User previously denied, app tries to access again
      ├─ Modal: "Calendar Access Required"
      ├─ Body: "To sync your cycle, we need calendar permission"
      ├─ CTA: "Enable in Settings" (opens Settings) or "Skip for Now"

SCENARIO 6: Form Validation Error (Multiple Fields)
   [Sign Up] → User misses required fields
   ↓
   [Validation Error Screen]
   ├─ All invalid fields highlighted (red border)
   ├─ Summary error at top: "Please fix the following errors:"
   │  ├─ Name is required
   │  ├─ Email is invalid
   │  └─ Password is too weak
   ├─ Each field shows inline error message
   ├─ Submit button disabled until all corrected
   └─ User fixes fields → Button enables

SCENARIO 7: Photo Upload Failed
   [Edit Profile] → User tries to upload new profile photo
   ↓
   [Upload Error]
   ├─ Toast: "Photo upload failed"
   ├─ Modal appears:
   │  ├─ Headline: "Couldn't upload photo"
   │  ├─ Body: "File size too large or unsupported format. Try a JPG or PNG under 5MB."
   │  └─ CTA: "Try Another Photo" or "Skip"

SCENARIO 8: Data Sync Conflict (Offline Changes Conflict with Server)
   [User made changes offline, server has newer version]
   ↓
   [Sync Conflict Dialog]
   ├─ Headline: "Data Conflict"
   ├─ Body: "Your data was modified elsewhere. Would you like to:"
   ├─ Option A: "Keep Your Changes" (overwrites server version)
   ├─ Option B: "Keep Server Version" (discards your offline changes)
   └─ User selects → Conflict resolved, data syncs

RECOVERY PATTERN (for all errors):
   ├─ Clear, non-technical error message
   ├─ Explain what went wrong (1-2 sentences)
   ├─ Suggest action to fix ("Check your connection", "Update password", etc.)
   ├─ Provide obvious CTA to retry
   ├─ Secondary CTA to escape or contact support
   └─ Never dead-end user (always a path forward)
```

---

## 3. FULL SCREEN-BY-SCREEN BREAKDOWN

### 3.1 Onboarding Screens

#### Screen: Welcome / Splash

| Property              | Details                                                                                     |
| --------------------- | ------------------------------------------------------------------------------------------- |
| **Screen Name**       | Welcome / Splash                                                                            |
| **Purpose**           | Introduce app to new user; establish brand and key value prop                               |
| **Key Elements**      | Logo, illustration (girl holding heart, wellness imagery), value proposition text, app name |
| **Primary Action**    | "Get Started" button                                                                        |
| **Secondary Actions** | "I already have an account" text link                                                       |
| **Navigation Out**    | Get Started → Sign Up; Already have account → Login                                         |
| **Parent Screen**     | N/A (root screen)                                                                           |

#### Screen: Sign Up

| Property              | Details                                                                                                    |
| --------------------- | ---------------------------------------------------------------------------------------------------------- |
| **Screen Name**       | Sign Up / Create Account                                                                                   |
| **Purpose**           | Collect email and password to create new user account                                                      |
| **Key Elements**      | Email input, Password input (with strength indicator), Confirm password input, Terms checkbox, Logo/header |
| **Primary Action**    | "Create Account" button (disabled until form valid)                                                        |
| **Secondary Actions** | "Already have an account? Log In" link                                                                     |
| **Navigation Out**    | Success → Health Baseline; Log In link → Login screen                                                      |
| **Parent Screen**     | Welcome                                                                                                    |

#### Screen: Login

| Property              | Details                                                                                   |
| --------------------- | ----------------------------------------------------------------------------------------- |
| **Screen Name**       | Log In                                                                                    |
| **Purpose**           | Authenticate existing user                                                                |
| **Key Elements**      | Email input, Password input, "Forgot Password?" link, Logo/header                         |
| **Primary Action**    | "Log In" button (disabled until both fields filled)                                       |
| **Secondary Actions** | "Don't have an account? Sign Up" link; "Forgot Password?" link                            |
| **Navigation Out**    | Success → Dashboard; Sign Up link → Sign Up screen; Forgot Password → Password Reset flow |
| **Parent Screen**     | Welcome                                                                                   |

#### Screen: Health Baseline Setup

| Property              | Details                                                                                                                   |
| --------------------- | ------------------------------------------------------------------------------------------------------------------------- |
| **Screen Name**       | Health Baseline                                                                                                           |
| **Purpose**           | Collect PCOS diagnosis info and current health state to personalize app                                                   |
| **Key Elements**      | Diagnosis radio buttons, duration dropdown, current symptoms multi-select, medication text field, health goals checkboxes |
| **Primary Action**    | "Continue" button                                                                                                         |
| **Secondary Actions** | "Skip" or "I'm not sure" for optional sections                                                                            |
| **Navigation Out**    | Continue → Health Goals screen; Skip → Reminders screen                                                                   |
| **Parent Screen**     | Sign Up                                                                                                                   |

#### Screen: Reminder Preferences Setup

| Property              | Details                                                                                                                      |
| --------------------- | ---------------------------------------------------------------------------------------------------------------------------- |
| **Screen Name**       | Reminder Preferences                                                                                                         |
| **Purpose**           | Let user set preferred times for daily reminders                                                                             |
| **Key Elements**      | Toggle switches for each reminder type (morning, afternoon, evening, sleep), time pickers, information icon with explanation |
| **Primary Action**    | "Continue" button                                                                                                            |
| **Secondary Actions** | "Skip for now" link                                                                                                          |
| **Navigation Out**    | Continue → Privacy & Permissions; Skip → Privacy & Permissions                                                               |
| **Parent Screen**     | Health Baseline                                                                                                              |

#### Screen: Privacy & Permissions

| Property              | Details                                                                                                  |
| --------------------- | -------------------------------------------------------------------------------------------------------- |
| **Screen Name**       | Privacy & Permissions                                                                                    |
| **Purpose**           | Explain data usage and request optional permissions                                                      |
| **Key Elements**      | Privacy explanation text, permission toggle items (Notifications, Calendar, Health), privacy policy link |
| **Primary Action**    | "Continue" button                                                                                        |
| **Secondary Actions** | "Skip Permissions" link (user can still use app); Privacy Policy link                                    |
| **Navigation Out**    | Continue → Celebration screen                                                                            |
| **Parent Screen**     | Reminder Preferences                                                                                     |

#### Screen: Onboarding Complete

| Property              | Details                                                                           |
| --------------------- | --------------------------------------------------------------------------------- |
| **Screen Name**       | Profile Ready / Celebration                                                       |
| **Purpose**           | Celebrate user's setup and motivate first engagement                              |
| **Key Elements**      | Animated checkmark icon, congratulations message, first affirmation, illustration |
| **Primary Action**    | "Let's Get Started" or "Go to Dashboard" button                                   |
| **Secondary Actions** | None                                                                              |
| **Navigation Out**    | Primary action → Dashboard                                                        |
| **Parent Screen**     | Privacy & Permissions                                                             |

---

### 3.2 Dashboard / Home Screens

#### Screen: Dashboard (Home Tab) – Main View

| Property              | Details                                                                                                                                                    |
| --------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Screen Name**       | Dashboard / Home                                                                                                                                           |
| **Purpose**           | Show user their daily status and quick access to core tracking actions                                                                                     |
| **Key Elements**      | Daily greeting, Today's Log preview, Quick Log FAB, Today's Reminders widget, Progress widget (visual ring), Motivational message, Featured education card |
| **Primary Action**    | Quick Log FAB (floating button with "+" icon)                                                                                                              |
| **Secondary Actions** | Tap Today's Log card to expand; Tap motivation message to like/save; Tap education card to read                                                            |
| **Navigation Out**    | FAB → Quick Log modal; Today's Log card → Tracker tab; See Insights → Insights tab; Profile/settings icon → Account tab                                    |
| **Parent Screen**     | N/A (root)                                                                                                                                                 |

#### Screen: Dashboard – Empty State (New User, No Logs)

| Property              | Details                                                                                                                                              |
| --------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Screen Name**       | Dashboard Empty State                                                                                                                                |
| **Purpose**           | Guide new user toward first action                                                                                                                   |
| **Key Elements**      | Empty state illustration (person starting journey), headline "Your journey starts here", description text, prominent Quick Log CTA, educational tips |
| **Primary Action**    | "Log Your First Symptom" button (styled prominently)                                                                                                 |
| **Secondary Actions** | "Learn About Tracking" link → Learn tab                                                                                                              |
| **Navigation Out**    | Primary action → Quick Log modal                                                                                                                     |
| **Parent Screen**     | Dashboard                                                                                                                                            |

#### Screen: Quick Log Modal / Floating Menu

| Property              | Details                                                                                  |
| --------------------- | ---------------------------------------------------------------------------------------- |
| **Screen Name**       | Quick Log Actions Menu                                                                   |
| **Purpose**           | Let user quickly select which metric to log                                              |
| **Key Elements**      | Menu with options: Log Symptom, Log Mood, Log Meal, Log Water, Log Sleep; each with icon |
| **Primary Action**    | Tap any menu item to open that log screen                                                |
| **Secondary Actions** | Tap outside modal to close                                                               |
| **Navigation Out**    | Each option → Respective logging screen                                                  |
| **Parent Screen**     | Dashboard                                                                                |

#### Screen: Quick Log – Symptom Entry

| Property              | Details                                                                                                                                                               |
| --------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Screen Name**       | Quick Log Symptom                                                                                                                                                     |
| **Purpose**           | Quickly log one or more symptoms                                                                                                                                      |
| **Key Elements**      | Date selector (defaults today), Time selector (defaults now), Symptom checklist, Severity slider (appears when symptom selected), Notes field (optional), Save button |
| **Primary Action**    | "Save Symptom" button                                                                                                                                                 |
| **Secondary Actions** | "Add Another" (keeps modal open); "Cancel" (close modal)                                                                                                              |
| **Navigation Out**    | Save → Toast confirmation; Add Another → Reset form, same screen; Cancel → Dashboard                                                                                  |
| **Parent Screen**     | Dashboard / Quick Log Menu                                                                                                                                            |

#### Screen: Quick Log – Mood Entry

| Property              | Details                                                                                                                              |
| --------------------- | ------------------------------------------------------------------------------------------------------------------------------------ |
| **Screen Name**       | Quick Log Mood                                                                                                                       |
| **Purpose**           | Log current emotional state and triggers                                                                                             |
| **Key Elements**      | Date selector, Time selector, Mood picker (emoji or wheel), Trigger tags (multi-select), Journal notes field (optional), Save button |
| **Primary Action**    | "Save Mood" button                                                                                                                   |
| **Secondary Actions** | "Add Another"; "Cancel"                                                                                                              |
| **Navigation Out**    | Save → Toast; Add Another → Reset, same screen; Cancel → Dashboard                                                                   |
| **Parent Screen**     | Dashboard / Quick Log Menu                                                                                                           |

---

### 3.3 Tracker Tab Screens

#### Screen: Tracker – Symptom View (Today)

| Property              | Details                                                                                                                                                       |
| --------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Screen Name**       | Symptom Tracker                                                                                                                                               |
| **Purpose**           | Show today's symptoms and allow user to add/edit                                                                                                              |
| **Key Elements**      | Date selector (defaults today), "Today's Symptoms" header, empty state message (if no symptoms), symptom checklist with severity badges, "Add Symptom" button |
| **Primary Action**    | Tap symptom to view/edit details                                                                                                                              |
| **Secondary Actions** | Tap "+" to add new symptom; Swipe to delete symptom                                                                                                           |
| **Navigation Out**    | Tap symptom → Symptom Detail screen; Tap "+" → Add Symptom modal                                                                                              |
| **Parent Screen**     | Tracker tab                                                                                                                                                   |

#### Screen: Tracker – Symptom Detail (Edit/View)

| Property              | Details                                                                                                                     |
| --------------------- | --------------------------------------------------------------------------------------------------------------------------- |
| **Screen Name**       | Symptom Detail                                                                                                              |
| **Purpose**           | View and edit specific symptom entry with notes                                                                             |
| **Key Elements**      | Symptom name, Severity slider, Time selector, Notes field, Custom tags/categories, Delete button (bottom, red), Save button |
| **Primary Action**    | "Save Changes" button                                                                                                       |
| **Secondary Actions** | Delete button (destructive); Back/Close                                                                                     |
| **Navigation Out**    | Save → Toast, return to Tracker; Delete → Confirmation dialog, then delete and return                                       |
| **Parent Screen**     | Symptom Tracker                                                                                                             |

#### Screen: Tracker – Symptom History (Calendar/List View)

| Property              | Details                                                                                                                        |
| --------------------- | ------------------------------------------------------------------------------------------------------------------------------ |
| **Screen Name**       | Symptom History                                                                                                                |
| **Purpose**           | View past symptom logs over time                                                                                               |
| **Key Elements**      | Calendar or list toggle, Date range selector (week/month/custom), Symptom frequency chart, Historical log list, Filter options |
| **Primary Action**    | Tap date (calendar) or log item (list) to view full details                                                                    |
| **Secondary Actions** | Tap filter icon to show only specific symptoms; Change view (calendar ↔ list)                                                  |
| **Navigation Out**    | Tap item → Symptom Detail; Back → Symptom Tracker                                                                              |
| **Parent Screen**     | Tracker tab                                                                                                                    |

#### Screen: Tracker – Mood View (Daily Checkin)

| Property              | Details                                                                                                                            |
| --------------------- | ---------------------------------------------------------------------------------------------------------------------------------- |
| **Screen Name**       | Mood Tracker                                                                                                                       |
| **Purpose**           | Log or view daily mood                                                                                                             |
| **Key Elements**      | Date selector, Current mood display (if logged), Mood picker (if not yet logged), Trigger indicators, Journal preview, Save button |
| **Primary Action**    | Select mood or "Save Mood" button                                                                                                  |
| **Secondary Actions** | Tap journal preview to expand notes                                                                                                |
| **Navigation Out**    | Save → Toast, stay on screen; View → Mood Detail screen                                                                            |
| **Parent Screen**     | Tracker tab                                                                                                                        |

#### Screen: Tracker – Lifestyle (Water, Sleep, Exercise)

| Property              | Details                                                                                                                 |
| --------------------- | ----------------------------------------------------------------------------------------------------------------------- |
| **Screen Name**       | Lifestyle Tracker                                                                                                       |
| **Purpose**           | Log daily water intake, sleep hours, and exercise                                                                       |
| **Key Elements**      | Date selector, Water intake (visual glasses/ml selector), Sleep (hours picker), Exercise (type + duration), Save button |
| **Primary Action**    | Adjust figures and tap "Save"                                                                                           |
| **Secondary Actions** | Tap any metric to see history/trends                                                                                    |
| **Navigation Out**    | Save → Toast, refresh screen; Tap history → Lifestyle History screen                                                    |
| **Parent Screen**     | Tracker tab                                                                                                             |

---

### 3.4 Insights Tab Screens

#### Screen: Insights – Dashboard

| Property              | Details                                                                                                                                                                                                                               |
| --------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Screen Name**       | Insights Overview                                                                                                                                                                                                                     |
| **Purpose**           | Show user's health trends and patterns over time                                                                                                                                                                                      |
| **Key Elements**      | Time period toggle (Week/Month/Year/Custom), Symptom trends chart, Mood trends chart, Lifestyle stats (water, sleep, exercise averages), Top symptoms this period, Insight cards (e.g., "Fatigue increasing"), "Export Report" button |
| **Primary Action**    | Tap any chart to view detailed breakdown; Tap "Export Report" to download                                                                                                                                                             |
| **Secondary Actions** | Toggle time period; Tap insight card for more detail                                                                                                                                                                                  |
| **Navigation Out**    | Chart tap → Detailed chart screen; Export → PDF downloaded/share dialog                                                                                                                                                               |
| **Parent Screen**     | Insights tab                                                                                                                                                                                                                          |

#### Screen: Insights – Symptom Trends Detail

| Property              | Details                                                                                                                                                                                                         |
| --------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Screen Name**       | Symptom Trends Chart                                                                                                                                                                                            |
| **Purpose**           | Deep dive into symptom patterns over selected period                                                                                                                                                            |
| **Key Elements**      | Time period selector, chart (line/bar), symptom legend with frequency percentages, filtering options (show/hide specific symptoms), related factors (mood, lifestyle correlations), bottom action: "See Report" |
| **Primary Action**    | Tap "See Full Report" for comprehensive analysis                                                                                                                                                                |
| **Secondary Actions** | Toggle symptoms on/off in legend; change time period                                                                                                                                                            |
| **Navigation Out**    | See Report → Weekly/Monthly Report screen                                                                                                                                                                       |
| **Parent Screen**     | Insights Dashboard                                                                                                                                                                                              |

#### Screen: Insights – Weekly Report

| Property              | Details                                                                                                                                                                     |
| --------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Screen Name**       | Weekly Report                                                                                                                                                               |
| **Purpose**           | Comprehensive summary of user's health week                                                                                                                                 |
| **Key Elements**      | Week date range, Summary stats (symptoms logged, mood average, water intake, sleep quality), charts, key insights, "Export as PDF" button, "Share Report" button (optional) |
| **Primary Action**    | "Export as PDF" or "Share" button                                                                                                                                           |
| **Secondary Actions** | Scroll to see full report; Back to Insights                                                                                                                                 |
| **Navigation Out**    | Export → PDF download; Back → Insights Dashboard                                                                                                                            |
| **Parent Screen**     | Insights Dashboard                                                                                                                                                          |

#### Screen: Insights – Empty State (No Data Yet)

| Property              | Details                                                                                                     |
| --------------------- | ----------------------------------------------------------------------------------------------------------- |
| **Screen Name**       | Insights Empty State                                                                                        |
| **Purpose**           | Encourage user to start logging                                                                             |
| **Key Elements**      | Illustration (growth or chart), headline "Start tracking to see insights", description, "Start Logging" CTA |
| **Primary Action**    | "Start Logging" button                                                                                      |
| **Secondary Actions** | None                                                                                                        |
| **Navigation Out**    | Primary → Tracker tab                                                                                       |
| **Parent Screen**     | Insights Dashboard                                                                                          |

---

### 3.5 Learn Tab Screens

#### Screen: Learn – Featured Content (Home)

| Property              | Details                                                                                                                                                                                           |
| --------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Screen Name**       | Learn Hub                                                                                                                                                                                         |
| **Purpose**           | Showcase educational content and curated resources                                                                                                                                                |
| **Key Elements**      | Featured/hero education article card, category buttons (PCOS Basics, Nutrition, Exercise, Sleep, Mental Health), content grid with article/video preview cards, search bar, "My Bookmarks" button |
| **Primary Action**    | Tap featured card to read/watch; Tap category to filter                                                                                                                                           |
| **Secondary Actions** | Tap search to search library; Tap bookmarks to view saved                                                                                                                                         |
| **Navigation Out**    | Content card → Article/Video screen; Category → Filtered content list; Search → Search results                                                                                                    |
| **Parent Screen**     | Learn tab                                                                                                                                                                                         |

#### Screen: Learn – Article Reader

| Property              | Details                                                                                                                                      |
| --------------------- | -------------------------------------------------------------------------------------------------------------------------------------------- |
| **Screen Name**       | Article Reader                                                                                                                               |
| **Purpose**           | Display educational article content                                                                                                          |
| **Key Elements**      | Article title, author/date, content body with images, Related Topics tags at bottom, Bookmark button (heart icon), Share button, Back button |
| **Primary Action**    | Read article; Tap bookmark to save                                                                                                           |
| **Secondary Actions** | Share article; Tap related topic to jump to related article                                                                                  |
| **Navigation Out**    | Back → Learn Hub or category list; Related topic → Different article                                                                         |
| **Parent Screen**     | Learn Hub                                                                                                                                    |

#### Screen: Learn – Video Player

| Property              | Details                                                                                                                            |
| --------------------- | ---------------------------------------------------------------------------------------------------------------------------------- |
| **Screen Name**       | Video Player                                                                                                                       |
| **Purpose**           | Play educational video in fullscreen or embedded player                                                                            |
| **Key Elements**      | Video player (fullscreen capable), video title, description, duration, transcript toggle (if available), Related videos list below |
| **Primary Action**    | Play/pause video                                                                                                                   |
| **Secondary Actions** | Tap transcript to expand; Tap related video                                                                                        |
| **Navigation Out**    | Back → Learn Hub or category; Related video → Different video                                                                      |
| **Parent Screen**     | Learn Hub                                                                                                                          |

#### Screen: Learn – Content Library (Browse/Search)

| Property              | Details                                                                                                                                                                                     |
| --------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Screen Name**       | Content Library                                                                                                                                                                             |
| **Purpose**           | Searchable, filterable library of all educational content                                                                                                                                   |
| **Key Elements**      | Search bar, category filters (multi-select checkboxes), content type filter (Articles/Videos), sorting options (newest, most popular, most relevant), grid of content cards with thumbnails |
| **Primary Action**    | Tap content card to open; Use search or filters                                                                                                                                             |
| **Secondary Actions** | Tap filter options; Sort results                                                                                                                                                            |
| **Navigation Out**    | Content card → Article/Video player                                                                                                                                                         |
| **Parent Screen**     | Learn Hub                                                                                                                                                                                   |

#### Screen: Learn – Empty State / No Search Results

| Property              | Details                                                                                                                     |
| --------------------- | --------------------------------------------------------------------------------------------------------------------------- |
| **Screen Name**       | Learn Empty State (No Results)                                                                                              |
| **Purpose**           | Guide user when search returns no results                                                                                   |
| **Key Elements**      | Empty state illustration, headline "No results found", suggestion text, "Clear Filters" button, "Browse All Content" button |
| **Primary Action**    | "Clear Filters" or "Browse All Content"                                                                                     |
| **Secondary Actions** | None                                                                                                                        |
| **Navigation Out**    | Filters cleared → Refetch results; Browse All → Full library                                                                |
| **Parent Screen**     | Content Library                                                                                                             |

---

### 3.6 Account / Settings Screens

#### Screen: Account – Profile Overview

| Property              | Details                                                                                                                                                                               |
| --------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Screen Name**       | My Profile                                                                                                                                                                            |
| **Purpose**           | Show user profile summary and provide entry points to settings                                                                                                                        |
| **Key Elements**      | Profile avatar (tap to change), user name, email, member since date, Health Goals tags, "Edit Profile" button, Settings menu items (reminders, preferences, privacy, support, logout) |
| **Primary Action**    | Tap "Edit Profile" button or menu items                                                                                                                                               |
| **Secondary Actions** | Tap avatar to change photo                                                                                                                                                            |
| **Navigation Out**    | Edit Profile → Edit Profile screen; Menu items → respective screens                                                                                                                   |
| **Parent Screen**     | Account tab                                                                                                                                                                           |

#### Screen: Account – Edit Profile

| Property              | Details                                                                                                                                                                                                                        |
| --------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| **Screen Name**       | Edit Profile                                                                                                                                                                                                                   |
| **Purpose**           | Update personal and health information                                                                                                                                                                                         |
| **Key Elements**      | Photo upload/change, Name input, Email (display only, or separate change flow), Date of birth picker, Current Symptoms multi-select, Health Goals multi-select, Medications text field, Additional Notes textarea, Save button |
| **Primary Action**    | "Save Changes" button                                                                                                                                                                                                          |
| **Secondary Actions** | Cancel button (back without saving)                                                                                                                                                                                            |
| **Navigation Out**    | Save → Toast confirmation, return to Profile; Cancel → Profile overview                                                                                                                                                        |
| **Parent Screen**     | My Profile                                                                                                                                                                                                                     |

#### Screen: Account – Reminders & Notifications

| Property              | Details                                                                                                                                                                                                                                                   |
| --------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Screen Name**       | Reminders & Notifications                                                                                                                                                                                                                                 |
| **Purpose**           | Control when and how user receives reminders and notifications                                                                                                                                                                                            |
| **Key Elements**      | Morning reminder toggle + time picker, Afternoon reminder toggle + time picker, Evening reminder toggle + time picker, Sleep reminder toggle + time picker, Sound toggle, Vibration toggle, Quiet Hours section (toggle + time pickers), Description text |
| **Primary Action**    | Toggle switches and time pickers (auto-save)                                                                                                                                                                                                              |
| **Secondary Actions** | Reset to default button (optional)                                                                                                                                                                                                                        |
| **Navigation Out**    | Back → Account                                                                                                                                                                                                                                            |
| **Parent Screen**     | My Profile                                                                                                                                                                                                                                                |

#### Screen: Account – App Preferences

| Property              | Details                                                                                                                             |
| --------------------- | ----------------------------------------------------------------------------------------------------------------------------------- |
| **Screen Name**       | App Preferences                                                                                                                     |
| **Purpose**           | Control app-wide appearance and behavior settings                                                                                   |
| **Key Elements**      | Theme selector (light/dark/system), Language dropdown, Units selector (kg/lbs, cm/feet), Auto-lock option, Offline mode explanation |
| **Primary Action**    | Change any toggle/selector (auto-save)                                                                                              |
| **Secondary Actions** | None                                                                                                                                |
| **Navigation Out**    | Back → Account                                                                                                                      |
| **Parent Screen**     | My Profile                                                                                                                          |

#### Screen: Account – Health & Privacy

| Property              | Details                                                                                                                                                                |
| --------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Screen Name**       | Health & Privacy                                                                                                                                                       |
| **Purpose**           | Control data sharing, export, and deletion options                                                                                                                     |
| **Key Elements**      | "Download My Data" button (export as JSON/CSV), "Delete Account" button (red, destructive), Privacy Policy link, Terms of Service link, Data handling explanation text |
| **Primary Action**    | "Download My Data" or "Delete Account"                                                                                                                                 |
| **Secondary Actions** | Tap privacy/terms links to read                                                                                                                                        |
| **Navigation Out**    | Download → File downloaded; Delete → Confirmation dialog; Links → External browser or modal                                                                            |
| **Parent Screen**     | My Profile                                                                                                                                                             |

#### Screen: Account – Delete Account (Confirmation)

| Property              | Details                                                                                                                                             |
| --------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Screen Name**       | Delete Account Confirmation                                                                                                                         |
| **Purpose**           | Confirm irreversible account deletion                                                                                                               |
| **Key Elements**      | Warning message, consequences explanation, password re-entry field for verification, "Cancel" and "Delete My Account" buttons (destructive styling) |
| **Primary Action**    | "Delete My Account" button (after password verified)                                                                                                |
| **Secondary Actions** | "Cancel" button to abort                                                                                                                            |
| **Navigation Out**    | Confirm delete → "Account Deleted" screen → Welcome/Login                                                                                           |
| **Parent Screen**     | Health & Privacy                                                                                                                                    |

#### Screen: Account – Logout (Confirmation)

| Property              | Details                                                           |
| --------------------- | ----------------------------------------------------------------- |
| **Screen Name**       | Logout Confirmation                                               |
| **Purpose**           | Confirm logout before removing session                            |
| **Key Elements**      | Confirmation message, explanation, "Cancel" and "Log Out" buttons |
| **Primary Action**    | "Log Out" button                                                  |
| **Secondary Actions** | "Cancel" button to abort                                          |
| **Navigation Out**    | Confirm → Welcome/Login screen                                    |
| **Parent Screen**     | My Profile                                                        |

---

## 4. MICROCOPY FOR EVERY SCREEN

Microcopy is the small text that guides users through the app. Below is comprehensive copy for every key screen.

### 4.1 Onboarding Screens Microcopy

#### Welcome Screen

```
HEADLINE:
"Welcome to Oviora"

SUBHEADING:
"Your personal companion for managing PCOS, one day at a time"

BODY TEXT:
"Track symptoms, monitor moods, access trusted health information, and discover daily support—all in one place."

PRIMARY CTA:
"Get Started"

SECONDARY CTA:
"I already have an account – Log In"
```

#### Sign Up Screen

```
SCREEN TITLE:
"Create Your Account"

SUBHEADING:
"Let's get you set up"

EMAIL LABEL:
"Email Address"

EMAIL PLACEHOLDER:
"you@example.com"

PASSWORD LABEL:
"Create a Password"

PASSWORD PLACEHOLDER:
"At least 8 characters"

PASSWORD HELPER TEXT:
"At least 8 characters, 1 number, 1 special character"

PASSWORD STRENGTH METER (dynamic):
- Weak: "Password is too weak"
- Fair: "Password is fair"
- Good: "Password is good"
- Strong: "Password is strong"

CONFIRM PASSWORD LABEL:
"Confirm Password"

CONFIRM PASSWORD PLACEHOLDER:
"Re-enter your password"

TERMS CHECKBOX LABEL:
"I agree to the Privacy Policy and Terms of Service"

TERMS CHECKBOX HELPER:
"Read our policies to understand how we protect your data"

PRIMARY CTA:
"Create Account"

PRIMARY CTA (disabled state):
"Create Account" (grayed out, with message "Please fill in all fields correctly")

SECONDARY CTA:
"Already have an account? Log In"

INLINE VALIDATION ERRORS:
- Empty email: "Email address is required"
- Invalid email: "Please enter a valid email address"
- Empty password: "Password is required"
- Weak password: "Password must be at least 8 characters and include at least 1 number and 1 special character"
- Passwords don't match: "Passwords don't match"
- Email already registered: "This email is already registered. Would you like to log in instead?"
```

#### Login Screen

```
SCREEN TITLE:
"Log Back In"

SUBHEADING:
"We've missed you!"

EMAIL LABEL:
"Email Address"

EMAIL PLACEHOLDER:
"you@example.com"

PASSWORD LABEL:
"Password"

PASSWORD PLACEHOLDER:
"Enter your password"

SHOW PASSWORD TOGGLE:
"Show password"

PRIMARY CTA:
"Log In"

FORGOT PASSWORD LINK:
"Forgot your password?"

SECONDARY CTA:
"Don't have an account? Sign Up"

INLINE ERROR MESSAGES:
- Wrong credentials: "Email or password is incorrect. Please try again."
- Empty fields: "Please fill in all fields"
- Too many failed attempts: "Too many login attempts. Please try again later or reset your password."
- Email not found: "No account found with this email. Would you like to create one?"
- Network error: "Connection error. Please check your internet and try again."
- Session error: "Something went wrong. Please try again."
```

#### Health Baseline Setup Screen

```
SCREEN TITLE:
"Tell Us About Your PCOS"

SUBHEADING:
"This helps us personalize your experience"

SECTION 1 - DIAGNOSIS:
"When were you diagnosed?"

RADIO OPTIONS:
- "Recently diagnosed (within 1 year)"
- "Diagnosed 1-5 years ago"
- "Diagnosed 5+ years ago"
- "I'm suspected to have PCOS but haven't been formally diagnosed"

HELPER TEXT:
"This helps us provide relevant guidance for your stage of the PCOS journey"

SECTION 2 - CURRENT SYMPTOMS:
"What symptoms are you currently experiencing?"

HELPER TEXT:
"Select as many as apply. You can add more later."

SYMPTOM OPTIONS (checkboxes):
- Irregular or missed periods
- Acne or oily skin
- Excessive hair growth (hirsutism)
- Hair thinning or hair loss
- Weight changes or difficulty losing weight
- Fatigue
- Irregular ovulation or fertility concerns
- Darkening of the skin (acanthosis nigricans)
- Mood changes or anxiety
- Pelvic pain
- Difficulty concentrating
- Other (text field for custom)

HELPER TEXT NEAR SYMPTOMS:
"These are common PCOS symptoms. Don't worry if none apply yet—symptoms can change over time."

PRIMARY CTA:
"Continue"

SECONDARY CTA:
"Skip for now"
```

#### Reminder Preferences Setup Screen

```
SCREEN TITLE:
"Stay on Track"

SUBHEADING:
"Set up reminders to help you stay consistent"

HELPER TEXT:
"You can change these anytime in Settings"

REMINDER OPTIONS (toggle + time picker):
- "Morning Reminder (diet, water, goals)" [7:00 AM default]
- "Afternoon Check-in" [12:00 PM default]
- "Evening Reflection (mood, sleep prep)" [8:00 PM default]
- "Sleep Reminder" [10:00 PM default]

TIME PICKER LABEL:
"What time would you like to be reminded?"

HELPER TEXT PER TOGGLE:
"Morning: Get motivated and set your daily wellness goals"
"Afternoon: Check in with your body and adjust your day"
"Evening: Reflect on your mood and prepare for quality sleep"
"Sleep: Time to wind down and get ready for bed"

PRIMARY CTA:
"Continue"

SECONDARY CTA:
"Skip for now - I'll set up reminders later"
```

#### Privacy & Permissions Screen

```
SCREEN TITLE:
"Your Privacy Matters"

SUBHEADING:
"Choose how you'd like to share data with Oviora"

EXPLANATION TEXT:
"Oviora uses your data to provide personalized recommendations and insight tracking. Your data is encrypted and never shared with third parties."

PERMISSION ITEMS:

NOTIFICATIONS:
Label: "Push Notifications"
Status: "Helps us send you reminders"
Toggle: OFF by default
Helper: "We'll send you reminders at your preferred times"

CALENDAR (optional):
Label: "Calendar Integration"
Status: "Helps us sync your cycle"
Toggle: OFF by default
Helper: "We'll sync your cycle dates with your device calendar (optional)"

HEALTH APP (on iOS):
Label: "HealthKit Integration"
Status: "Syncs health data"
Toggle: OFF by default
Helper: "Share your data with Apple Health for a complete health picture (optional)"

GOOGLE FIT (on Android):
Label: "Google Fit Integration"
Status: "Syncs health data"
Toggle: OFF by default
Helper: "Share your data with Google Fit (optional)"

BOTTOM SECTION - LINKS:
"Read our Privacy Policy and Terms of Service to see how we protect your information."

[Privacy Policy link] [Terms of Service link]

PRIMARY CTA:
"Let's Go!"

SECONDARY CTA:
"Skip Permissions – I'll adjust this later"

PERMISSION REQUEST MODALS (system dialogs):
iOS Notifications: "Oviora would like to send you notifications. Notifications will help you stay on track with your health goals."
Calendar: "Allow Oviora to access your calendar? This helps sync your cycle."
HealthKit: "Allow Oviora to read/write your health data? This keeps your health data in sync."
```

#### Onboarding Complete Screen

```
SCREEN TITLE:
"You're All Set! 🎉"

SUBHEADING:
"Your profile is ready"

BODY TEXT:
"Welcome to your personal PCOS companion. We're excited to support you on your wellness journey."

MOTIVATIONAL MESSAGE (rotates):
- "Remember, the smallest steps lead to the biggest changes."
- "You're taking control of your health today. That's amazing."
- "Every day is a chance to care for yourself. Let's start today."
- "You've got this. One day at a time."

PRIMARY CTA:
"Let's Get Started!"

NAVIGATION HINT:
"(You'll land on your Dashboard next)"
```

---

### 4.2 Dashboard Microcopy

#### Dashboard – Main View

```
GREETING (dynamic by time of day):
Morning (6am-12pm): "Good morning, [Name]! 🌅"
Afternoon (12pm-6pm): "Hello, [Name]! ☀️"
Evening (6pm-11pm): "Good evening, [Name]! 🌙"

TODAY'S LOG CARD TITLE:
"Today's Log"

TODAY'S LOG CARD - EMPTY STATE:
"Haven't logged anything yet today. Tap below to get started."

TODAY'S LOG CARD - WITH DATA:
"You've logged: [Symptom count] symptoms, [Mood], [Water intake]"

QUICK LOG FAB TOOLTIP (hover):
"Tap to log symptoms, mood, or lifestyle habits"

QUICK LOG MENU ITEMS:
- "📋 Log Symptom"
- "😊 Log Mood"
- "🍽️ Log Meal"
- "💧 Log Water"
- "😴 Log Sleep"

PROGRESS WIDGET LABEL:
"This Week's Progress"

PROGRESS WIDGET DESCRIPTION:
"[X] entries logged | [X]% of your weekly goal"

MOTIVATIONAL MESSAGE SECTION TITLE:
"Today's Affirmation"

SAMPLE AFFIRMATIONS:
- "You are stronger than you think."
- "Progress, not perfection."
- "Your health is your wealth."
- "Every choice you make today matters."
- "You deserve to feel your best."

AFFIRMATION INTERACTIONS:
Like button tooltip: "Save this affirmation"
Share button tooltip: "Share with a friend"
Refresh button tooltip: "Get a new affirmation"

FEATURED EDUCATION CARD TITLE:
"Did You Know?"

FEATURED EDUCATION CARD SAMPLE:
"Understanding Insulin Resistance and PCOS"
"Learn how insulin impacts your PCOS symptoms and what you can do about it. [Read More →]"

NAVIGATION HINTS:
"View all your insights in the [Insights] tab"
"Track your health in the [Tracker] tab"
"Build your knowledge in the [Learn] tab"
```

#### Dashboard – Empty State

```
SCREEN TITLE:
"Welcome to Your Dashboard"

ILLUSTRATION DESCRIPTION:
Empty, inviting dashboard with a person just starting. Soft colors, welcoming.

HEADLINE:
"Your wellness journey starts here"

BODY TEXT:
"Log your symptoms, track your mood, and discover patterns that matter to you. Let's begin."

EMPTY STATE INFO 1:
"📋 Track Your Symptoms – Log how you're feeling today"
"😊 Monitor Your Mood – Understand your emotional patterns"
"📊 View Insights – Discover what impacts your wellbeing"

PRIMARY CTA:
"Log Your First Symptom"

SECONDARY CTA:
"Learn More About PCOS →"

BOTTOM PROMPT:
"Once you start logging, your dashboard will come alive with insights."
```

#### Quick Log – Symptom Modal

```
MODAL TITLE:
"Log a Symptom"

DATE LABEL:
"Date"

DATE PLACEHOLDER:
"Today"

TIME LABEL:
"Time"

TIME PLACEHOLDER:
"Now"

SYMPTOM CHECKLIST LABEL:
"Which symptoms are you experiencing?"

SYMPTOM CHECKLIST HELPER:
"Select one or more symptoms below. Don't see one? Add a custom symptom."

SYMPTOM OPTIONS (example list):
- [ ] Irregular or missed periods
- [ ] Acne or oily skin
- [ ] Excessive hair growth
- [ ] Hair thinning or loss
- [ ] Weight gain or difficulty losing weight
- [ ] Fatigue
- [ ] Fertility concerns
- [ ] Mood changes

ADD CUSTOM SYMPTOM BUTTON:
"+ Add Custom Symptom"

CUSTOM SYMPTOM INPUT:
Placeholder: "e.g., Joint pain, Brain fog, etc."

SEVERITY LABEL (appears after symptom selected):
"How severe is this?"

SEVERITY SCALE:
1 - Mild
2 - Moderate
3 - Noticeable
4 - Significant
5 - Severe

SEVERITY HELPER:
"Mild: Noticeable but doesn't affect daily activities | Severe: Significantly interferes with daily life"

NOTES LABEL (optional):
"Add a note (optional)"

NOTES PLACEHOLDER:
"e.g., Started after lunch, triggered by stress, etc."

PRIMARY CTA:
"Save Symptom"

SECONDARY CTA:
"Save & Add Another"

TERTIARY CTA:
"Cancel"

SUCCESS MESSAGE:
Toast notification: "✓ Symptom logged"

VALIDATION ERRORS:
- No symptom selected: "Please select at least one symptom"
- Invalid date: "Please select a valid date"
- Invalid time: "Please select a valid time"

NOTE ON CUSTOM SYMPTOM:
"Custom symptoms are just for you. They help us track what's unique to your body."
```

#### Quick Log – Mood Modal

```
MODAL TITLE:
"How Are You Feeling?"

DATE & TIME:
(same format as symptom log)

MOOD PICKER LABEL:
"What's your mood right now?"

MOOD OPTIONS (visual, emoji or illustrated):
😢 Sad
😔 Down
😐 Neutral / So-so
🙂 Good
😄 Great

MOOD HELPER TEXT:
"Be honest—there are no 'right' answers. This helps us understand patterns."

TRIGGERS LABEL:
"What triggered this mood? (optional)"

TRIGGERS OPTIONS (multi-select):
- Symptoms (acne flare, pain, fatigue)
- Medication change
- Stress (work, relationships, personal)
- Social interaction
- Sleep quality
- Food / nutrition
- Cycle-related
- Other

JOURNAL LABEL:
"Journal entry (optional)"

JOURNAL PLACEHOLDER:
"What's on your mind? This helps us see patterns over time."

JOURNAL HELPER:
"Writing helps. Share as much or as little as you'd like."

PRIMARY CTA:
"Save Mood"

SECONDARY CTA:
"Save & Add Another"

TERTIARY CTA:
"Cancel"

SUCCESS MESSAGE:
"✓ Mood logged"

PRIVACY NOTE (small, bottom):
"Your journal entries are encrypted and private."
```

---

### 4.3 Tracker Tab Microcopy

#### Tracker – Symptom Checklist

```
SCREEN TITLE:
"Track Your Symptoms"

DATE SELECTOR LABEL:
"Select a date"

DATE SELECTOR PLACEHOLDER:
"Today"

EMPTY STATE HEADLINE:
"No symptoms logged yet"

EMPTY STATE TEXT:
"Log your symptoms to start seeing patterns and insights."

EMPTY STATE CTA:
"Log First Symptom"

SYMPTOM LIST HEADER:
"Today's Symptoms"

SYMPTOM ITEM FORMAT:
[Checkbox] Symptom Name
Severity badge (1-5 stars or color)
Time logged (e.g., "10:30 AM")

SYMPTOM ITEM ACTIONS (on tap):
- View full details
- Edit severity/notes
- Delete

ADD SYMPTOM BUTTON:
"+ Add Symptom"

SYMPTOM COUNT BADGE:
"[X] symptoms logged today"

BOTTOM PROMPT (if no symptoms logged):
"Tracking helps us discover what works for your body."
```

#### Tracker – Mood View

```
SCREEN TITLE:
"Track Your Mood"

DATE SELECTOR:
"Select a date"

EMPTY STATE (no mood today):
"You haven't logged your mood yet today."
"How are you feeling right now?"

EMPTY STATE CTA:
"Log Mood"

LOGGED MOOD DISPLAY:
Large mood emoji (😊)
"You felt: [Good]"
"Time: 10:30 AM"

MOOD TRIGGERS LABEL:
"What triggered this?"

MOOD TRIGGERS DISPLAY:
Pills showing selected triggers (e.g., "Stress", "Good Sleep")

MOOD JOURNAL PREVIEW:
"Your note:"
[First 2 lines of journal entry]
Tap to expand

ACTION BUTTONS:
"Edit" | "Delete" | "View Full Journal"

BOTTOM PROMPT:
"Tracking mood helps us spot wellness patterns."
```

#### Tracker – Lifestyle (Water, Sleep, Exercise)

```
SCREEN TITLE:
"Your Lifestyle Habits"

DATE SELECTOR:
"Select a date"

SECTION 1 - WATER INTAKE:
LABEL:
"💧 Water Intake"

TARGET:
"Goal: 8 glasses / 2L per day"

VISUAL SELECTOR:
[Glass icons: × 8, click-to-toggle each]

CURRENT: "[X] glasses logged"

INPUT FIELD (alternative):
"Enter mL: _____"

HELPER TEXT:
"Staying hydrated helps manage PCOS symptoms and energy levels."

SECTION 2 - SLEEP:
LABEL:
"😴 Sleep"

INPUT:
Hours dropdown: 0-12 hours
Minutes dropdown: 0, 15, 30, 45

SLEEP QUALITY (optional):
"How was your sleep quality?"
Radio: Poor | Fair | Good | Excellent

HELPER TEXT:
"Quality sleep supports hormone balance and mood regulation."

SECTION 3 - EXERCISE:
LABEL:
"🏃 Movement & Exercise"

EXERCISE TYPE SELECTOR:
Dropdown: Walking, Yoga, Strength, Cardio, Cycling, Other

DURATION:
"Duration: ___ minutes"

INTENSITY (optional):
Radio: Light | Moderate | Vigorous

NOTES (optional):
"How did it feel?"
Textarea

HELPER TEXT:
"Regular movement helps manage weight, improve mood, and regulate cycles."

BOTTOM ACTION BUTTONS:
"Add Another Activity" | "Save"

SUCCESS MESSAGE:
"✓ Your habits logged"
```

---

### 4.4 Insights Tab Microcopy

#### Insights – Dashboard View

```
SCREEN TITLE:
"Your Insights"

TIME PERIOD TOGGLE:
Buttons/tabs: Week | Month | Year | Custom

SELECTED PERIOD DISPLAY:
"Insights for [Date Range]"

SUMMARY STATS (cards/widgets):
"📋 Symptoms Logged: [X] entries"
"😊 Average Mood: [Good]"
"💧 Water Intake: [X] glasses/day average"
"😴 Sleep Quality: [X] hours/night average"
"🏃 Exercise: [X] times this week"

SECTION 1 - TOP SYMPTOM TRENDS:
TITLE:
"Your Most Common Symptoms"

CHART/LIST:
"1. Fatigue – 8 times (↑ from last week)"
"2. Acne – 6 times (→ same as last week)"
"3. Low energy – 4 times (↓ from last week)"

HELPER TEXT:
"Click any symptom to see detailed trends over time"

SECTION 2 - MOOD TRENDS:
TITLE:
"How You've Been Feeling"

CHART DESCRIPTION:
Line chart showing daily mood average over selected period

MOOD SUMMARY:
"You felt [Good] most often ([X] days)"
"Best day: [Date] – felt [Great]"
"Most challenging: [Date] – felt [Down]"

SECTION 3 - CORRELATED INSIGHTS:
TITLE:
"What Might Be Connected"

INSIGHT CARDS (examples):
"📊 Your fatigue seems worse after high-sugar days"
"😊 Exercise correlates with mood improvement"
"💧 Sleep quality improves on days you hydrate fully"

INSIGHT HELPER:
"Tap any insight to learn more or see full data"

BOTTOM ACTION:
"📥 Export This Period"

EXPORT OPTIONS:
- Export as PDF (report format)
- Export as CSV (spreadsheet)
- Share via email

EMPTY STATE (no data):
"Headline: No patterns yet"
"Text: Log your symptoms and mood to discover insights"
"CTA: Start Tracking"
```

#### Insights – Detailed Chart Screen

```
SCREEN TITLE:
"Symptom Trends"

CHART:
Line chart with multiple lines (each symptom)
X-axis: Dates
Y-axis: Frequency or Severity

TOGGLE/FILTER:
"Show/Hide Symptoms"
[Checkboxes for each symptom to toggle on/off]

STATISTICS:
"Most frequent: [Symptom] with [X] entries"
"Average severity: [X] / 5"
"Trend: [↑ Increasing] [→ Stable] [↓ Decreasing]"

PERIOD SELECTOR:
"These trends are for: [Date Range]"
Change date range

RELATED FACTORS (correlation section):
TITLE:
"What Might Be Affecting This"

EXAMPLES:
"📋 On days you logged [Stress], fatigue increased by 40%"
"💧 Days with full hydration had 25% lower acne reports"
"😴 Poor sleep nights saw 60% more fatigue"

BOTTOM CTA:
"See Full Report" or "View Week-by-Week Breakdown"
```

#### Insights – Weekly Report

```
REPORT TITLE:
"Your Weekly Summary"

REPORT PERIOD:
"Week of March 10-16, 2026"

PRINT/EXPORT BUTTON:
"📥 Export as PDF" or "📧 Email Report"

REPORT SECTIONS:

SECTION 1 – OVERVIEW:
"This Week at a Glance"
Cards showing:
- Total entries: [X]
- Most logged symptom: [Symptom]
- Average mood: [Good]
- Highlights: [X] days of exercise, [X]L water per day average

SECTION 2 – SYMPTOM SUMMARY:
"Symptoms You Tracked"
List:
"• Fatigue: 5 entries (Mon, Tue, Wed, Fri, Sat) – Average severity 3/5"
"• Acne: 3 entries (Tue, Wed, Sun) – Average severity 2/5"
"• Low energy: 2 entries (Thu, Fri)"

SECTION 3 – MOOD TRENDS:
"How You've Been Feeling"
Emoji + frequency
"😊 Good: 4 days" | "🙂 Neutral: 2 days" | "😔 Down: 1 day"

Key mood drivers:
"Best day: Wednesday (felt Great after exercise)"
"Challenging day: Tuesday (coincided with symptom flare)"

SECTION 4 – LIFESTYLE METRICS:
"Habits & Activities"
"Water: Averaged [X] glasses/day (Goal: 8)"
"Sleep: Averaged [X] hours/night (Goal: 7-9)"
"Exercise: [X] sessions this week"

SECTION 5 – KEY INSIGHTS:
"Patterns & Connections"
"Insight 1: Fatigue increased mid-week. Could be related to poor sleep Tuesday-Wednesday."
"Insight 2: After you exercised, mood improved noticeably."
"Insight 3: Full hydration days correlated with clearer skin."

SECTION 6 – RECOMMENDATIONS:
"What You Might Consider"
"• Try increasing water intake on high-symptom days"
"• Continue regular exercise—it seems to help your mood"
"• Monitor sleep quality; it may impact your fatigue"

BOTTOM ACTION:
"📧 Email This Report" | "🔄 Share with Healthcare Provider"
```

---

### 4.5 Learn Tab Microcopy

#### Learn Hub – Featured Content

```
SCREEN TITLE:
"Learn & Discover"

SUBHEADING:
"Build your PCOS knowledge, one article at a time"

FEATURED ARTICLE CARD:
HEADLINE:
"Understanding Insulin Resistance and PCOS"

CARD BODY:
"Learn how insulin impacts your PCOS symptoms and practical steps you can take today."

CARD FOOTER:
"5 min read" | "Article" | "👁 1.2K views"

FEATURED CTA:
"Read Full Article →"

SECTION – BROWSE BY CATEGORY:
"Explore Topics"

CATEGORY BUTTONS (grid):
"🏥 PCOS Basics" (14 items)
"🌽 Nutrition & Diet" (18 items)
"🏃 Exercise & Movement" (12 items)
"😴 Sleep & Rest" (10 items)
"🧠 Mental Health" (15 items)
"💊 Medication & Supplements" (9 items)
"👨‍⚕️ Fertility & Family Planning" (8 items)

SECTION – RECENT CONTENT:
"Latest Updates"

CONTENT CARDS (grid, 3-4 per row):
Card format:
[Thumbnail image]
"Article Title" or "Video Title"
"Category • [Duration]"
"👁 View count"

CARDS TO SHOW (examples):
"PCOS & Nutrition: Balancing Macros | Article • 6 min read"
"Gentle Yoga for PCOS | Video • 12 min"
"Stress Management & Hormones | Article • 8 min read"

SEARCH BAR:
Placeholder: "Search articles, videos, and topics..."

BOTTOM NAVIGATION:
"My Bookmarks (5)" link (shows bookmarked articles)
```

#### Learn – Article Reader

```
ARTICLE HEADLINE:
"The Complete Guide to PCOS and Nutrition"

ARTICLE METADATA:
"By Dr. Sarah Chen | March 2026 | 12 min read"

SAVE/SHARE BUTTONS (top-right):
"❤️ Bookmark" (becomes filled when bookmarked)
"↗️ Share"

ARTICLE BODY:
[Fully formatted article with:
- Body text
- Subheadings
- Images with captions
- Pull quotes / highlighted sections
- Lists and callouts
]

RELATED TOPICS SECTION (bottom):
"Learn More About:"
"← PCOS basics"
"← Insulin Resistance"
"← Meal Planning →"

RELATED ARTICLES SECTION (bottom):
"Related Reading"
Card grid showing 2-3 related articles

BOTTOM NAV:
"← Back" and "Continue Reading Next Article →"
```

#### Learn – Video Player

```
VIDEO PLAYER:
[Full-screen capable video player]

VIDEO TITLE (below player):
"Gentle Yoga for PCOS Symptom Relief"

VIDEO METADATA:
"Instructor: Lisa Wong | 12 minutes | 4.8 ⭐ (256 reviews)"

SAVE/SHARE BUTTONS:
"❤️ Bookmark" | "↗️ Share"

VIDEO DESCRIPTION:
"This 12-minute gentle yoga session is designed specifically for PCOS patients. Focus on hip openers, pelvic release, and stress management.

What you'll learn:
• 5 key poses for PCOS relief
• How to modify movements for your body
• Breathing techniques to reduce stress

Instructor notes:
If you have active pelvic pain, skip the deep hip openers in the second half."

TRANSCRIPT TOGGLE:
"📄 View Transcript"
[Transcript expands below]

RELATED VIDEOS:
"More from this instructor" or "Similar Videos"

BOTTOM NAV:
"← Back" | "Continue to Next Video →"
```

#### Learn – Content Library

```
SCREEN TITLE:
"Content Library"

SEARCH BAR:
Placeholder: "Search for topics, articles, or videos..."

FILTER/SORT SECTION:
CATEGORY FILTER:
[Checkboxes]
☐ PCOS Basics
☐ Nutrition & Diet
☐ Exercise
☐ Sleep
☐ Mental Health
☐ Medication & Supplements
☐ Fertility & Family Planning

CONTENT TYPE FILTER:
[Checkboxes]
☐ Articles
☐ Videos
☐ Infographics

SORT BY:
Dropdown: Newest | Most Popular | Most Relevant | A-Z

RESULTS HEADER:
"Showing 124 results for '[search term]' in [Category]"

CONTENT CARDS:
[Grid of content with filters applied]

PAGINATION:
"< Prev" [1 2 3 4 5] "Next >"

EMPTY STATE (no results):
Headline: "No results found"
Text: "Try adjusting your search or filters"
Button: "Browse All Content"
```

#### Learn – Empty State / No Results

```
HEADLINE:
"Nothing matches those filters"

BODY TEXT:
"We couldn't find articles or videos matching your search. Try adjusting your keywords or category filters."

SUGGESTION CARDS:
"Try these popular topics instead:"
Links:
"← PCOS Nutrition Basics"
"← Exercise for PCOS"
"← Understanding Hormones"

CLEAR FILTERS BUTTON:
"Clear All Filters"

BROWSE ALL BUTTON:
"Browse All Content"
```

---

### 4.6 Account & Settings Microcopy

#### My Profile

```
SCREEN TITLE:
"My Profile"

PROFILE CARD:
[Avatar image]
Name: "[User Name]"
Email: "user@example.com"
"Member since March 2026"

EDIT PROFILE BUTTON:
"✏️ Edit Profile"

HEALTH GOALS DISPLAY:
"Your Goals: Weight management, Better sleep, Clear skin"

SETTINGS MENU:
"⚙️ Settings & Preferences"

MENU ITEMS:
"🔔 Reminders & Notifications"
"🎨 App Preferences"
"🔒 Health & Privacy"
"❓ Help & Support"
"📋 Account"

BOTTOM SECTION:
"🚪 Log Out"

FOOTER TEXT:
"Version 1.0.3"
```

#### Edit Profile

```
SCREEN TITLE:
"Edit Your Profile"

SUBHEADING:
"Update your personal and health information"

SECTION 1 – PHOTO:
"Profile Photo"
[Avatar image box with "Tap to change" prompt]

SECTION 2 – BASIC INFO:
NAME LABEL:
"Full Name"

NAME INPUT:
Placeholder: "e.g., Sarah Johnson"

EMAIL LABEL:
"Email Address"

EMAIL DISPLAY:
"sarah.johnson@example.com"
"Can't change email here. Contact support if needed."

DATE OF BIRTH LABEL:
"Date of Birth (optional)"

DATE PICKER:
Placeholder: "MM/DD/YYYY"

HELPER TEXT:
"Helps us provide age-appropriate wellness content"

SECTION 3 – HEALTH INFO:
CURRENT SYMPTOMS LABEL:
"Current Symptoms"

SYMPTOMS MULTI-SELECT:
[Checkboxes of symptoms user selected during onboarding, editable]

HELPER TEXT:
"We use these to personalize your tracking and insights"

HEALTH GOALS LABEL:
"Health Goals"

GOALS MULTI-SELECT:
[Checkboxes]

MEDICATIONS LABEL:
"Current Medications (optional)"

MEDICATIONS INPUT:
Textarea, placeholder: "List any medications or supplements you're taking"

HELPER TEXT:
"This helps us provide relevant information and recommend safe supplements"

ADDITIONAL NOTES LABEL:
"Anything else we should know? (optional)"

NOTES INPUT:
Textarea, placeholder: "e.g., Other health conditions, dietary preferences, etc."

SAVE BUTTON:
"Save Changes"

CANCEL BUTTON:
"Cancel"

SUCCESS MESSAGE:
Toast: "✓ Profile updated"

VALIDATION ERRORS:
- Empty name: "Please enter your name"
- Invalid email format: "Please enter a valid email"
- Invalid date: "Please enter a valid date"
```

#### Reminders & Notifications

```
SCREEN TITLE:
"Reminders & Notifications"

SUBHEADING:
"Stay on track with personalized reminders"

SECTION 1 – DAILY REMINDERS:
HEADER TEXT:
"Daily reminders help you stay consistent. Set a time for each:"

MORNING REMINDER:
[Toggle switch] "Morning Routine Reminder"
Status: [ON/OFF]
Time picker: "⏰ [7:00 AM]" (if enabled)
Helper: "Get reminded: water, meals, daily goals"

AFTERNOON CHECK-IN:
[Toggle switch] "Afternoon Check-in"
Status: [ON/OFF]
Time picker: "⏰ [12:00 PM]" (if enabled)
Helper: "Check in with your body and how you're feeling"

EVENING REFLECTION:
[Toggle switch] "Evening Reflection"
Status: [ON/OFF]
Time picker: "⏰ [8:00 PM]" (if enabled)
Helper: "Log your mood and prepare for better sleep"

SLEEP REMINDER:
[Toggle switch] "Sleep Reminder"
Status: [ON/OFF]
Time picker: "⏰ [10:00 PM]" (if enabled)
Helper: "Time to wind down and prepare for bed"

SECTION 2 – NOTIFICATION SETTINGS:
HEADER TEXT:
"How would you like to be notified?"

PUSH NOTIFICATIONS:
[Toggle switch] "Push Notifications"
Helper: "Receive on-screen notifications"

SOUND:
[Toggle switch] "Sound"
Helper: "Play a sound with notifications"

VIBRATION:
[Toggle switch] "Vibration"
Helper: "Vibrate when you receive a notification"

SECTION 3 – QUIET HOURS:
HEADER TEXT:
"Mute notifications during these hours"

QUIET HOURS:
[Toggle switch] "Quiet Hours"
Status: [ON/OFF]
Start time: "From ⏰ [10:00 PM]" (if enabled)
End time: "To ⏰ [8:00 AM]" (if enabled)
Helper: "Reminders will be delivered after quiet hours end"

BOTTOM ACTIONS:
"Reset to Default Settings" button (optional)

SAVE MESSAGE:
Auto-save with toast: "✓ Preferences saved"
```

#### App Preferences

```
SCREEN TITLE:
"App Preferences"

SECTION 1 – APPEARANCE:
THEME LABEL:
"Theme"

THEME OPTIONS (radio buttons):
◯ Light Mode
◯ Dark Mode
◯ System Default (follows device setting)

SECTION 2 – LANGUAGE:
LANGUAGE LABEL:
"Language"

LANGUAGE DROPDOWN:
"English (US)"
Options: English (US), Spanish, French, German (if applicable)

SECTION 3 – UNITS:
UNITS LABEL:
"Units of Measurement"

WEIGHT:
Dropdown: "Kilograms (kg)" or "Pounds (lbs)"

HEIGHT:
Dropdown: "Centimeters (cm)" or "Feet & Inches (ft)"

VOLUME (for water tracking):
Dropdown: "Milliliters (ml)" or "Ounces (oz)"

SECTION 4 – OTHER:
AUTO-LOCK LABEL:
"Auto-lock after inactivity"

AUTO-LOCK OPTIONS:
Dropdown: "Never" | "5 minutes" | "10 minutes" | "15 minutes"

Helper: "For security, the app will lock and require your password"

OFFLINE MODE LABEL:
"Offline Mode"

OFFLINE MODE INFO:
"When offline, your entries are saved locally and synced when you reconnect. [Learn more]"

BOTTOM ACTIONS:
Auto-save with toast: "✓ Preferences updated"
```

#### Health & Privacy

```
SCREEN TITLE:
"Health & Privacy"

SUBHEADING:
"Control your data and privacy settings"

SECTION 1 – YOUR DATA:
HEADER TEXT:
"Download or manage your personal health data"

DATA EXPORT TITLE:
"📥 Download My Data"

DATA EXPORT DESCRIPTION:
"Get a copy of all your health data, including symptoms, moods, and logs. You can download it as JSON or CSV format."

DATA EXPORT BUTTON:
"Download My Data"

DOWNLOAD OPTIONS (modal when clicked):
Radio options:
◯ JSON Format (for backup)
◯ CSV Format (for spreadsheet apps)

Button: "Download" | "Cancel"

SUCCESS MESSAGE:
Toast: "Your download will start shortly"

EXPORT FREQUENCY NOTE:
"You can download your data once per month"

SECTION 2 – DATA RETENTION:
LABEL:
"How long we keep your data"

TEXT:
"Your data is stored securely on our servers. If you delete your account, all data is permanently removed within 30 days."

LEARN MORE LINK:
"[Read our data retention policy]"

SECTION 3 – DANGER ZONE:
HEADER TEXT (Red warning color):
"Irreversible Actions"

DELETE ACCOUNT TITLE:
"🚪 Delete My Account"

DELETE ACCOUNT DESCRIPTION:
"Permanently delete your account and all associated data. This action cannot be undone."

DELETE ACCOUNT BUTTON:
"Delete My Account" (Red button, destructive styling)

DELETE CONFIRMATION MODAL:
HEADLINE:
"Are you sure?"

WARNING MESSAGE:
"⚠️ Deleting your account will:"
"• Permanently remove all your health data"
"• Cancel any active subscriptions"
"• Cannot be undone"

PASSWORD CONFIRMATION:
"Confirm with your password:"
[Password input field]

CANCEL BUTTON:
"Cancel – I want to keep my account"

DELETE BUTTON:
"Yes, Delete My Account" (Red, destructive style)

ERROR IF PASSWORD WRONG:
"Incorrect password. Please try again."

SUCCESS MESSAGE (after deletion):
"Your account has been deleted. You're logged out."
→ Redirects to Welcome screen

SECTION 4 – LEGAL:
"Privacy & Terms"
Links:
"📄 Privacy Policy"
"📋 Terms of Service"
"⚖️ Data Processing Agreement"

FOOTER NOTE:
"Questions about your privacy? Contact us at privacy@oviora.com"
```

#### Logout Confirmation

```
MODAL TITLE:
"Log Out?"

CONFIRMATION TEXT:
"Are you sure you want to log out? You'll need to log back in to see your data."

INFORMATION:
"Your data is safely stored and encrypted. We'll keep your information secure while you're away."

CANCEL BUTTON:
"Cancel"

LOGOUT BUTTON:
"Log Out" (Secondary/destructive styling)

ON CONFIRM:
Logout → Redirect to Welcome/Login screen

MESSAGE AFTER LOGOUT:
Toast or screen: "You've been logged out. See you next time!"
```

---

## 5. ERROR STATES

Comprehensive error messaging for all failure scenarios.

### 5.1 Form Validation Errors

| Scenario                           | Error Headline       | Error Message                                                     | CTA                    | Secondary CTA       |
| ---------------------------------- | -------------------- | ----------------------------------------------------------------- | ---------------------- | ------------------- |
| **Email Missing**                  | Email required       | Please enter your email address                                   | Re-enter               | Cancel              |
| **Invalid Email Format**           | Invalid email        | Please enter a valid email address (e.g., name@example.com)       | Try again              | Use different email |
| **Email Already Registered**       | Email already exists | This email is already associated with an Oviora account           | Log in with this email | Use different email |
| **Password Too Weak**              | Weak password        | Your password needs: 8+ characters, 1 number, 1 special character | Update password        | Read password tips  |
| **Passwords Don't Match**          | Password mismatch    | Your passwords don't match                                        | Re-enter password      | Reset form          |
| **Required Field Empty (General)** | Missing information  | Please fill in all required fields                                | Review form            | Contact support     |
| **Invalid Date**                   | Invalid date         | Please enter a valid date (MM/DD/YYYY)                            | Select date again      | Help me             |

### 5.2 Authentication Errors

| Scenario                                   | Error Headline              | Error Message                                                                                      | CTA                | Secondary CTA       |
| ------------------------------------------ | --------------------------- | -------------------------------------------------------------------------------------------------- | ------------------ | ------------------- |
| **Wrong Login Credentials (1-2 attempts)** | Incorrect email or password | Please check your email and password. They're case-sensitive.                                      | Try again          | Forgot password?    |
| **Wrong Credentials (3+ attempts)**        | Multiple failed attempts    | For your security, please reset your password                                                      | Reset password     | Contact support     |
| **Account Not Found**                      | Account not found           | No account found with this email                                                                   | Create new account | Try different email |
| **Account Locked**                         | Account temporarily locked  | Too many login attempts. Your account is temporarily locked for security. Try again in 30 minutes. | Wait & retry       | Contact support     |
| **Session Expired**                        | Session expired             | Your session has ended for security. Please log in again.                                          | Log back in        | Contact support     |
| **Unauthorized Access**                    | Access denied               | You don't have permission to view this information.                                                | Go back            | Contact support     |

### 5.3 Network & Connection Errors

| Scenario                           | Error Headline      | Error Message                                                              | CTA               | Secondary CTA      |
| ---------------------------------- | ------------------- | -------------------------------------------------------------------------- | ----------------- | ------------------ |
| **No Internet Connection**         | No internet         | Please check your internet connection and try again.                       | Retry             | Continue offline   |
| **Slow/Poor Connection (timeout)** | Connection timeout  | The request took too long. Please check your connection and try again.     | Retry             | Try later          |
| **DNS Error**                      | Connection failed   | We couldn't reach our servers. Please check your internet.                 | Retry             | Use VPN            |
| **Server Down / 503**              | Service unavailable | Oviora is temporarily unavailable. We're working on it. Check back soon.   | Retry in a moment | Status page        |
| **Sync Failed**                    | Sync failed         | We couldn't sync your changes. Don't worry—your data is saved locally.     | Retry sync        | Continue offline   |
| **Upload Failed (Photo/File)**     | Upload failed       | The file couldn't be uploaded. Please check your connection and try again. | Retry upload      | Try different file |

### 5.4 Data-Related Errors

| Scenario                     | Error Headline     | Error Message                                                                       | CTA             | Secondary CTA       |
| ---------------------------- | ------------------ | ----------------------------------------------------------------------------------- | --------------- | ------------------- |
| **No Data / Empty State**    | No data yet        | You haven't logged any [symptoms/moods] yet. Start tracking to see insights.        | Add first entry | Learn how to track  |
| **Search / No Results**      | No results         | No [symptoms/articles] match your search. Try different keywords.                   | Adjust search   | Clear filters       |
| **Data Corruption**          | Data error         | We encountered an issue reading your data. Please refresh the app.                  | Refresh app     | Contact support     |
| **Data Sync Conflict**       | Merge conflict     | Your data was modified in another location. Choose which version to keep.           | Keep mine       | Keep server version |
| **Duplicate Entry Detected** | Duplicate detected | You've already logged this [symptom] at this time. Edit the existing entry instead? | Go to entry     | Create new anyway   |

### 5.5 Permission Errors

| Scenario                           | Error Headline           | Error Message                                                                | CTA           | Secondary CTA              |
| ---------------------------------- | ------------------------ | ---------------------------------------------------------------------------- | ------------- | -------------------------- |
| **Camera Permission Denied**       | Camera access denied     | Oviora needs camera access to take a profile photo. Enable in Settings.      | Open Settings | Skip photo upload          |
| **Notification Permission Denied** | Notifications disabled   | Oviora won't send reminders without notification access. Enable in Settings. | Open Settings | Continue without reminders |
| **Calendar Access Denied**         | Calendar access denied   | To sync your cycle, enable calendar access in Settings.                      | Open Settings | Skip for now               |
| **Microphone Permission Denied**   | Microphone access denied | Oviora needs microphone access for voice notes. Enable in Settings.          | Open Settings | Type instead               |

### 5.6 Account & Data Management Errors

| Scenario                          | Error Headline  | Error Message                                                                  | CTA                    | Secondary CTA    |
| --------------------------------- | --------------- | ------------------------------------------------------------------------------ | ---------------------- | ---------------- |
| **Password Reset Email Not Sent** | Email failed    | We couldn't send password reset email. Check your email address and try again. | Retry                  | Support          |
| **Password Change Failed**        | Update failed   | We couldn't update your password. Please try again or contact support.         | Retry                  | Contact support  |
| **Profile Update Failed**         | Save failed     | Your profile changes couldn't be saved. Try again.                             | Retry                  | Discard changes  |
| **Photo Upload Too Large**        | File too large  | File size exceeds 5MB. Please choose a smaller photo.                          | Choose different photo | Compress & retry |
| **Data Export Failed**            | Export failed   | We couldn't generate your data export. Try again in a moment.                  | Retry                  | Contact support  |
| **Account Deletion Failed**       | Deletion failed | Your account couldn't be deleted. Please try again.                            | Retry                  | Contact support  |

### 5.7 Feature-Specific Errors

| Scenario                             | Error Headline      | Error Message                                          | CTA            | Secondary CTA         |
| ------------------------------------ | ------------------- | ------------------------------------------------------ | -------------- | --------------------- |
| **No Symptom Selected (Log Screen)** | No symptom selected | Please select at least one symptom to log.             | Select symptom | Cancel                |
| **Invalid Severity (Blank)**         | Severity required   | Please rate the severity of your symptom (1-5).        | Rate severity  | Skip severity         |
| **Report Generation Failed**         | Report failed       | We couldn't generate your report. Please try again.    | Retry          | Contact support       |
| **Reminder Setup Failed**            | Save failed         | We couldn't save your reminder preferences. Try again. | Retry          | Try different time    |
| **Content Loading Failed**           | Content unavailable | We couldn't load this article. Please try again.       | Retry          | Try different article |

---

### 5.8 Error Recovery Patterns

All errors follow a consistent pattern:

```
┌─────────────────────────────────────┐
│ ⚠️ Error Headline (Short & Clear)   │
├─────────────────────────────────────┤
│ Detailed explanation of what went    │
│ wrong, written in plain language.    │
│                                      │
│ Include actionable advice:           │
│ "Check your connection and try       │
│ again" or "Verify your password"    │
├─────────────────────────────────────┤
│ [Primary CTA: "Retry"] [Secondary]   │
└─────────────────────────────────────┘

DESIGN PRINCIPLES:
- Icon: Warning (⚠️) or Error (❌) emoji
- Color: Red (#E53935) or Amber (#FF9800)
- Dismiss option: Manual or auto-dismissal after action taken
- Logging: All errors logged for debugging (but don't tell user)
- Retry: Always offer "Retry" for transient errors
- Escalation: Offer "Contact Support" for persistent errors
```

---

## 6. EMPTY STATES

Guidance for every screen that can appear empty (first-time user or no data results).

### 6.1 Onboarding Empty States

#### Welcome Screen (App Launch)

```
Visual: Large app icon or hero illustration
Headline: "Welcome to Oviora"
Copy: "Your personal PCOS companion"
Primary CTA: "Get Started"
Secondary CTA: "I already have an account"
```

#### Dashboard (New User, First Day)

```
Visual: Illustration of person starting journey, soft colors
Headline: "Your wellness journey starts here"
Copy: "Track your symptoms, monitor your mood, and discover patterns that matter to you."
CTA: "Log Your First Symptom"

TIP CARDS BELOW:
✓ "Track symptoms to spot patterns"
✓ "Understand how you're feeling"
✓ "Get insights into your health"
```

### 6.2 Data Empty States

#### Tracker – No Symptoms Logged Today

```
Visual: Clipboard with heart icon
Headline: "No symptoms logged yet"
Copy: "Logging your symptoms helps us show you patterns over time."
CTA: "Log First Symptom"
```

#### Insights – No Data Yet (New User)

```
Visual: Empty chart or graph illustration
Headline: "Insights coming soon"
Copy: "Once you start logging, we'll show you trends and patterns to help you feel your best."
CTA: "Start Tracking"
```

#### Learn – Search with No Results

```
Visual: Magnifying glass with '?'
Headline: "No results found"
Copy: "We couldn't find content matching '[search term]'. Try adjusting your search or filters."
Suggestion: "Try: PCOS basics, Nutrition, Sleep health"
CTA: "Browse All Content"
```

#### Tracker – Lifestyle (No Entries)

```
Visual: Calendar with empty boxes
Headline: "Start logging your habits"
Copy: "Track your water intake, sleep, and exercise to discover what helps you feel best."
CTA: "Log Your First Entry"
```

### 6.3 Empty State Copy Patterns

**Goal:** Motivate user to take action while explaining why data matters.

**Pattern:**

1. **Illustration:** Visual that feels inviting, not clinical
2. **Headline:** Clear, positive (avoid "nothing to show")
3. **Supporting Copy:** 1-2 sentences explaining value
4. **CTA:** Action-oriented verb (Log, Start, Browse, Add)

**Good Examples:**

- ✅ "Track your symptoms to spot patterns"
- ✅ "Once you start logging, insights appear here"
- ✅ "Explore articles to expand your PCOS knowledge"

**Bad Examples:**

- ❌ "No data available"
- ❌ "Empty"
- ❌ "Click here to add something"

---

## 7. LOADING & TRANSITION STATES

Feedback provided while app processes actions.

### 7.1 Loading States

#### Full-Screen Loading (Initial Dashboard Load)

```
VISUAL: Skeleton screen matching Dashboard layout
- Gray placeholder boxes where content will appear
- Pulsing animation (gentle fade in/out)

COPY: "Getting your dashboard ready…"

DURATION: Usually 1-2 seconds
MAXIMUM: If > 5 seconds, show timeout error

ALTERNATIVE (if data is heavy):
"Loading your insights…" with progress indicator
```

#### Modal/Dialog Loading (Quick Log Save)

```
VISUAL:
- Overlay with spinner or progress bar
- Modal slightly dimmed

COPY: "Saving your symptom…" or "Saving mood…"

DURATION: Usually <1 second
- If >2 seconds, show cancel button: "This is taking a while. [Cancel]"
```

#### List/Infinite Scroll Loading

```
VISUAL:
- At bottom of list: skeleton cards (matching card height)
- Pulsing animation

COPY (optional): "Loading more entries…"

DURATION: Until items load
ACTION: User can scroll away and come back (loading persists in background)
```

#### Data Sync Background Loading

```
VISUAL:
- Subtle sync icon indicator (top-right of screen)
- Pulsing or rotating icon

COPY (tooltip if hover): "Syncing your data…"

NOTIFICATION (on complete):
Toast at top: "✓ Changes synced"

NEVER: Block user interaction during background sync
```

#### Chart/Graph Generation

```
VISUAL:
- Empty axis lines only
- Gradient skeleton loader (animated shimmer)

COPY: "Generating your insights…"

DURATION: Usually 2-5 seconds

FALLBACK: If >10 seconds, show message: "Still working… This is taking longer than usual"
```

### 7.2 Transition & Success States

#### Quick Log – Success Confirmation

```
PRIMARY: Toast notification (top center, slides down)
MESSAGE: "✓ [Symptom/Mood] logged"
DURATION: 3-4 seconds, then auto-dismiss
INTERACTION: User can tap X to dismiss early

SECONDARY (if Quick Log menu remains open):
MESSAGE: "What else would you like to log?"
OPTION A: Reset form for next entry (pre-select Log Mood if logged Symptom)
OPTION B: "Close Log" button

AFTER ACTIONS:
User could:
1. Log another item → Another success toast
2. Close modal → Return to Dashboard (with updated content)
3. Wait → Modal auto-closes after 5 seconds of inactivity
```

#### Profile Save – Success Feedback

```
TOAST: "✓ Profile updated"
SCREEN: Animate back to Profile overview screen
TIMING: 1-2 second delay before navigating, then transition

CONFIRMATION ON RETURN:
Dashboard shows confirmation banner: "Your profile was just updated"
```

#### Data Download / Export Success

```
MODAL: "Preparing your data…" with progress bar
COMPLETION:
- iOS: "Download complete. Check Notifications."
- Android: "File downloaded to your Downloads folder"
- Web: Browser default download behavior

NEXT STEP:
User can tap notification to open file
OR access from Files app
OR see download in email (if opted to email instead)
```

#### Form Submission Success

```
MODAL FLOW:
1. User taps "Submit" / "Save"
2. Button shows loading state (text grayed, spinner inside button)
3. On success:
   - Modal slides out
   - New screen appears with confirmation message
   - Data auto-scrolls to show updated entry

EXAMPLE - Sign Up:
Sign up → "Creating your account…" → Onboarding continues to Health Baseline screen
```

#### Reminder State Toggled

```
INTERACTION: User toggles "Morning Reminder" on
VISUAL FEEDBACK:
- Toggle switch animates (switch color changes)
- Time picker immediately appears below (slide-down animation)
- Other controls on screen slightly fade

CONFIRMATION:
Toast (bottom): "✓ Morning reminder set for 7:00 AM"

NO SUCCESS MESSAGE if:
- User toggles off (less critical)
- User cancels before finalizing
```

### 7.3 Transition Animations

**Guidelines:**

| Transition                 | Animation                                 | Duration | Effect                  |
| -------------------------- | ----------------------------------------- | -------- | ----------------------- |
| **Navigate to new screen** | Slide left (forward) / Slide right (back) | 300ms    | Easing: ease-out-cubic  |
| **Open modal**             | Fade in + scale up                        | 250ms    | Easing: ease-out-cubic  |
| **Close modal**            | Fade out + scale down                     | 200ms    | Easing: ease-in-cubic   |
| **List item added**        | Slide in from bottom + fade               | 300ms    | Easing: ease-out-cubic  |
| **Item deleted**           | Slide out left while fading               | 250ms    | Easing: ease-in-cubic   |
| **Tab switch**             | Fade between tabs (no slide)              | 150ms    | Easing: ease-in-out     |
| **Toast notification**     | Slide down from top                       | 300ms    | Auto-dismiss after 3-4s |
| **Form validation error**  | Shake (small horizontal movement)         | 200ms    | Then highlight field    |
| **Chart appears**          | Fade in + draw animation                  | 800ms    | Easing: ease-out-cubic  |

---

## 8. STRUCTURAL RECOMMENDATIONS

### 8.1 Navigation Architecture Recommendation

#### Why Tab Navigation?

**Chosen Pattern:** 5-Tab Bottom Navigation (primary) + Contextual Navigation (secondary)

**Tabs:**

1. **Dashboard** – Home/overview
2. **Tracker** – Daily logging hub
3. **Insights** – Data visualization & reports
4. **Learn** – Education content
5. **Account** – Settings & profile

**Benefits:**

- ✅ **Mobile-friendly:** Tab bar always within thumb reach
- ✅ **Clear mental model:** Each tab = major function
- ✅ **Discoverable:** All main features visible
- ✅ **Reduced cognitive load:** No hidden hamburger menus
- ✅ **Quick task switching:** Common workflows (log → view → learn) seamless

**Why NOT Drawer/Hamburger?**

- ❌ Hidden navigation reduces discoverability
- ❌ Health app users often new to apps; need visible options
- ❌ More taps to access core features
- ❌ Settings feel "buried" to users

**Why NOT Tab Navigation at Top?**

- ❌ Harder to reach on mobile
- ❌ Scrolls off screen on long content pages
- ❌ Less stable/accessible for quick switching

---

### 8.2 Screens Causing Confusion (Flags & Fixes)

#### Flag 1: Onboarding Abandonment Risk

**Screen:** Health Baseline Setup → Multiple questions in a row

**Problem:**
Users may feel overwhelmed with multiple choice questions; may exit if unsure answers.

**Fix - Implement Progressive Disclosure:**

- Show 1-2 questions per screen instead of all at once
- "Continue" button feels faster/lighter than massive form
- Add "Skip" or "I'm not sure" for optional fields
- Use clear progress indicator ("2 of 5")

**Implementation:**

```
INSTEAD OF:  [diagnosis] [duration] [symptoms] [meds] [goals] - All on one screen
USE:        Screen 1: [diagnosis]
            ↓ Continue
            Screen 2: [duration]
            ↓ Continue
            Screen 3: [symptoms (most common pre-selected)]
            etc.
```

---

#### Flag 2: Tracker Tab Confusion (Where to Log?)

**Screens:** Dashboard Quick Log vs. Tracker Tab → Both log symptoms

**Problem:**
New users may not understand difference between Quick Log (modal) and Tracker (dedicated screen). Seen redundancy; unclear which to use.

**Fix - Clear UX Distinction:**

```
QUICK LOG (Dashboard FAB):
- Purpose: "Log right now, in <3 taps"
- Use when: Currently experiencing symptom, want quick entry
- Stays on dashboard, fast
- Best for: "I felt fatigue starting at 2pm"

TRACKER TAB:
- Purpose: "View/edit today's full log or past dates"
- Use when: Want to see everything, add past dates, edit
- View/edit capability
- Best for: "Let me review what I logged this week"
```

**Design Implementation:**

- Dashboard FAB only says "Quick Log + icon" (not "Log Symptom Symptom")
- Tracker tab page title: "View & Edit Your Symptoms"
- First launch tooltip: "Quick Log for fast entries. Use Tracker to view/edit."

---

#### Flag 3: Insights Without Data (Empty State Problem)

**Screen:** Insights tab when no data logged yet

**Problem:**
Empty state can feel discouraging; users unsure why no insights.

**Fix - Proactive Guidance:**

```
INSTEAD OF:
"No data yet"

USE:
"Insights coming soon"
"Log 3+ symptoms over 2+ days to see trends"

PROGRESS INDICATOR:
"You've logged: 1 symptom. Aim for 3+ to see patterns."

CTA NOT GENERIC:
"Start Logging →" instead of "Add Data"
```

---

#### Flag 4: Settings Buried (Reminders Hard to Find)

**Screen:** Can adjust reminders in Onboarding, Settings, AND Dashboard?

**Problem:**
Reminder settings scattered across app; user unsure where to change.

**Fix - Single Source of Truth:**

```
REMINDER SETTINGS: Account Tab → Reminders & Notifications (only place)
REMINDER QUICK TOGGLE: Dashboard info icon → link to full settings
```

---

#### Flag 5: Account Deletion Friction (Too Easy to Delete?)

**Screen:** Health & Privacy → Delete Account (one button tap)

**Problem:**
Permanent data loss with insufficient warning.

**Fix - Graduated Confirmation:**

```
Step 1: User taps "Delete My Account"
        ↓
Step 2: Confirmation modal
        "Are you sure? This cannot be undone."
        "Your data will be permanently deleted."

Step 3: Password verification required
        "To confirm, re-enter your password"

Step 4: Second confirmation
        "I understand my account will be deleted"
        [Checkbox required to make delete button active]
```

---

### 8.3 Screens That Could Be Simplified or Merged

#### Opportunity 1: Merge Health Baseline & Goals

**Current State:**

- Onboarding Screen 1: PCOS info
- Onboarding Screen 2: Health Goals (separate)

**Recommendation:** Merge into single "Health Overview" screen

```
BEFORE:
Screen 1: "When diagnosed?" → "What symptoms?" → "What medications?"
Screen 2: "What are your health goals?"

AFTER:
Screen 1: "Tell Us About Your Health"
├─ When diagnosed?
├─ Current symptoms (checkboxes)
├─ What's your main goal? (radio or prominent checkboxes)

Rationale: Both about health status; no need for 2 screens
```

---

#### Opportunity 2: Combine Lifestyle Trackers into One

**Current State:**

- Water tracker (separate)
- Sleep tracker (separate)
- Exercise tracker (separate)

**Recommendation:**
Keep separate but provide "Quick Add All" option

```
CURRENT FLOW:
Tab: Lifestyle
→ Subtabs: Water | Sleep | Exercise | Meal (4 areas)

ALTERNATIVE (more scannable):
Tab: Lifestyle
→ All-in-one daily checkin:
  ✓ Water: [8 glasses]
  ✓ Sleep: [7 hours]
  ✓ Exercise: [30 min]
  ✓ Meals logged: [3 items]

Benefit: User sees full lifestyle picture at once
```

---

#### Opportunity 3: Simplify Learn Hub Search

**Current State:**

- Featured content → Category buttons → Browse → Search

**Recommendation:** Flatten to Featured + Search + Categories (no extra Browse layer)

```
SIMPLIFIED FLOW:
Learn Tab
├─ Search bar (prominent)
├─ Featured article
├─ Category buttons (direct to filtered content)
└─ Recent articles (no intermediate Browse screen)

Removed: "Browse All" as separate screen (users go direct to category instead)
```

---

### 8.4 Progressive Disclosure Areas

Progressive disclosure = hide advanced features until user needs them.

| Feature                         | When Hidden                              | When Revealed                                               | Rationale                                                   |
| ------------------------------- | ---------------------------------------- | ----------------------------------------------------------- | ----------------------------------------------------------- |
| **Custom Symptoms**             | Onboarding (show the preset)             | Tracker tab (+ button) and Quick Log                        | Let user start with templates, add custom later             |
| **Advanced Filters** (Insights) | Basic view shows all data                | Small filter icon in corner                                 | Most users want simple view; power users find filters       |
| **Export/Share Reports**        | Hidden until report generated            | Report screen (prominent button)                            | Users must generate report first to export                  |
| **Detailed Mood Triggers**      | Quick log shows basic triggers           | Journal expansion area (tap to expand)                      | Simplify quick entry; detailed logging for those interested |
| **Medications Section**         | Optional during onboarding (Skip option) | Account settings (if user wants to add later)               | Not all users on meds; don't force entry                    |
| **Cycle Tracking**              | Only shown if user selected it as goal   | Full Cycle Tracker in Tracker tab                           | PCOS symptom; only relevant for some                        |
| **Advanced Chart Options**      | Default view with simple toggle          | Filter icon reveals more (symptoms, date range, comparison) | Simplify for casual users; experts find advanced options    |

---

### 8.5 Accessibility Considerations Per Screen

#### Dashboard

- **Color contrast:** All text >4.5:1 ratio, icons have labels
- **Button size:** FAB minimum 48x48dp (accessible touch target)
- **Screen reader:** "Today's Log" card read as list, not image
- **Animation:** Quick Log modal @prefers-reduced-motion disabled

#### Tracker

- **Form inputs:** Large touch targets (minimum 44x44dp)
- **Labels:** Always visible, not just placeholder text
- **Error messages:** Linked to field with aria-describedby
- **Date picker:** Native date input on mobile (better keyboard support)

#### Insights

- **Charts:** Alt text or fallback table view
- **Color not primary:** Use patterns + color for chart lines (colorblind-friendly)
- **Interactive charts:** Support keyboard navigation via arrow keys
- **Data table option:** Insights can be viewed as table (prefer-reduced-motion users)

#### Learn

- **Video captions:** All videos must have captions
- **PDFs:** Accessible (not image-based PDFs)
- **Text sizing:** Support zoom up to 200% without horizontal scroll
- **Links:** Descriptive link text (not "click here")

#### Settings

- **Toggle switches:** Keyboard accessible (spacebar to toggle)
- **Time pickers:** Support both touch and keyboard input
- **Field labels:** Visible, not floating over inputs
- **Error states:** Red alone doesn't indicate error (use icons + text)

#### Mobile Orientation

- **Responsive:** All screens adapt to portrait and landscape
- **Input fields:** Don't get covered by keyboards
- **Modals:** Full-screen on small devices, centered on larger

---

### 8.6 Copy Tone & Voice Guidelines

**Oviora's Voice:** Supportive, non-clinical, empowering, inclusive

#### Tone Principles

| Do                                  | Don't                                   |
| ----------------------------------- | --------------------------------------- |
| ✅ "You're doing great"             | ❌ "You're compliant with tracking"     |
| ✅ "Let's track together"           | ❌ "You must log daily"                 |
| ✅ "No pressure. Skip when needed." | ❌ "Incomplete profile"                 |
| ✅ "Your data is safe with us"      | ❌ "Data encrypted per HIPAA standards" |
| ✅ "Check in with your body"        | ❌ "Patient compliance check"           |
| ✅ "This pattern may interest you"  | ❌ "Abnormal reading detected"          |

#### Language Examples

**Error Tone:**

- ❌ "Invalid input"
- ✅ "Let's fix that before we continue"

**Success Tone:**

- ❌ "Entry accepted"
- ✅ "✓ You logged that—great work!"

**Empty State Tone:**

- ❌ "No data"
- ✅ "Let's start tracking. It takes <1 minute."

**Motivational Tone:**

- ❌ "You have logged 10 symptoms this week"
- ✅ "You've been consistent this week—that's what pays off."

---

## APPENDIX A: Feature Requirements Matrix

| Feature                    | MVP | Phase 2 | Notes                                     |
| -------------------------- | --- | ------- | ----------------------------------------- |
| **User Registration**      | ✅  |         | Form-based signup with email verification |
| **Symptom Logging**        | ✅  |         | Quick log + detailed view                 |
| **Mood Tracking**          | ✅  |         | Daily check-in + journaling               |
| **Water/Sleep/Exercise**   | ✅  |         | Basic logging without gamification        |
| **Push Reminders**         | ✅  |         | Time-customizable, can be turned off      |
| **Weekly/Monthly Reports** | ✅  |         | PDF export                                |
| **Basic Insights Charts**  | ✅  |         | Symptom frequency, mood trends            |
| **Education Library**      | ✅  |         | Pre-loaded articles + videos              |
| **User Profile**           | ✅  |         | Edit name, health baseline, goals         |
| **Data Export**            | ❌  | ✅      | JSON/CSV download of personal data        |
| **Community Forum**        | ❌  | ✅      | Moderated peer support                    |
| **Doctor Integration**     | ❌  | ✅      | Share reports with healthcare provider    |
| **Wearable Sync**          | ❌  | ✅      | Apple Health, Google Fit integration      |
| **Medication Reminders**   | ❌  | ✅      | Specific med + time scheduling            |
| **AI Recommendations**     | ❌  | Phase 3 | ML-based lifestyle suggestions            |
| **Cycle Prediction**       | ❌  | Phase 2 | Based on logged data                      |

---

## APPENDIX B: Device & OS Targets

| Aspect               | Requirement                              |
| -------------------- | ---------------------------------------- |
| **Primary Platform** | iOS 13+ + Android 9+                     |
| **Screen Sizes**     | 4.7" to 6.5" (phones); optional: tablets |
| **Orientation**      | Portrait primary; landscape supported    |
| **Connectivity**     | Online + offline-first architecture      |
| **Performance**      | App launch <2s; data load <3s            |
| **Accessibility**    | WCAG 2.1 AA minimum                      |

---

## APPENDIX C: Copy Testing & Iteration

**Recommended A/B Tests:**

1. **CTA Button Text:** "Log Symptom" vs. "Track Feeling Now"
2. **Empty State Tone:** Encouraging vs. Informational
3. **Error Message Length:** Short (<20 words) vs. Explanatory (50 words)
4. **Onboarding Flow:** Progressive (step-by-step) vs. Comprehensive (full form)

**Metrics to Track:**

- Onboarding completion rate (target: >70%)
- Daily active logging rate (target: >50% of users)
- Symptom log entry completion (target: >80% of sessions)
- Error recovery rate (target: >90% retry on validation error)

---

## CONCLUSION

This UX architecture document provides a complete blueprint for the Oviora mobile application. The design prioritizes **accessibility, simplicity, and emotional support**—core to serving PCOS patients who may be new to health technology or managing a complex condition.

**Key Takeaways:**

1. **Tab navigation** keeps core features visible and discoverable
2. **Progressive disclosure** reduces cognitive load for new users
3. **Consistent error messaging** builds trust and guides recovery
4. **Supportive tone** throughout reduces clinical friction
5. **Empty and loading states** are opportunities for engagement, not dead ends

**Next Steps:**

1. Hand this document to design team for Figma wireframes
2. Validate navigation flow with 3-5 PCOS patient interviews
3. Create detailed component library aligned with this spec
4. Build interactive prototype for user testing
5. Begin development with this spec as source of truth

---

**Document prepared for:** Oviora Product & Engineering Teams  
**Prepared by:** Senior UX Architect & Information Designer  
**Scope:** Complete mobile application specification (iOS & Android)  
**Status:** Ready for handoff to design & development team
