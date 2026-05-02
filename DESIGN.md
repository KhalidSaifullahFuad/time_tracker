# Time Tracker App — Design Document

## Overview

**Time Tracker** is a mobile productivity app for logging and visualizing work hours across projects. It features a clean, minimal aesthetic with dark/light mode support, a lavender accent palette, and a focus on effortless time entry and activity review.

---

## Brand Identity

### App Name & Logo

- **Name:** Time Tracker
- **Logo:** Clockface icon integrated into wordmark
- **Tagline:** _Track time. Own your work._

### Font Family

- **Primary:** Momcake (display, headings, logo)
- **Secondary:** System sans-serif (SF Pro / Inter) for body and UI labels

### Color Palette

| Role               | Name            | Hex       | Usage                          |
| ------------------ | --------------- | --------- | ------------------------------ |
| Background (light) | White           | `#FFFFFF` | Main background, cards         |
| Surface            | Soft Lavender   | `#DCCFFF` | Secondary surfaces, borders    |
| Accent             | Medium Lavender | `#E3D9FF` | Tag pills, highlights, splash  |
| Dark Background    | Jet Black       | `#202020` | Dark mode, buttons, active tab |
| Text / Icon        | Off-Black       | `#1A1A1A` | Primary text, icons            |
| Chart Accent       | Coral Salmon    | `#FF8A7A` | Charts, data visualization     |

---

## App Screens

### 1. Splash / Splash Logo Screen

- Centered **"Time Tracker"** wordmark in Momcake bold
- Lavender background (`#E3D9FF`)
- Subtle clock icon embedded in the "T"
- App version and studio credit at bottom: _parsoftware group × CG&Biz_

---

### 2. Sign In Screen

**Header:**

- Headline: `Let's sign you in`
- Subtext: `Welcome back. You've been missed!`

**Form Fields:**

- User Name (outlined input, rounded corners, light lavender fill)
- Password (outlined input with show/hide toggle)

**Actions:**

- Primary CTA: `Login` — full-width black rounded button
- Secondary: `Not a member? Register Now` — inline text link

**Layout notes:**

- White card on soft lavender background
- Generous vertical spacing between fields
- No border radius on the card itself — full-bleed layout

---

### 3. Welcome / Profile Screen

**Header:**

- Circular avatar (top-right, with profile photo)
- Headline: `Welcome, [Name]!`
- Subtext: Personalized greeting

**Menu Items (list with icons):**

- Account Settings (person icon)
- Projects (folder icon)
- Tags Management (tag icon)
- Change Password (lock icon)
- Log Out (exit icon, in red/warning color)

**Design notes:**

- White card on lavender background
- Menu items have left-aligned icons with text labels
- Consistent 16px vertical spacing between items

**Bottom Navigation:**

- Home | Dashboard | Timer (center FAB)
- Profile accessible via avatar

---

### 4. Task List / Home Screen

**Header bar:**

- Month/Year label (e.g. _January 2023_) in top-left
- Calendar strip: horizontal week row with day numbers
- Selected day in black pill/circle
- Today indicator in accent lavender

**Task Cards (each card includes):**

- Task title (bold, 16px, e.g. "Prototyping New Landing")
- Tags: pill badges in soft lavender (e.g. _Interface_, _Digital_, _Health Club_)
- Client/Project name (smaller text, gray)
- Time range (e.g. `13:16 – 13:50` or `08:10`)
- Duration badge (e.g. "01:34")
- Overflow menu `•••` (top-right)
- Play/action button (black circle, bottom-right)

**Layout:**

- Vertical scrolling list
- 12px spacing between cards
- Cards have rounded corners (16px radius)
- White background with subtle shadow

**Bottom Navigation:**

- Home (active) | Analytics | Timer (center FAB, black circle with timer icon)

---

### 5. Active Timer Screen (Dark Mode)

**Background:** Jet Black (`#202020`)

**Header (top bar):**

- Clock icon (top-left, in lavender accent)
- Date display (top-right, e.g. "January 7")

**Task Card (dark surface):**

- Task name: bold white heading (e.g. "Prototyping New Landing")
- Edit icon (top-right)
- Tag pills: lavender background with dark text
- Client name: smaller text in gray (e.g. "Health Club")

**Description block:**

- Short project description text in muted gray
- Multi-line support

**Timer display:**

- Left: Clock-in time (e.g. "08:10")
- Right: Clock-out time (e.g. "10:34")
- Center: Elapsed duration bar with lavender fill, fully rounded ends
- Progress indicator shows time visually

**Controls:**

- Large centered play/pause button — black pill/circle with white icon
- Positioned below timer display

---

### 6. Work Hours Chart Screen

**Header:**

- Title: `Work Hours`
- Date range label (e.g. _23/09/23 – 23/01/12_)

**Chart:**

- Dot/scatter chart by day of week
- X-axis: Mon – Sat
- Y-axis: Hour values
- Accent dots in coral/salmon (`#FF8A7A`) and lavender

**Monthly Activities Section:**

- Year label: `2023`
- Horizontal bar chart by month
- Bars in coral and lavender
- X-axis: 0 → 25+ hours
- Y-axis: Month abbreviations (Feb → Jul)

**Bottom Navigation:**

- Home | Activities (active) | Timer

---

### 7. Calendar View

**Header:**

- Full calendar grid (Mon–Sun, 5 rows)
- Selected date in black circle
- Muted past/future dates

**Task list below calendar:**

- Same card pattern as Home Screen
- Scrollable list filtered to selected date

