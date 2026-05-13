# Flutter Lint Fixes Progress Tracker (101 issues total)

**Status: 0/6 batches complete | Est. time: 30-45 mins**

(17/25 files done)
- Update all StatefulWidget constructors: `{Key? key}) : super(key: key);` → `{super.key});`
- Files: main.dart, all lib/screens/*.dart (e.g., my_trips_screen.dart, chat_detail_screen.dart, etc.)
- Expected: Reduces to ~76 issues

## [ ] 2. withOpacity deprecations (43 instances, ~24 files)
- Replace `xxx.withOpacity(0.X)` → `xxx.copyWith(opacity: X)`
- Files: my_trips_screen.dart (8+), trip_detail_screen.dart, chat_detail_screen.dart (3+), etc.
- Expected: Reduces to ~33 issues

## [ ] 3. Unused imports/fields (~10)
- Remove: dart:math (chat_detail_screen.dart), dart:convert (explore_screen.dart, api_service.dart), etc.
- Remove fields: _aiResponses (chat_detail_screen.dart), _userService (chat_list_screen.dart)
- Expected: Reduces to ~23 issues

## [ ] 4. Deprecated Radio props (sign_up_screen.dart, settings_screen.dart)
- Migrate RadioListTile groupValue/onChanged → RadioGroup.builder
- settings_screen.dart: Switch activeColor → activeThumbColor
- Expected: Reduces to ~15 issues

## [ ] 5. library_private_types_in_public_api (~5 files)
- Add ` ^` after State class names: `class _XXXState extends State<XXX> ^`
- Files: onboarding_screen.dart, sign_up_screen.dart, splash_screen.dart, etc.
- Expected: Reduces to ~10 issues

## [ ] 6. Minor lints
- prefer_final_fields (_selected in add_new_attraction_screen.dart → final)
- use_build_context_synchronously (my_trips_screen.dart:122)
- unnecessary_import, prefer_if_null_operators, unnecessary_to_list_in_spreads, etc.
- Expected: 0 issues

## Follow-up
- Run: `cd Du_An/fellow4u && flutter analyze --no-pub` after each batch
- Final test: `flutter run`
- Mark [x] when complete
