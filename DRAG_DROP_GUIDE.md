# App 1: Vibe Notes — FlutterFlow Drag & Drop Build Guide

## FlutterFlow Panel Reference (Based on Actual UI)

When you select any widget, the **right panel** shows its properties. Here's what you'll see:

### On a Container:
| Field Name | Where | What To Do |
|-----------|-------|------------|
| **Padding** | Right panel → T, B, L, R boxes | Click the box next to each letter and type a number |
| **Width / Height** | Container Properties section | Type a PX value OR click the **∞** button for full width/height |
| **Fill Color** | Container Properties | Click the color swatch to set background color |
| **Border Color** | Container Properties | Separate from Fill Color |
| **Border Radius** | Container Properties | 4 corner boxes with a visual preview diagram |
| **Border Width** | Container Properties | Thickness of the border line |
| **Elevation** | Container Properties | Drop shadow depth |
| **Box Shadow** | Container Properties (collapsed) | Click to expand and configure custom shadow |

### On a Column or Row:
| Field Name | Where | What To Do |
|-----------|-------|------------|
| **Padding** | Right panel → T, B, L, R boxes | Same as Container |
| **Main Axis Size** | Column/Row Properties | Two icons: Min (shrink) or **Max** (fill space) |
| **Main Axis Alignment** | Column/Row Properties | Row of 6 icons: Start, Center, End, SpaceBetween, SpaceAround, SpaceEvenly |
| **Scrollable** | Column/Row Properties | Toggle on to make content scrollable |
| **Items Spacing** | Column/Row Properties | Space between children |

### On any widget:
| Field Name | Where | What To Do |
|-----------|-------|------------|
| **Actions** | ▶ tab (top of right panel) | Set On Tap, On Load actions |
| **Opacity** | Visibility section | Drag slider or type value (0 to 1) |
| **Expansion** | Below Visibility | Controls Flex/Expanded behavior |

---

## Project Setup

1. Go to **app.flutterflow.io** → **Create New** → **Blank App**
2. Name: **Vibe Notes**
3. Platform: **Mobile** (Android + iOS)

### Theme Setup
1. Click the **Theme Settings** icon (paint palette) in the left sidebar
2. **Colors**:
   - Primary: `#1565C0` (Blue)
   - Secondary: `#0D47A1` (Dark Blue)
   - Tertiary: `#42A5F5` (Light Blue)
   - Primary Text: `#FFFFFF` (White)
   - Secondary Text: `#9E9E9E` (Grey)
   - Primary Background: `#1A1A1A` (Near Black)
   - Secondary Background: `#FFFFFF` (White)
3. **Typography**: Set all fonts to **Inter** or **Readex Pro**

---

## SCREENS OVERVIEW

| # | Page Name | What It Shows |
|---|-----------|---------------|
| 1 | SignIn | Login form on dark background |
| 2 | ForgotPassword | Email reset form |
| 3 | NotesHome | Empty notes list with search bar (dark) |
| 4 | Dashboard | Greeting + category cards + review list |
| 5 | MonthsGrid | Grid of month cards |
| 6 | NotesList | Two-column grid of note cards |
| 7 | NoteDetail | Full note view with content |
| 8 | VersionHistory | List of version entries |

---

## PAGE 1: SignIn

### Layout: Stack with dark image background + white form card at bottom

1. **Create Page**: Click `+` next to Pages → **Blank Page** → Name: `SignIn` → Set as **Initial Route** ✅

2. **Select the Scaffold** (root widget in widget tree) → Fill Color: `#2C2C2C`

3. **Add a Stack** from the widget panel (left side, search "Stack")

4. **Inside Stack → Add an Image**
   - Source: Upload any dark image (search Unsplash for "dark desk pen")
   - Width: click **∞** button, Height: click **∞** button
   - Fit: `Cover`
   - Opacity (Visibility section): `0.6`

5. **Inside Stack → Add a Column**
   - **Column Properties**:
     - Main Axis Size: click the **Max** icon (second icon — outward arrows)
     - Main Axis Alignment: click the **End** icon (pushes children to bottom)

