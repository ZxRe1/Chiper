
import 'package:flutter/material.dart';

void main() {
  runApp(const CipherApp());
}

class CipherApp extends StatelessWidget {
  const CipherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CIPHER',
      theme: ThemeData(
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.deepPurple,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF090914),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lock_outline,
                size: 80, color: Colors.deepPurpleAccent),
            const SizedBox(height: 20),
            const Text('CIPHER',
                style: TextStyle(
                    fontSize: 38,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 8)),
            const SizedBox(height: 8),
            const Text('BREAK THE CODE',
                style: TextStyle(color: Colors.white54, letterSpacing: 3)),
            const SizedBox(height: 48),
            FilledButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const GamePage(),
                  ),
                );
              },
              icon: const Icon(Icons.play_arrow),
              label: const Text('MULAI BERMAIN'),
            ),
          ],
        ),
      ),
    );
  }
}

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  final controller = TextEditingController();

  final questions = [
    {'code': 'KHOOR', 'answer': 'HELLO', 'hint': 'Pesan dalam bahasa Inggris.'},
    {'code': 'ZRUOG', 'answer': 'WORLD', 'hint': 'Berarti dunia.'},
    {'code': 'DSS', 'answer': 'APP', 'hint': 'Aplikasi.'},
  ];

  int level = 0;
  int score = 0;
  String feedback = '';

  void checkAnswer() {
    final answer = controller.text.trim().toUpperCase();

    if (answer == questions[level]['answer']) {
      setState(() {
        score += 10;
        feedback = 'BENAR! +10 POIN';
        controller.clear();

        if (level < questions.length - 1) {
          level++;
        } else {
          level = 0;
          feedback = 'SEMUA LEVEL SELESAI! +10 POIN';
        }
      });
    } else {
      setState(() {
        feedback = 'Jawaban belum tepat. Coba lagi!';
      });
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[level];

    return Scaffold(
      backgroundColor: const Color(0xFF090914),
      appBar: AppBar(
        title: const Text('CIPHER / GAME'),
        backgroundColor: Colors.transparent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('LEVEL ${level + 1}',
                style: const TextStyle(
                    color: Colors.deepPurpleAccent,
                    letterSpacing: 3,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Text('SKOR: $score',
                style: const TextStyle(color: Colors.white70)),
            const Spacer(),
            const Text('PECAHKAN PESAN INI',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white54)),
            const SizedBox(height: 24),
            Text(
              question['code']!,
              textAlign: TextAlign.center,
              style: const TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 8,
                  color: Colors.deepPurpleAccent),
            ),
            const SizedBox(height: 24),
            Text('Petunjuk: ${question['hint']}',
                textAlign: TextAlign.center),
            const SizedBox(height: 32),
            TextField(
              controller: controller,
              textCapitalization: TextCapitalization.characters,
              decoration: const InputDecoration(
                labelText: 'Masukkan jawaban',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: checkAnswer,
              child: const Text('PERIKSA JAWABAN'),
            ),
            const SizedBox(height: 16),
            Text(feedback,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.greenAccent)),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
