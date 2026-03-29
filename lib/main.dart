import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_beats/app/music_app.dart';
import 'package:music_beats/export/export.dart';
import 'package:music_beats/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const ProviderScope(child: MusicBeats()));
}



 // Phone Field
                      // CustomTextField(
                      //   controller: _phoneController,
                      //   label: 'Phone Number',
                      //   hint: 'Enter your phone number',
                      //   icon: LucideIcons.phone,
                      //   keyboardType: TextInputType.phone,
                      //   validator: (value) {
                      //     if (value?.isEmpty ?? true) {
                      //       return 'Please enter your phone number';
                      //     }
                      //     if (!_isValidPhone(
                      //       value!.replaceAll(RegExp(r'[^\d]'), ''),
                      //     )) {
                      //       return 'Please enter a valid phone number';
                      //     }
                      //     return null;
                      //   },
                      // ),