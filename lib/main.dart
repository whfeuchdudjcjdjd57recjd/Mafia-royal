import 'dart:async';
import 'package:flutter/material.dart';

void main() => runApp(const MafiaRoyaleApp());

const kPurple = Color(0xFF5B2A86);
const kTeal = Color(0xFF14C7C0);
const kYellow = Color(0xFFFFD43B);
const kDark = Color(0xFF1A0F33);

class MafiaRoyaleApp extends StatelessWidget {
  const MafiaRoyaleApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'مافیا رویال',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: kDark,
        fontFamily: 'Vazirmatn',
      ),
      builder: (c, child) =>
          Directionality(textDirection: TextDirection.rtl, child: child!),
      home: const SplashPage(),
    );
  }
}

class BgImage extends StatelessWidget {
  final Widget child;
  const BgImage({super.key, required this.child});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
            image: AssetImage('assets/bg.jpg'), fit: BoxFit.cover),
      ),
      child: Container(
        color: kPurple.withOpacity(0.35),
        child: child,
      ),
    );
  }
}

class YellowButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  const YellowButton({super.key, required this.text, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: kYellow,
        foregroundColor: Colors.black,
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
      child: Text(text,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
    );
  }
}

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});
  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const HomePage()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BgImage(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Text('مافیا',
                  style: TextStyle(
                      fontSize: 56,
                      fontWeight: FontWeight.w900,
                      color: Colors.white)),
              Text('رویال',
                  style: TextStyle(
                      fontSize: 64,
                      fontWeight: FontWeight.w900,
                      color: kYellow,
                      shadows: [Shadow(color: kTeal, blurRadius: 24)])),
              SizedBox(height: 30),
              CircularProgressIndicator(color: kTeal),
            ],
          ),
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BgImage(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    const CircleAvatar(
                        radius: 34,
                        backgroundColor: kTeal,
                        child: Icon(Icons.person, size: 38)),
                    const SizedBox(width: 12),
                    const Text('مهدی',
                        style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.w900)),
                    const Spacer(),
                    _chip(Icons.monetization_on, '405', kYellow),
                    const SizedBox(width: 8),
                    _chip(Icons.diamond, '15', Colors.pinkAccent),
                  ],
                ),
              ),
              const Spacer(),
              YellowButton(
                text: 'بازی دوستانه',
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const LobbyListPage())),
              ),
              const SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }

  Widget _chip(IconData i, String t, Color c) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
            color: Colors.black38, borderRadius: BorderRadius.circular(20)),
        child: Row(children: [
          Icon(i, color: c, size: 20),
          const SizedBox(width: 6),
          Text(t, style: const TextStyle(fontWeight: FontWeight.w900)),
        ]),
      );
}

class LobbyListPage extends StatelessWidget {
  const LobbyListPage({super.key});
  @override
  Widget build(BuildContext context) {
    final lobbies = [
      ['شاه‌کش', 'محمد', 7, 10],
      ['تخت جمشید', 'مولانا', 8, 10],
      ['عقاب‌ها', 'شاهین', 1, 10],
    ];
    return Scaffold(
      appBar: AppBar(
          title: const Text('لابی‌ها'), backgroundColor: kPurple),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          for (final l in lobbies)
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [kPurple, kTeal]),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l[0] as String,
                          style: const TextStyle(
                              fontSize: 20, fontWeight: FontWeight.w900)),
                      Text('سازنده: ${l[1]}'),
                    ],
                  ),
                  const Spacer(),
                  Text('${l[2]}/${l[3]}',
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w900)),
                  const SizedBox(width: 12),
                  YellowButton(text: 'پیوستن', onTap: () {}),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