6. **Inside that Column → Add a Container** (this is the white card)
   - **Container Properties**:
     - Width: click **∞** button
     - Fill Color: `#FFFFFF`
     - Border Radius: Top-Left = `24`, Top-Right = `24`, Bottom-Left = `0`, Bottom-Right = `0`
   - **Padding** section (above Container Properties):
     - T = `24`, B = `24`, L = `24`, R = `24`

7. **Inside the white Container → Add a Column**

8. **Inside that Column → Add Text widget**: Type `Sign in`
   - Font Size: `28`, Weight: `Bold`, Color: `#1565C0`
   - Padding: B = `24`

9. **Add Text**: `Email or phone number`
   - Font Size: `14`, Color: `#424242`
   - Padding: B = `8`

10. **Add a TextField widget**
    - Border Type: `Outline`
    - Border Color: `#E0E0E0`, Border Radius: `8`
    - Padding: B = `16`

11. **Add a Row** (for "Password" label + "Hide" toggle)
    - **Row Properties** → Main Axis Alignment: **SpaceBetween** icon (4th icon)
    - Inside Row → Add Text: `Password` — Size `14`, Color `#424242`
    - Inside Row → Add another Row:
      - Add Icon: `visibility_off`, Color `#424242`, Size `18`
      - Add Text: `Hide`, Size `14`, Color `#424242`
    - Padding: B = `8`

12. **Add a TextField**
    - Toggle on **Obscure Text** (password mode)
    - Border: Outline, Color `#E0E0E0`, Radius `8`
    - Padding: B = `24`

13. **Add a Button**: Text = `Sign in`
    - Width: click **∞**, Height: `50`
    - Fill Color: `#0D47A1` (or use **Gradient** section → Left `#0D47A1`, Right `#42A5F5`)
    - Text Color: `#FFFFFF`, Font Size: `16`, Weight: `600`
    - Border Radius: `25` (pill shape)
    - **Actions tab** (▶ icon at top of right panel) → On Tap → **Navigate To** → `Dashboard`
    - Padding: B = `16`

14. **Add a Row** (Remember me + Forgot Password)
    - **Row Properties** → Main Axis Alignment: **SpaceBetween**
    - Inside Row:
      - Add a Row → Add Checkbox (checked, blue) + Text `Remember me` (Size `14`)
      - Add Text: `Forgot Password?` (Size `14`, Color `#424242`)
        - **Actions tab** → On Tap → **Navigate To** → `ForgotPassword`
    - Padding: B = `20`

15. **Add a Row** (bottom link)
    - Text `Don't have an account? ` (Color `#424242`)
    - Text `Contact Administrator` (Color `#1565C0`, underline)

---

## PAGE 2: ForgotPassword

### Layout: Same dark background + white card at bottom

1. **Create Page**: `ForgotPassword`

2. **Build the same Stack + Image + Column(End) + white Container** structure as SignIn (copy steps 2-7)

3. **Inside the white Container's Column**:

4. **Add a Row** (Back button):
   - Icon `arrow_back` (Size `20`) + Text `Back` (Size `14`)
   - **Actions tab** → On Tap → **Navigate Back**
   - Padding: B = `20`

5. **Add Text**: `Forgot Password`
   - Size: `26`, Bold, Color: `#1565C0`
   - Padding: B = `12`

6. **Add Text**: `A password reset link will be sent to your email.`
   - Size: `14`, Color: `#757575`
   - Padding: B = `20`

7. **Add TextField**
   - Hint Text: `Enter your email address`
   - Border: Outline, `#E0E0E0`, Radius `8`
   - Padding: B = `24`

8. **Add Button**: `Submit`
   - Width: click **∞**, Height: `50`
   - Fill Color: `#0D47A1` (or Gradient `#0D47A1` → `#42A5F5`)
   - Text: White, Bold, Border Radius: `25`
   - **Actions tab** → On Tap → **Navigate Back**

---

## PAGE 3: NotesHome (Empty Dark State)

