# TODO - Melhorias no MedHora

## UI/UX Improvements
- [x] Implement dark/light theme toggle
- [ ] Improve overall design with animations and better icons
- [ ] Add accessibility features (large fonts, high contrast)
- [ ] Responsive layouts for different screen sizes

## New Features
- [x] User profile with photo, age, emergency contacts
- [x] Dashboard charts for medication adherence
- [x] Push notifications via Firebase Cloud Messaging
- [x] Emergency mode with panic button
- [x] Voice reminders using TTS
- [x] Weekly/monthly adherence reports
- [ ] Calendar integration
- [ ] Offline mode with sync
- [ ] Voice commands using speech recognition
- [ ] Share history with caregivers
- [ ] Medical appointment reminders
- [ ] Multi-language support (PT/EN)
- [ ] Wearable integration

## Dependencies to Add
- [x] firebase_messaging: ^15.0.0
- [x] shared_preferences: ^2.2.0
- [x] intl: ^0.19.0
- [x] speech_to_text: ^6.0.0
- [x] flutter_tts: ^4.0.0
- [x] fl_chart: ^0.66.0
- [x] image_picker: ^1.0.0
- [x] url_launcher: ^6.2.0
- [x] device_calendar: ^4.3.0

## Implementation Steps
1. [x] Update pubspec.yaml with new dependencies
2. [x] Implement theme provider for dark/light mode
3. [x] Create new views: profile_view.dart, emergency_view.dart
4. [ ] Update controllers for new features
5. [ ] Add new models if needed
6. [x] Update main.dart for new routes and providers
7. [ ] Test all features thoroughly