---

## Component Library

### Icons

- **Style:** Outlined, minimalist style
- **Weight:** 2px stroke
- **Size:** 20px × 20px for UI icons, 24px × 24px for navigation
- **Common icons:**
  - Clock/Timer (home indicator, active timer)
  - Calendar (date selector)
  - Play/Pause (timer controls)
  - Person (profile, account)
  - Lock (password, security)
  - Folder (projects)
  - Tag (tag management)
  - Exit/Logout
  - Menu (overflow `•••`)
  - Edit (pencil icon)

### Buttons

| Type      | Style                                       |
| --------- | ------------------------------------------- |
| Primary   | Black, full-width, 14px radius, white label |
| Secondary | Lavender fill, black label                  |
| FAB       | Black circle, centered, shadow              |
| Text Link | No background, underline on press           |

### Input Fields

- Height: 48px
- Border: 1px solid `#DCCFFF`
- Fill: `#F5F2FF`
- Radius: 10px
- Focus border: `#202020`

### Tag Pills

- Height: 24px
- Padding: 6px 12px
- Radius: 100px (fully rounded)
- Fill: `#E3D9FF`
- Text: 11px, medium weight

### Cards

- Background: `#FFFFFF`
- Border radius: 16px
- Shadow: `0 2px 12px rgba(0,0,0,0.06)`
- Padding: 16px

### Bottom Navigation

- 3-tab layout: Home | Analytics/Charts | Timer (center FAB)
- Height: 64px
- Active tab: black icon + label
- Inactive tab: gray icon + label
- FAB center tab: 56px diameter, filled black circle, elevated with shadow
- Background: white with subtle top border

### Typography Scale

| Element            | Size | Weight | Usage                      |
| ------------------ | ---- | ------ | -------------------------- |
| Screen Title       | 28px | Bold   | Main headings              |
| Task Title         | 16px | Bold   | Card headings              |
| Body Text          | 14px | Medium | Descriptions, labels       |
| Small Text         | 12px | Medium | Timestamps, metadata       |
| Tag Text           | 11px | Medium | Pill badges                |
| Button Text        | 14px | Bold   | CTA buttons                |
| Navigation Labels  | 11px | Medium | Bottom nav labels          |

---

## Navigation Flow

```
Splash
  └─► Sign In ──► Register
        └─► Home (Task List)
              ├─► Task Detail / Active Timer (Dark)
              ├─► Calendar View
              ├─► Work Hours & Analytics
              └─► Profile / Settings
                    ├─► Account Settings
                    ├─► Projects
                    ├─► Tags Management
                    └─► Change Password
```

---

## Interaction & Behavior

### Transitions

- Screen transitions: slide left/right (300ms ease)
- Modal/dialog: fade + scale up (200ms ease)
- Button press: subtle scale down (0.95) with shadow reduction
- Timer start: smooth animation of progress bar filling

### States

**Buttons:**
- Default: full opacity
- Hover/focus: slight scale (1.02)
- Pressed: scale down (0.98), reduced shadow
- Disabled: 40% opacity, no interaction

**Task Cards:**
- Default: white background, subtle shadow
- Hover: slightly elevated shadow
- Active (timer running): lavender left border accent (4px)
- Completed: reduced opacity (60%)

**Input Fields:**
- Default: light lavender fill, soft border
- Focus: black border, white fill
- Error: red border, light red fill
- Filled: maintains focus style with checkmark

## Design Principles

1. **Minimal friction** — one-tap timer start from any screen
2. **Calm palette** — lavender and white reduce cognitive load during focused work
3. **Dark mode for focus** — the active timer screen uses dark mode to signal "in session"
4. **Data at a glance** — charts are simplified and always visible without drilling
5. **Consistent spacing** — 8px base grid throughout
6. **Clear hierarchy** — bold headings, medium body text, muted metadata
7. **Touch-friendly** — minimum tap target 44px × 44px
8. **Progressive disclosure** — show only essential info, details on demand

---

## Responsive Design

### Mobile First (Primary Target)

- Design optimized for iOS and Android
- Screen sizes: 375px – 428px width
- Portrait orientation primary
- Landscape: maintains vertical scrolling

### Padding & Margins

- Screen edge padding: 16px
- Card internal padding: 16px
- Section spacing: 24px
- Component spacing: 12px
- Element spacing: 8px

### Safe Areas

- iOS: respect safe area insets (notch, home indicator)
- Android: handle gesture navigation areas
- Bottom nav: 16px bottom padding on devices with home indicators

## Accessibility

### Color Contrast

- Text/background: minimum 4.5:1 ratio (WCAG AA)
- Large text (18px+): minimum 3:1 ratio
- Interactive elements: clearly distinguishable states

### Screen Reader Support

- All icons have text labels
- Form fields have proper labels
- Navigation landmarks properly labeled
- Timer states announced on change

### Touch Targets

- Minimum size: 44px × 44px
- Spacing between tappable elements: 8px minimum
- FAB button: 56px diameter (easy thumb reach)

### Motion

- Respect reduced motion preference
- Disable animations when requested
- Maintain functionality without animation

## Tools & Assets

| Tool              | Purpose                        |
| ----------------- | ------------------------------ |
| Figma             | Component design & prototyping |
| Adobe Illustrator | Logo & icon refinement         |
| Momcake Font      | Display typography             |
| SF Pro / Inter    | UI body text                   |
| Flutter           | Cross-platform development     |

---

_Document version 1.1 — May 2026
Updated with detailed component specs and interaction patterns_