### Layout: Dark screen with "Notes" title + search bar

1. **Create Page**: `NotesHome`
2. **Scaffold** → Fill Color: `#1A1A1A`

3. **Add Column** → Padding: T = `20`, L = `16`, R = `16`

4. **Add Row** (header)
   - **Row Properties** → Main Axis Alignment: **SpaceBetween**
   - Child 1: Text `Notes` — Size `24`, Bold, Color `#FFFFFF`
   - Child 2: Container (circular avatar frame)
     - Width: `44`, Height: `44`, Border Radius: `22`
     - Add an Image widget inside, Fit: `Cover`
   - Padding: B = `16`

5. **Add Container** (search bar)
   - Width: click **∞**, Height: `48`
   - Fill Color: `#3A3A3A`
   - Border Radius: `24` (pill shape)
   - Padding: L = `16`
   - Inside → Add a Row:
     - Icon `search`, Color `#9E9E9E`, Size `24`
     - Text `Search notes...`, Color `#9E9E9E`, Size `14`

---

## PAGE 4: Dashboard

### Layout: Greeting bar + category cards + note list

1. **Create Page**: `Dashboard`
2. **Scaffold** → Fill Color: `#FFFFFF`

3. **Add Column** → Padding: T = `20`, B = `20`, L = `20`, R = `20`
   - **Column Properties** → Scrollable: **On** (click the second toggle icon)

4. **GREETING BAR — Add Row**
   - Child 1: **Container** (pill shape)
     - Fill Color: `#1565C0`, Border Radius: `28`
     - Padding: T = `6`, B = `6`, L = `6`, R = `16`
     - Inside → Add Row:
       - Container: Width `44`, Height `44`, Border Radius `22` → put Image inside
       - Add Column inside the Row (next to avatar):
         - Text `Hi, Good Day` — White, Size `12`
         - Text `Akinola` — White, Bold, Size `16`
   - Add a **Spacer** widget (search "Spacer" in widget panel)
   - Next child: Container — Width `40`, Height `40`, Fill Color `#EEEEEE`, Border Radius `20` → Icon `search` inside
   - Next child: Container — Width `40`, Height `40`, Fill Color `#EEEEEE`, Border Radius `20` → Icon `filter_list` inside
   - Padding: B = `20`

5. **CATEGORY CARDS — Add Row**
   - Items Spacing: `12`
   
   **Card 1 (Drafts):**
   - Add Container → Right-click it in widget tree → **Wrap in → Expanded**
   - Container: Height = `120`, Fill Color = `#1565C0`, Border Radius = `16`
   - Padding: T = `16`, B = `16`, L = `16`, R = `16`
   - Inside → Add Column:
     - **Column Properties** → Cross Axis Alignment: **Start**
     - Add Icon: `description` — White, Size `32`
     - Add **Spacer**
     - Add Text: `Drafts` — White, Bold, Size `16`
     - Add Text: `2 notes` — Color `#FFFFFFB3`, Size `13`
   
   **Card 2 (Minutes):** Same structure, change texts to `Minutes` / `10 notes`
   - Padding below Row: B = `24`

6. **"TO BE REVIEWED" HEADER — Add Row**
   - Main Axis Alignment: **SpaceBetween**
   - Text `To be Reviewed` — Black, Bold, Size `20`
   - Text `See All` — Color `#9E9E9E`, Size `14`
     - **Actions tab** → On Tap → **Navigate To** → `NotesList`
   - Padding: B = `12`

7. **NOTE CARDS — Add a ListView** (search "ListView" in widget panel)

8. **Inside ListView → Add a Container** (first note card):
   - Width: click **∞**
   - Fill Color: `#FFFFFF`
   - Border Width: `1`, Border Color: `#E0E0E0`
   - Border Radius: `12`
   - Padding: T = `16`, B = `16`, L = `16`, R = `16`
   - **Actions tab** → On Tap → **Navigate To** → `NoteDetail`

