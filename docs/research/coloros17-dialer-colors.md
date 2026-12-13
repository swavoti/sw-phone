# ColorOS 17 dialer and call screen: colors

Pulled from the OnePlus ColorOS 17 system APKs: `com.android.contacts` 17.20.80 (the dialer: keypad, Calls, Contacts; it holds the DIALER role) and `com.android.incallui` 17.6.10 (the call screen). Method: `aapt2 dump resources` (every color with its light and `night` values), `aapt2 dump xmltree` on every layout, drawable and selector (which view attribute uses which color), and `dexdump` (which class loads which `R.color`, plus hard-coded `"#hex"` strings).

Colors are `#AARRGGBB`. In ColorOS, alpha is the main design tool: nearly all text and fills are black or white at a fixed opacity.

## 1. The COUI palette (both apps)

Both apps build almost every screen from COUI theme attributes (`?attr/couiColor…`), not fixed colors. The dialer alone has about 200 `colorOnSurface`/`couiColorLabel*` references in its XML. The values below come from `Theme.COUI` (light) and `Theme.COUI.Dark` (the call screen's own dark theme).

### Text ("label") opacity ladder

| Token | Light | Dark | Used for |
|---|---|---|---|
| `couiColorLabelPrimary` / `PrimaryNeutral` | `#E6000000` (90%) | `#E6FFFFFF` | titles, names, list primary text, keypad digits |
| `couiColorLabelPrimaryVariant` | `#B8000000` (72%) | `#B8FFFFFF` | toolbar/bottom-nav item titles |
| `couiColorLabelSecondary` / `SecondNeutral` | `#8A000000` (54%) | `#8AFFFFFF` | subtitles, numbers, timestamps, keypad letters, call-screen button labels |
| `couiColorLabelSecondaryVariant` | `#66000000` (40%) | `#66FFFFFF` | call-details icons |
| `couiColorLabelTertiary` / `DisabledNeutral` / `HintNeutral` | `#42000000` (26%) | `#4DFFFFFF` (30%) | hints, disabled text and icons |
| `couiColorLabelQuaternary` | `#14000000` (8%) | `#26FFFFFF` (15%) | faint glyphs, placeholder icons |
| `couiColorLabelOnColor` | `#FFFFFFFF` | `#FFFFFFFF` | text on green, red or blue fills |

### Surfaces

| Token | Light | Dark | Used for |
|---|---|---|---|
| `couiColorBackground` | `#FFFFFF` | `#000000` | plain page background |
| `couiColorBackgroundWithCard` | `#F0F1F2` | `#000000` | page behind grouped cards (Settings-style pages); also the nav bar color |
| `couiColorCard` / `CardBackground` | `#FFFFFF` | `#1AFFFFFF` (10% white) | grouped cards, list cards |
| `couiColorCardPressed` | `#E6E6E6` | `#33FFFFFF` | pressed card |
| `couiColorBackgroundElevated` / `Surface` | `#FFFFFF` | `#1E1E1E` | dialogs, bottom sheets, panels |
| `couiColorBackgroundTop` / `SurfaceTop` | `#FFFFFF` | `#333333` | snackbars, top-most popups |
| `couiColorBar` / `BottomBar` | `#FAFAFA` | `#1E1E1E` | toolbars and bottom bars when blur is off |
| `couiColorFillSolid` / `ContainerSolid` | `#EBEBEB` | `#262626` | solid toolbar fallback, solid chips |
| `couiColorContainer4/8/12/16` | `#0A/14/1F/29000000` | `#1A/1A/33/40FFFFFF` | tinted fills: chips, secondary buttons, steppers |
| `couiColorFillThin` | `#0A000000` | `#14FFFFFF` | top-tips background |
| `couiColorDivider` | `#1F000000` | `#33FFFFFF` | list dividers, nav-bar top line |
| `couiColorMask` | `#33000000` | `#99000000` | scrim behind dialogs and sheets |
| `couiColorControls` | `#29000000` | `#40FFFFFF` | switch track (off), sheet drag handle |

### Interaction states

| Token | Light | Dark |
|---|---|---|
| `couiColorPressBackground` | `#14000000` | `#26FFFFFF` |
| `couiColorPress` | `#1F000000` | `#33FFFFFF` |
| `couiColorHover` | `#14000000` | `#26FFFFFF` |
| `couiColorRipplePressBackground` | `#99B4B4B4` | `#3D3D3D` |
| `couiColorFocus` | `#1F0080FF` | `#331A8CFF` |
| `couiColorFocusOutline` | `#660080FF` | `#665C9DFF` |

### Accent and semantic colors

| Token | Light | Dark | Used for |
|---|---|---|---|
| `couiColorPrimary` / `ContainerTheme` / `LabelTheme` / `Tips` | `#0080FF` | `#1A8CFF` | default accent: switches, links, selected tab, primary buttons |
| `couiColorPrimaryText` / `PrimaryTextOnPopup` | `#0080FF` | `#5C9DFF` | accent text (lighter in dark for contrast) |
| `couiColorSecondary` / `ContainerThemeHalftone` | `#260080FF` | `#401A8CFF` | accent tint behind selected items |
| `couiColorDisable` | `#4D0080FF` | `#4D1A8CFF` | disabled accent button |
| `couiColorGreen` / `Success` | `#00BD13` | `#24B232` | **call green**: answer, call button |
| `couiColorRed` | `#EB3B2F` | `#EB493D` | **decline/hang-up red** |
| `couiColorError` | `#DB382C` | `#FF6C61` | errors, missed calls, delete |
| `couiColorOrange` | `#FF7700` | `#F08222` | spam/marked numbers, warnings |
| `couiColorYellow` | `#FFB200` | `#E5A100` | |
| `couiColorBlue` | `#0080FF` | `#1A8CFF` | |
| `couiColorAzure` | `#00A1FF` | `#209DE5` | |
| `couiColorCyan` | `#1DBACC` | `#25A9B8` | |
| `couiColorMint` | `#00CC88` | `#1AB883` | |
| `couiColorPurple` | `#A723FF` | `#AC33FF` | |
| `couiColorViolet` | `#5A47FF` | `#7161FF` | |

Each hue also has a `…Variant` (a muted version, for example green variant `#4BBD57`/`#43A84E`) and a `couiColorContainer<Hue>` pastel (light) or dark-tint (dark) fill, for example green `#BADECA`/`#353E36` and red `#EEDADC`/`#3A3030`. These are used for avatar or tag backgrounds.

### User accent themes

ColorOS lets the user pick a system accent. Each choice is a `COUIOverlay.Theme.<Hue>.<Default|First…Fifth>` style that swaps `couiColorPrimary`, `ContainerTheme`, `LabelTheme`, `PrimaryText`, `Secondary` (15% light / 25-30% dark), `Disable` (30%), `Focus` (12%) and `FocusOutline` (40%) together. Main values (light / dark):

- Blue: Default `#006AFF`/`#1875F5`, First `#36D9D9`/`#00BFC0`, Second `#437BD6`/`#578ADA`, Third `#2167FD`/`#4D8EFF`, Fourth `#828EA6`/`#929CAF`, Fifth `#00BD13`/`#24B232`
- Green: First `#2BD982`/`#00C570`, Second `#59865E`, Third `#4FCB14`/`#1EA800`, Fourth `#8F9974`, Fifth `#2D40E9`/`#4C65FF`
- Orange: Default `#FB7C46`/`#FE7C48`, First `#FF7733`/`#ED6825`, Second `#AF6533`, Third `#FF661A`, Fourth `#99725C`, Fifth `#FB6A35`/`#FE7848`
- Red: Default `#DF3F3A`/`#ED413B`, First `#F23D5B`, Second `#B85B57`, Third `#E5006E`/`#DE2B70`, Fourth `#9A706C`, Fifth `#E32E27`/`#EA3939`
- Single: First `#FF6436`, Second `#FFCB1B`, Fourth `#66B92C`, Fifth `#4696B4`, Sixth `#CD2638`, Seventh `#007AFF`, Eighth `#7E70FF`, Ninth `#C35570`

The plain library default (`Theme.COUI`) is `#0080FF`. A device-level "R patch" uses `#347CFF`.

### Frosted-glass materials (`COUIMaterialBlurEffect`)

These are hard-coded in the COUI library. Each material has two blend colors (in constructor order) and, for some, a blur radius:

| Material | Light | Dark | Radius |
|---|---|---|---|
| Top bar (blur) | `#66333333`, `#99F5F5F5` | `#CC262626`, `#B37F7F7F` | 20 |
| Top bar | `#66333333`, `#99F5F5F5` | `#CC262626`, `#B37F7F7F` | |
| Search bar, no material | `#D6333333`, `#66F5F5F5` | `#CC262626`, `#B37F7F7F` | |
| Bottom bar | `#B3666666`, `#99F5F5F5` | `#80666666`, `#B3262626` | 25 |
| Secondary button | `#CCFFFFFF`, `#00FFFFFF` | `#33FFFFFF`, `#00FFFFFF` | |
| Transparent button | `#3F333333`, `#3FFFFFFF` | `#3F333333`, `#3FFFFFFF` | |
| Segment button | `#7F333333`, `#99EFEFEF` | `#7F7F7F7F`, `#99262626` | |
| Chip tab, selected | `#66A3A1A1`, `#99F5F5F5` | `#A6505050`, `#4CA7A7A7` | 40 |
| Chip tab | `#144E4E4E`, `#14606060` | `#33B2B2B2`, `#33303030` | |
| Chip tab, selected, no blur | `#66A3A3A3`, `#CEF5F5F5` | `#DA888888`, `#80A8A8A8` | |
| Chip tab, no blur | `#9A9B9B9B`, `#9ACECECE` | `#EE474747`, `#CE8D8D8D` | |

`COUICausticShadowEffect` (the colored glow under accent buttons) uses `#0B0B0B` and `#828282` as its neutral shadow colors.

### Dark mode in the dialer

The dialer (`Contacts.apk`) has no dark COUI theme of its own. It sets `enableFollowSystemForceDarkRank=true` and relies on ColorOS's system force-dark to recolor its pages. Its `night` color values are inputs to that recoloring, not final colors. For example, `coui_color_background_with_card` is `#FFFFFF` in `night`, and the system darkens it. Only the call screen ships real dark values (`Theme.COUI.Dark`), and those are the ones in the Dark columns above.

## 2. Dialer (`com.android.contacts`)

| Color | Light | Dark (`night`) | Used for |
|---|---|---|---|
| `pb_color_dialpad_number` | `#E6000000` | `#E6FFFFFF` | keypad digits (vector key glyphs) |
| `pb_color_dialpad_letter` | `#8A000000` | `#8AFFFFFF` | keypad letters (ABC…) |
| `pb_color_dialpad_call_button_bg` | `#00BD13` | `#24B232` | green Call button (`pb_bg_sim_left`) |
| `pb_color_dial_btn_text` | `#FFFFFF` | | text on the Call button (`CallButton` style) |
| `pb_color_dial_delete_normal` / `_disabled` | `#E6000000` / `#42000000` | `#E6FFFFFF` / `#4DFFFFFF` | keypad delete key |
| `pb_color_hide_dialpad` | `#E6000000` | `#E6FFFFFF` | "hide keypad" glyph |
| `pb_color_touch_search_text` | `#E6000000` | `#E6FFFFFF` | A–Z fast-scroll letter bubble |
| `pb_color_speed_dial_add` | `#8A000000` | `#E5FFFFFF` | speed-dial "+" glyph |
| `pb_color_speed_dial_add_bg` | `#FFFFFF` | `#33FFFFFF` | speed-dial "+" circle |
| `pb_color_speed_dial_voicemail_bg` | `#14000000` | `#26FFFFFF` | speed-dial voicemail / photo circle |
| `contact_as_card_bg_color` | `#FFFFFF` | `#383838` | contact card background |
| `contact_as_card_add_bg_color` / `_mark_color` | `#14000000` / `#E6000000` | `#26FFFFFF` / `#E6FFFFFF` | "add photo" circle and its "+" |
| `contacts_list_avatar_stroke_color` | `#1F000000` | | hairline ring around list avatars |
| `letter_tile_font_color` | `#E6FFFFFF` | | initials on letter avatars |
| `call_details_icon_default_color` | `#66000000` (label secondary variant) | | icons on the call-details page (call log, summary, assistant…) |
| `pb_color_rcs_background` / `_text` | `#2660F5` / `#FFFFFF` | | RCS tag on a number |
| `pb_color_video_call_background_offline` | `#1A39BF56` | | offline video-call chip |
| `pb_color_recognize_card_tip_background` | `#4D000000` | | camera business-card tip pill |
| `item_name_missed_call` | `#EC3E50` | | missed-call red dot and name (car mode) |
| `pb_color_menu_line` / `_tablet` | `#26FFFFFF` / `#4D000000` | | menu separators |
| `pb_color_contact_detail_primary` | `#FFFFFF` | | text over a contact poster (the details-page tips overlay) |
| `pb_color_bg_recent` | `#1AFFFFFF` | | "recent" pill over the poster; also that overlay's accent |
| `pb_color_contact_detail_divider` | `#33FFFFFF` | | bottom divider over the poster |
| `pb_color_soft/moderate/enhance_detail_header_card_bg` | `#454545` / `#303030` / `#1A1A1A` | | contact-header card at three blur strengths |
| `pb_color_soft/moderate_navigation_view` | `#303030` / `#171717` | | nav view under that header |
| `poster_name_background` / `poster_icon_background` | `#33000000` / `#4D000000` | | scrims behind the poster name and icons |
| `poster_name_text_shadow` / `poster_number_text_shadow` | `#40000000` / `#1A000000` | | text shadows on posters and the poster's in-call preview |
| `navigate_button_color` | `#EB3B2F` | | poster editor action |
| `call_notification_answer_color` / `_decline_color` | `#1D873B` / `#D93025` | | AndroidX CallStyle defaults (library, not ColorOS) |
| `tablayout_indicator_background` | `#0F000000` | `#19FFFFFF` | tab indicator track |
| car mode (`white_alpha_*`) | 4/15/30/50/55/85% white | | car-dialer list, tabs, subtitles |

Everything else in the dialer (lists, headers, search, dialogs, Settings) uses the COUI tokens in section 1.

## 3. Call screen (`com.android.incallui`)

The call screen always uses the dark COUI theme (white text on a dark or photo background).

### Answer and decline buttons

These buttons are rendered as a lit "material blend" body with a "condensed glow" around it:

| Color | Value | Used for |
|---|---|---|
| `incall_answer_accept_material_blend_base` (`answer_green_color`) | `#00BD13` | Answer button body (voice, video, RTT, ride mode) |
| `incall_answer_accept_condensed_glow` | `#6600BD13` (40%) | Answer button glow |
| `incall_answer_decline_material_blend_base` | `#EB3B2F` | Decline button body |
| `incall_answer_decline_condensed_glow` (`call_end_button_drop_shadow`) | `#66EB382F` | Decline / hang-up glow |
| `incall_call_end_button_material_blend_base` | `#DB382C` | **Hang-up button** body during a call (also the fallback fill) |
| `incall_answer_video_voice_material_blend_base` / `_condensed_glow` | `#E6E6E6` / `#FFFFFF` | "answer as voice" (white) button and the idle slide-to-answer knob |
| `incall_answer_view_voice_guide_view_tint` (`incallAnswerViewGreenTintControlNormal`) | `#33B054` | animated swipe-up arrows on Answer |
| `incall_answer_view_decline_guide_view_tint` | `#ED4040` | swipe arrows on Decline |
| `incallGreenTintControlNormal` / `Pressed` | `#33B054` / `#249E3D` | lock-screen answer glyphs |
| `answer_green_color_night` / `decline_red_color_night` | `#24B232` / `#EB493D` | the floating (heads-up) window's buttons in dark mode |
| `incall_answer_view_dialog_btn_enable_tint` / `_tint2` / `_disable_tint` | `#40FFFFFF` / `#29999999` / `#1FFFFFFF` | answer-method chooser buttons |
| `incall_answer_view_dialog_btn_enable_text_color` / `_disable_text_color` | `#FFFFFF` / `#4DFFFFFF` | their labels |

### In-call controls

| Color | Value | Used for |
|---|---|---|
| `incall_btn_text_color` | `#8AFFFFFF` (label secondary dark) | labels under Mute, Speaker, Keypad… |
| `incall_btn_selected_icon_color` | `#E6000000` | icon on a **selected** control: a dark glyph on a white, lit button |
| `incall_btn_enabled_color` / `_pressed_color` / `_disabled_color` | `#D9FFFFFF` / `#D9FFFFFF` / `#4DFFFFFF` | control and audio-route text states |
| `incall_action_button_enable_color` / `_disable_color` | `#FFFFFF` / `#14FFFFFF` | action buttons |
| `incall_buttons_highlight_color` | `#3FCAB8` | active audio route in the route list |
| `incall_audio_mode_popup_button_bg_color_on` | `#4D000000` | selected row in the audio-route popup |
| `icon_grey` | `#4D000000` | selected audio-route icons (earpiece, car, pad, PC…) |
| `incall_dtmf_dialer_field_color` | `#D9FFFFFF` | number typed on the in-call keypad |
| `incall_keyboard_letter_color` | `#8CFFFFFF` | letters on the in-call keypad |
| `page_indicator_dot_color_in_dark_bg` / `_trace_dot_` | `#4DFFFFFF` / `#ABABAB` | page dots under the control grid |
| `menu_background_dark` / `op_control_bg_color_dark` | `#1B1D1F` | audio-route popup and RTT chat background |

### Caller card (text)

| Color | Value | Used for |
|---|---|---|
| `incall_call_card_name_text_color` | `#FFFFFF` | caller name |
| `incall_call_card_number_text_color` | `#E6FFFFFF` | number |
| `incall_call_card_state_text_color` | `#E6FFFFFF` | "Calling…", timer, recording status |
| `incall_call_card_location_text_color` | `#99FFFFFF` | location / carrier line |
| `incall_floating_second_line` | `#8AFFFFFF` | secondary line under the name |
| `call_card_primary_call_state_connection_label_text_color` | `#D9FFFFFF` | connection label |
| `call_card_secondary_info_name_text_color` / `fold_screen_call_card_secondary_text_color` | `#66FFFFFF` | the held / second call |
| `incall_call_card_secondary_divider_color` | `#33FFFFFF` | divider above the second-call row |
| `incall_conference_participant_text_color` | `#E6FFFFFF` | conference participant |
| `location_*_text_color` / `location_background_color` | `#CCFFFFFF` / `#33FFFFFF` | location caption and its pill |

### Backgrounds

| Color | Value | Used for |
|---|---|---|
| `incall_background_foreground_color(_new)` | `#99000000` (60% black) | **scrim over the caller photo / wallpaper** |
| `incall_background_foreground_color_opaque` / `incall_black_color` | `#000000` | no-photo background |
| `incall_background_color_of_buttons` | `#D8000000` | call-screen root behind the buttons |
| `incall_single_call_shadow_high_color` / `_video_color` / `_video_show` | `#66000000` / `#40000000` / `#33000000` | shading layered over the background (level list) and video |
| `video_call_mask_color` | `#66000000` | video-call preview mask |
| `incall_video_camera_close_bg` | `#454545` | "camera off" tile |
| `dcm_view_incall_background` | `#000000` | |

**Animated backdrop (`vfx_*`)**: four palettes, each a top-to-bottom gradient with a colored circle (orb) drawn on it:

| Palette | Gradient top → bottom | Orb |
|---|---|---|
| Blue | `#212C3C` → `#06080B` | `#0159CD` |
| Green | `#01353C` → `#010B0C` | `#00977B` |
| Red | `#31221D` → `#090706` | `#8A2F12` |
| Grey | `#2E2D2B` → `#090908` | `#5A5953` |

### Number identification and marks

| Color | Value | Used for |
|---|---|---|
| `incall_no_net_contact_color` / `incall_floating_incoming_mark_number_color` | `#FF7700` | marked / spam number (call card and floating window) |
| `incall_markinfo_criminal_color` | `#F96B5B` | "fraud" mark tag |
| `incall_markinfo_normal_color` | `#F79241` | ordinary mark tag (telemarketing etc.) |
| `incall_ted_mark_text_color` | `#F98B15` | crowd-sourced mark count |
| `Orange60` | `#EB6E00` | AI voice-clone / scam-detection warning text |
| `incall_certification_pass_color` / `incall_call_card_cert_card_btn_color` | `#39BF56` | verified-business badge and button |
| `incall_call_cert_theme_color` | `#344D71` | certification floating-view accent |
| `incallYellowTintControlNormal` | `#FAC000` | VIP star |

### Floating incoming-call window (heads-up)

| Color | Value | Used for |
|---|---|---|
| `incall_floating_window_default_background_color` | `#333333` | card background |
| `incall_floating_window_background_stroke_color` | `#40959595` | 1px card stroke |
| `incall_floating_window_default_shadow_color` | `#14000000` | card shadow |
| `incall_floating_window_drive_mode_background_color` | `#000000` | drive-mode card |
| `incall_floating_window_navi_type_background_color` | `#F22A2A2A` | navigation-mode card |
| `incall_floating_window_green_color` | `#2DA74E` / night `#33B054` | answer-as-voice tint |
| `incall_floating_window_navi_second_line` | `#8AFFFFFF` | second line |
| hard-coded in `FloatingWindow*BtnBehavior` | Answer `#00BD13`, Decline `#EB3B2F` with `#FFFFFF` glyphs; Speaker on `#FFFFFF` / `#E6000000`, off `#29FFFFFF` / `#14000000` | the card's round buttons |

### Smaller surfaces

- Toast: `#FFFFFF` / night `#333333`, text `#E6000000` / `#E6FFFFFF`.
- RTT chat: local bubble `#33B054`, remote bubble `#FFFFFF` with `#D9000000` text, input `#D9FFFFFF`, hint `#4DFFFFFF`.
- Conference manager (legacy light page): background `#F8F8F8`, name `#4D4D4D`, secondary text and icons `#999999`.
- Seedling (Fluid Cloud / Live card) status lines, hard-coded: `#FF7700` (marked), `#2FB151` (in-call green), `#007CC5`, `#00A66F`, `#A9A396`, `#AD4A44`.

## 4. The palette in short

- **Accent:** `#0080FF` light, `#1A8CFF` dark (accent text `#5C9DFF` in dark). Users can swap it.
- **Call green:** `#00BD13` light, `#24B232` dark. Answer-swipe arrows and RTT bubbles use `#33B054`.
- **Call red:** decline `#EB3B2F`, in-call hang-up `#DB382C`, red in dark mode `#EB493D`; error in dark `#FF6C61`.
- **Spam / marked:** `#FF7700`.
- **Text:** black or white at 90% / 54% / 26–30% / 8–15%.
- **Dark surfaces:** page `#000000`, card `#1AFFFFFF` (10% white), sheet and dialog `#1E1E1E`, top popup `#333333`, solid fill `#262626`, divider `#33FFFFFF`.
- **Light surfaces:** page `#FFFFFF` or `#F0F1F2` (behind cards), card `#FFFFFF`, bar `#FAFAFA`, divider `#1F000000`.
- **Call screen:** photo under a `#99000000` scrim; glowing buttons with a solid body and a 40%-alpha glow of the same hue.
