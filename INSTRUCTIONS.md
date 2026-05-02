# Vibe Notes — FlutterFlow Import Instructions

> **Skill level:** Complete beginner  
> **Time estimate:** 30–60 minutes  
> **What you'll have:** A fully functional meeting notes app in FlutterFlow

---

## Table of Contents

1. [Overview](#overview)
2. [Create Your FlutterFlow Project](#step-1-create-your-flutterflow-project)
3. [Set Up Your Theme / Colors](#step-2-set-up-your-theme--colors)
4. [Set Up Navigation](#step-3-set-up-navigation)
5. [Create Each Page](#step-4-create-each-page)
6. [Create Components](#step-5-create-components)
7. [Connect Navigation Actions](#step-6-connect-navigation-actions)
8. [Test Your App](#step-7-test-your-app)
9. [File Reference](#file-reference)

---

## Overview

### App Name: **Vibe Notes**

### Screens:
| Screen | Route Name | Description |
|--------|-----------|-------------|
| Sign In | `/signIn` | Login form with dark background |
| Forgot Password | `/forgotPassword` | Password reset form |
| Notes Home | `/notesHome` | Empty state with search bar |
| Dashboard | `/dashboard` | Main home with categories + review list |
| Monthly Archive | `/monthlyArchive` | Grid of month cards |
| Minutes List | `/minutesList` | Grid of meeting note cards |
| Note Detail | `/noteDetail` | Full note content view |
| Version History | `/versionHistory` | List of note versions |

### Components:
| Component | Description |
|-----------|-------------|
| Note Actions Sheet | Bottom sheet with "Mark as Approved" + "View Version History" |
| Note Card | Reusable card for displaying note previews |

### Navigation Flow:
```
Sign In ──→ Dashboard
  │              │
  ↓              ├──→ Drafts ──→ Monthly Archive ──→ Minutes List ──→ Note Detail
  Forgot         │                                                        │
  Password       ├──→ Minutes ──→ Minutes List ──→ Note Detail            │
                 │                                                        ↓
                 └──→ To be Reviewed ──→ Note Detail ──→ Actions Sheet
                                                              │
                                                              ├──→ Mark Approved
                                                              └──→ Version History
```

---

## Step 1: Create Your FlutterFlow Project

1. Go to [flutterflow.io](https://flutterflow.io) and sign in
2. Click **"Create New"** → **"Blank App"**
3. Name it **"Vibe Notes"**
4. Choose **Flutter** as the platform
5. Click **Create**

---

## Step 2: Set Up Your Theme / Colors

In FlutterFlow, go to **Theme Settings** (paint bucket icon in the left sidebar):

### Primary Colors
| Name | Hex Code | Where It's Used |
|------|----------|-----------------|
| Primary | `#1565A0` | Buttons, cards, links, icons |
| Secondary | `#0D4A73` | Darker accent areas |
| Tertiary | `#E53935` | Notification dots |

### Background Colors
| Name | Hex Code | Where It's Used |
|------|----------|-----------------|
| Primary Background | `#FFFFFF` | Most page backgrounds |
| Secondary Background | `#1A1A1A` | Dark pages (Sign In, Notes Home) |

### Text Colors
| Name | Hex Code | Where It's Used |
|------|----------|-----------------|
| Primary Text | `#1A1A1A` | Headings, main text |
| Secondary Text | `#757575` | Descriptions, labels |

### Fonts
1. Go to **Typography** in Theme Settings
2. Set **Display/Headline font** to **Outfit**
3. Set **Body/Label font** to **Readex Pro**
4. Both are available in Google Fonts (built into FlutterFlow)

---

## Step 3: Set Up Navigation

### Pages to Create
In FlutterFlow, go to the **Page Selector** (left sidebar) and create these pages:

1. Click **"+"** → **"New Page"** → Name: `SignIn` → Route: `/signIn`
2. Click **"+"** → **"New Page"** → Name: `ForgotPassword` → Route: `/forgotPassword`
3. Click **"+"** → **"New Page"** → Name: `NotesHome` → Route: `/notesHome`
4. Click **"+"** → **"New Page"** → Name: `Dashboard` → Route: `/dashboard`
5. Click **"+"** → **"New Page"** → Name: `MonthlyArchive` → Route: `/monthlyArchive`
6. Click **"+"** → **"New Page"** → Name: `MinutesList` → Route: `/minutesList`
7. Click **"+"** → **"New Page"** → Name: `NoteDetail` → Route: `/noteDetail`
8. Click **"+"** → **"New Page"** → Name: `VersionHistory` → Route: `/versionHistory`

### Set Initial Page
- Go to **App Settings** → Set **Initial Page** to `SignIn`

---

## Step 4: Create Each Page

For each page below, you have **two options**:

### Option A: Visual Builder (Recommended for Beginners)
Follow the step-by-step widget-by-widget instructions below.

### Option B: Custom Code (Advanced)
1. In FlutterFlow, go to **Developer Menu** → **Custom Code**
2. Create a **Custom Page**
3. Copy-paste the code from the corresponding `_widget.dart` file
4. You'll also need to add the `_model.dart` as a separate file

---

### Page 1: Sign In

**Background:** Dark image with white card at bottom

**Structure (widget tree):**
```
Scaffold (backgroundColor: #1A1A1A)
└── Stack
    ├── Container (full screen, dark image background + color overlay #AA000000)
    └── Align (bottom)
        └── Container (white, rounded top corners 24px)
            └── Padding (24 all sides)
                └── Column
                    ├── Text "Sign in" (Outfit, 32px, bold, #1565A0)
                    ├── Text "Email or phone number" (Readex Pro, 14px, #1A1A1A)
                    ├── TextField (border: #E0E0E0, rounded 8px)
                    ├── Row [Text "Password" | Icon+Text "Hide"]
                    ├── TextField (password, border: #E0E0E0, rounded 8px)
                    ├── Button "Sign in" (full width, #1565A0, rounded 25px, white text)
                    ├── Row [Checkbox "Remember me" | Text "Forgot Password?"]
                    └── Row [Text "Don't have an account?" | Text "Contact Administrator" (underlined)]
```

**Actions:**
- **Sign in button** → Navigate to `Dashboard`
- **Forgot Password? text** → Navigate to `ForgotPassword`

**Code file:** `pages/sign_in/sign_in_widget.dart`

---

### Page 2: Forgot Password

**Same dark background layout as Sign In**

**Structure:**
```
Scaffold (backgroundColor: #1A1A1A)
└── Stack
    ├── Container (dark image background)
    └── Align (bottom)
        └── Container (white, rounded top)
            └── Column
                ├── Row [← Back]
                ├── Text "Forgot Password" (#1565A0, bold, 28px)
                ├── Text "A password reset link will be sent to your email."
                ├── TextField (hint: "Enter your email address")
                └── Button "Submit" (full width, #1565A0)
```

**Actions:**
- **Back** → Pop (go back to Sign In)
- **Submit** → Show snackbar "Password reset link sent!"

**Code file:** `pages/forgot_password/forgot_password_widget.dart`

---

### Page 3: Notes Home (Empty State)

**Structure:**
```
Scaffold (backgroundColor: #1A1A1A)
└── SafeArea
    └── Column
        ├── Row [Text "Notes" (white, bold) | Circle Avatar]
        ├── SearchField (filled: #2E2E2E, hint: "Search notes...", search icon)
        └── Expanded Center (empty state: icon + "No notes yet")
```

**Code file:** `pages/notes_home/notes_home_widget.dart`

---

### Page 4: Dashboard (Main Home)

**Structure:**
```
Scaffold (backgroundColor: white)
└── SafeArea
    └── SingleChildScrollView
        └── Column
            ├── Row [Greeting chip (blue pill: avatar + "Hi, Good Day\nAkinola") | Search icon | Filter icon]
            ├── Row [Drafts card (blue, 120px tall) | Minutes card (blue)]
            ├── Row [Text "To be Reviewed" | Text "See All"]
            ├── NoteCard (with red dot)
            └── NoteCard (without red dot)
```

**Greeting chip details:**
- Blue pill shape (`#1565A0`, border radius 30px)
- Avatar (52px circle) + text column inside

**Category cards:**
- Blue (#1565A0), border radius 16px, height 120px
- Icon at top, title + count at bottom

**Actions:**
- **Drafts card** → Navigate to `MonthlyArchive`
- **Minutes card** → Navigate to `MinutesList`
- **See All** → Navigate to `MinutesList`
- **Note cards** → Navigate to `NoteDetail`

**Code file:** `pages/dashboard/dashboard_widget.dart`

---

### Page 5: Monthly Archive

**Structure:**
```
Scaffold (backgroundColor: white)
└── SafeArea
    └── Column
        ├── Row [← Back | Avatar]
        └── GridView (2 columns)
            └── Month Cards (blue, rounded 16px, "Jan 2024\n4 notes")
```

**Actions:**
- **Back** → Pop
- **Any month card** → Navigate to `MinutesList`

**Code file:** `pages/monthly_archive/monthly_archive_widget.dart`

---

### Page 6: Minutes List

**Structure:**
```
Scaffold (backgroundColor: white)
└── SafeArea
    └── Column
        ├── Row [← Back | Avatar]
        ├── Text "Minutes" (bold, 28px)
        └── GridView (2 columns)
            └── Note Cards (white, bordered, title/description/date)
```

**Actions:**
- **Back** → Pop
- **Any note card** → Navigate to `NoteDetail`

**Code file:** `pages/minutes_list/minutes_list_widget.dart`

---

### Page 7: Note Detail

**Structure:**
```
Scaffold (backgroundColor: white, FAB: blue circle "⋯")
└── SafeArea
    └── SingleChildScrollView
        └── Column
            ├── Row [← Back]
            ├── Text "Meeting #1 Agenda" (bold, 26px)
            ├── Text (paragraph 1 content)
            ├── Dotted Divider
            ├── Text (paragraph 2 content)
            └── Text "Last edited on 19/3/2024 (Ver. 2)" (italic, grey)
```

**Actions:**
- **Back** → Pop
- **FAB (⋯ button)** → Open `NoteActionsSheet` as bottom sheet

**Code file:** `pages/note_detail/note_detail_widget.dart`

---

### Page 8: Version History

**Structure:**
```
Scaffold (backgroundColor: white)
└── SafeArea
    └── Column
        ├── Row [← Back]
        └── ListView
            ├── Row [Clock icon | "Current Version\n10:22pm, Sep 1"]
            ├── Dotted Divider
            ├── Row [Clock icon | "Version 3\n02:12am, Aug 31"]
            ├── Row [Clock icon | "Version 2\n05:12pm, Aug 28"]
            └── Row [Clock icon | "Version 1\n12:12pm, Aug 26"]
```

**Actions:**
- **Back** → Pop
- **Any version row** → Navigate to `NoteDetail`

**Code file:** `pages/version_history/version_history_widget.dart`

---

## Step 5: Create Components

### Component 1: Note Actions Sheet

1. In FlutterFlow, go to **Components** in the left sidebar
2. Click **"+"** → **"New Component"** → Name: `NoteActionsSheet`
3. Build the bottom sheet UI:

```
Container (white, rounded top 20px)
└── Column
    ├── Align right: Icon (X close)
    ├── Row [Check icon | "Mark as Approved"]
    └── Row [History icon | "View Version History" | Chevron right]
```

**Code file:** `components/note_actions_sheet/note_actions_sheet_widget.dart`

### Component 2: Note Card (Optional reusable component)

**Code file:** `components/note_card/note_card_widget.dart`

---

## Step 6: Connect Navigation Actions

In FlutterFlow's visual builder, for each interactive element:

1. **Select the widget** (button, text, card)
2. Click **"Actions"** in the properties panel
3. Choose **"Navigate To"** → Select the target page

| From | Element | Action | Target |
|------|---------|--------|--------|
| Sign In | Sign In button | Navigate | Dashboard |
| Sign In | "Forgot Password?" text | Navigate | ForgotPassword |
| Forgot Password | Back row | Navigate Back | - |
| Forgot Password | Submit button | Show Snackbar | - |
| Dashboard | Drafts card | Navigate | MonthlyArchive |
| Dashboard | Minutes card | Navigate | MinutesList |
| Dashboard | "See All" text | Navigate | MinutesList |
| Dashboard | Note cards | Navigate | NoteDetail |
| Monthly Archive | Back | Navigate Back | - |
| Monthly Archive | Month cards | Navigate | MinutesList |
| Minutes List | Back | Navigate Back | - |
| Minutes List | Note cards | Navigate | NoteDetail |
| Note Detail | Back | Navigate Back | - |
| Note Detail | FAB | Show Bottom Sheet | NoteActionsSheet |
| Actions Sheet | "Mark as Approved" | Close + Snackbar | - |
| Actions Sheet | "View Version History" | Close + Navigate | VersionHistory |
| Version History | Back | Navigate Back | - |

---

## Step 7: Test Your App

1. Click the **"Test"** / **"Preview"** button in the top-right corner of FlutterFlow
2. Walk through the flow: Sign In → Dashboard → Drafts/Minutes → Note Detail → Actions → Version History
3. Check all navigation links work
4. Check the dark pages (Sign In, Forgot Password, Notes Home) look correct

---

## File Reference

```
app_1/
├── pages/
│   ├── sign_in/
│   │   ├── sign_in_model.dart          ← State management
│   │   └── sign_in_widget.dart         ← UI code
│   ├── forgot_password/
│   │   ├── forgot_password_model.dart
│   │   └── forgot_password_widget.dart
│   ├── notes_home/
│   │   ├── notes_home_model.dart
│   │   └── notes_home_widget.dart
│   ├── dashboard/
│   │   ├── dashboard_model.dart
│   │   └── dashboard_model.dart
│   ├── monthly_archive/
│   │   ├── monthly_archive_model.dart
│   │   └── monthly_archive_widget.dart
│   ├── minutes_list/
│   │   ├── minutes_list_model.dart
│   │   └── minutes_list_widget.dart
│   ├── note_detail/
│   │   ├── note_detail_model.dart
│   │   └── note_detail_widget.dart
│   └── version_history/
│       ├── version_history_model.dart
│       └── version_history_widget.dart
├── components/
│   ├── note_actions_sheet/
│   │   ├── note_actions_sheet_model.dart
│   │   └── note_actions_sheet_widget.dart
│   └── note_card/
│       ├── note_card_model.dart
│       └── note_card_widget.dart
├── INSTRUCTIONS.md                     ← This file
└── (original UI design PNGs)
```

---

## Tips for Beginners

1. **Don't panic about the code files** — They're reference material. You can build everything using FlutterFlow's visual drag-and-drop builder.
2. **Use the widget tree** — The Structure sections above show you exactly what widget goes inside what.
3. **Colors are key** — Get the theme colors right first, and everything will look consistent.
4. **Test often** — Use FlutterFlow's preview after building each page to catch issues early.
5. **Background images** — For Sign In and Forgot Password, upload a dark image (pen/notebook aesthetic) to FlutterFlow's assets and use it as a Container background.

---

## Need Help?

- **FlutterFlow docs:** [docs.flutterflow.io](https://docs.flutterflow.io)
- **FlutterFlow community:** [community.flutterflow.io](https://community.flutterflow.io)
- **YouTube tutorials:** Search "FlutterFlow beginner tutorial"