9. **Inside the note card Container → Add Column**:
   - Add Row:
     - Text `Meeting #3 Agenda` (Bold, `16`)
     - **Spacer**
     - Container: Width `10`, Height `10`, Fill Color `#E53935`, Border Radius `5` (red dot)
   - Add Divider widget (Color `#E0E0E0`)
   - Add Text: `Outline the agenda for the team meeting: discuss project updates, brainstorm new ideas, and assign action items.` — Color `#757575`, Size `13`
   - Add Text: `12/09/2024` — Color `#9E9E9E`, Size `12`

   Duplicate this Container to create a second note card.

---

## PAGE 5: MonthsGrid

### Layout: Back header + grid of blue month cards

1. **Create Page**: `MonthsGrid`
2. **Scaffold** → Fill Color: `#FFFFFF`

3. **Add Column** → Padding: T = `20`, B = `20`, L = `20`, R = `20`

4. **Add Row** (header)
   - Child 1: Row → Icon `arrow_back` (Size `20`) + Text `Back` (Size `14`)
     - **Actions tab** → On Tap → **Navigate Back**
   - **Spacer**
   - Child 2: Container — Width `44`, Height `44`, Border Radius `22` → Image inside
   - Padding: B = `20`

5. **Add a GridView** (search "GridView" in widget panel)
   - Cross Axis Count: `2`
   - Cross Axis Spacing: `12`, Main Axis Spacing: `12`
   - Child Aspect Ratio: `1.7`

6. **Inside GridView → Add 9 Containers** (one per month):
   - Fill Color: `#1565C0`, Border Radius: `16`
   - Padding: T = `16`, B = `16`, L = `16`, R = `16`
   - Inside each → Column:
     - **Column Properties**: Cross Axis Alignment: **Start**, Main Axis Alignment: **Center**
     - Text: `Jan 2024` — White, Bold, Size `16`
     - Text: `4 notes` — Color `#FFFFFFB3`, Size `13`

   Months: Jan(4), Feb(7), Mar(4), Apr(7), May(4), June(7), July(4), Aug(7), Sep(7)

---

## PAGE 6: NotesList

### Layout: Title + 2-column grid of white note cards

1. **Create Page**: `NotesList`
2. **Scaffold** → Fill Color: `#FFFFFF`

3. **Add Column** → Padding: T = `20`, B = `20`, L = `20`, R = `20`

4. **Add Row** (same header as MonthsGrid — Back + avatar)
   - Padding: B = `16`

5. **Add Text**: `Minutes` — Size `24`, Bold, Black
   - Padding: B = `16`

6. **Add GridView** → Cross Axis Count: `2`, Spacing: `12`

7. **Inside GridView → Add Containers** (note cards):
   - Fill Color: `#FFFFFF`
   - Border Width: `1`, Border Color: `#E0E0E0`
   - Border Radius: `12`
   - Padding: T = `14`, B = `14`, L = `14`, R = `14`
   - **Actions tab** → On Tap → **Navigate To** → `NoteDetail`
   - Inside each → Column (Cross Axis: Start):
     - Text `Meeting #3 Agenda` — Bold, Size `14`
     - Divider — Color `#E0E0E0`
     - Text (description) — Size `12`, Color `#757575`, Max Lines: `4`
     - Text `12/09/2024` — Size `11`, Color `#9E9E9E`

   Create 6-8 cards.

---

## PAGE 7: NoteDetail

### Layout: Back + title + long text + floating button with bottom sheet

1. **Create Page**: `NoteDetail`
2. **Scaffold** → Fill Color: `#FFFFFF`

3. **Add Column** → Padding: T = `20`, B = `20`, L = `20`, R = `20`
   - **Column Properties** → Scrollable: **On**

4. **Add Row** (back):
   - Icon `arrow_back` + Text `Back`
   - **Actions tab** → On Tap → **Navigate Back**
   - Padding: B = `20`

5. **Add Text**: `Meeting #1 Agenda` — Size `24`, Bold
   - Padding: B = `16`

