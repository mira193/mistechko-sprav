import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

String? _firebaseError;
bool _firebaseOk = false;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: 'AIzaSyClCgNXtrrB7IkRlIrPmGbaoBDdMpa-1yw',
        appId: '1:860763386788:android:68d46e8843f519c4e70731',
        messagingSenderId: '860763386788',
        projectId: 'mistechko-sprav',
        storageBucket: 'mistechko-sprav.firebasestorage.app',
      ),
    );
    _firebaseOk = true;
  } catch (e) {
    _firebaseError = e.toString();
  }
  runApp(const DiagnosticApp());
}

class DiagnosticApp extends StatelessWidget {
  const DiagnosticApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFFF6EFE4),
        appBar: AppBar(
          title: const Text('Містечко Справ — Тест'),
          backgroundColor: const Color(0xFFC46D45),
          foregroundColor: Colors.white,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Інтерфейс успішно запустився!',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Text(
                _firebaseOk
                    ? 'Firebase: ПІДКЛЮЧЕНО ✅'
                    : 'Firebase: ПОМИЛКА ❌\n$_firebaseError',
                style: TextStyle(
                  fontSize: 16,
                  color: _firebaseOk ? Colors.green[800] : Colors.red[800],
                ),
              ),
              const SizedBox(height: 20),
              if (_firebaseOk)
                ElevatedButton(
                  onPressed: () async {
                    try {
                      await FirebaseFirestore.instance
                          .collection('test')
                          .doc('ping')
                          .set({'time': DateTime.now().toIso8601String()});
                    } catch (_) {}
                  },
                  child: const Text('Перевірити запис у базу'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