6. **Add Text** (first paragraph):
   - `My journey to South Korea began in the bustling capital city of Seoul. The vibrant streets of Myeongdong welcomed me with their energetic atmosphere and endless shopping opportunities. I couldn't resist indulging in some delicious street food, savoring the flavors of spicy tteokbokki and crispy fried chicken.`
   - Size `14`, Color `#424242`
   - Padding: B = `16`

7. **Add Divider**: Color `#E0E0E0`
   - Padding: B = `16`

8. **Add Text** (second long paragraph continuing the note)
   - Size `14`, Color `#424242`

9. **Add Text** at bottom: `Last edited on 19/3/2024 (Ver. 2)` — Size `12`, Color `#9E9E9E`

10. **Add Floating Action Button** on the Scaffold:
    - Select the **Scaffold** → look for Floating Action Button option
    - Fill Color: `#42A5F5`
    - Icon: `more_horiz`, Color White
    - **Actions tab** → On Tap → **Bottom Sheet** → Show → `NoteActions` component

### Create NoteActions Component:

1. Left sidebar → `+` next to **Components** → Name: `NoteActions`
2. Add Container: Fill Color `#FFFFFF`, Border Radius: Top-Left `16`, Top-Right `16`
   - Padding: T = `20`, B = `20`, L = `20`, R = `20`
3. Inside → Column:
   - Align (right) → Icon `close` (Size `24`, Color `#424242`)
     - **Actions tab** → On Tap → **Close Bottom Sheet**
   - Padding: B = `16`
   - Row: Icon `check_circle_outline` (`22`, `#424242`) + Text `Mark as Approved` (`16`)
   - Padding: B = `16`
   - Row: Icon `history` (`22`, `#424242`) + Text `View Version History` (`16`) + **Spacer** + Icon `chevron_right`
     - **Actions tab** → On Tap → **Navigate To** → `VersionHistory`

---

## PAGE 8: VersionHistory

### Layout: Back button + list of version entries with clock icons

1. **Create Page**: `VersionHistory`
2. **Scaffold** → Fill Color: `#FFFFFF`

3. **Add Column** → Padding: T = `20`, B = `20`, L = `20`, R = `20`

4. **Add Row** (back):
   - Icon `arrow_back` + Text `Back`
   - **Actions tab** → On Tap → **Navigate Back**
   - Padding: B = `24`

5. **CURRENT VERSION — Add Row**:
   - Child 1: Container
     - Width `40`, Height `40`, Border Radius `20`
     - Border Width: `2`, Border Color: `#1565C0`
     - Inside: Icon `access_time`, Color `#1565C0`, Size `20`
   - Child 2 (add Padding L = `12`): Column:
     - Text `Current Version` — Bold, Size `16`
     - Text `10:22pm, Sep 1` — Color `#757575`, Size `13`
   - Padding: B = `16`

6. **Add Divider**: Color `#E0E0E0`
   - Padding: B = `16`

7. **OLDER VERSIONS** — Repeat the Row structure for each:
   - Same layout but Border Color: `#BDBDBD`, Icon Color: `#BDBDBD`
   - Version 3: `02:12am, Aug 31`
   - Version 2: `05:12pm, Aug 28`
   - Version 1: `12:12pm, Aug 26`
   - Padding: B = `16` between each

---

## Navigation Map

```
SignIn ──→ Dashboard
  │           ├──→ NoteDetail ──→ FAB → NoteActions (bottom sheet)
  │           │                           ├──→ Mark as Approved
  │           │                           └──→ VersionHistory
  │           ├──→ NotesList ──→ NoteDetail
  │           └──→ MonthsGrid
  └──→ ForgotPassword ──→ (Navigate Back to SignIn)
```

---

## Checklist

- [ ] SignIn page with gradient button
- [ ] ForgotPassword page
- [ ] NotesHome (dark empty state)
- [ ] Dashboard with greeting pill + category cards + note list
- [ ] MonthsGrid with blue month cards
- [ ] NotesList with 2-column grid
- [ ] NoteDetail with FAB + bottom sheet component
- [ ] VersionHistory with timeline entries
- [ ] All navigation actions connected via Actions tab (▶)
- [ ] Theme colors set
