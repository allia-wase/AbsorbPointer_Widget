import 'package:flutter/material.dart';

void main() => runApp(const CinePassApp());

const kDark = Color(0xFF1A1A2E);
const kRed = Color(0xFFE53935);

const kMovies = [
  {'title': 'Stellar Drift',  'genre': 'Sci-Fi',   'dur': '2h 18m', 'rat': '8.4', 'emoji': '🚀', 'color': Color(0xFF0D47A1)},
  {'title': 'The Last Ember', 'genre': 'Drama',    'dur': '1h 54m', 'rat': '7.9', 'emoji': '🔥', 'color': Color(0xFF4E342E)},
  {'title': 'Echo Chamber',   'genre': 'Thriller', 'dur': '2h 05m', 'rat': '8.1', 'emoji': '🎭', 'color': Color(0xFF4A148C)},
];

class CinePassApp extends StatelessWidget {
  const CinePassApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'CinePass',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(scaffoldBackgroundColor: kDark, useMaterial3: true),
        home: const WelcomeScreen(),
      );
}

// ── Welcome Screen ────────────────────────────────────────────
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});
  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 1000))..forward();
  late final _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeIn);
  late final _slide = Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero)
      .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  Widget _feature(IconData icon, String label) => Row(children: [
    Container(width: 44, height: 44,
      decoration: BoxDecoration(color: kRed.withOpacity(0.14), borderRadius: BorderRadius.circular(12)),
      child: Icon(icon, color: kRed, size: 22)),
    const SizedBox(width: 16),
    Text(label, style: const TextStyle(color: Colors.white70, fontSize: 15)),
  ]);

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: kDark,
    body: FadeTransition(opacity: _fade, child: SlideTransition(position: _slide,
      child: SafeArea(child: Padding(padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Spacer(flex: 2),
          const Text('🎬', style: TextStyle(fontSize: 68)),
          const SizedBox(height: 20),
          const Row(children: [
            Text('Cine', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 44)),
            Text('Pass', style: TextStyle(color: kRed,         fontWeight: FontWeight.w900, fontSize: 44)),
          ]),
          const SizedBox(height: 12),
          const Text('Book your seat.\nPick your showtime.\nEnjoy the show.',
              style: TextStyle(color: Colors.white54, fontSize: 18, height: 1.7)),
          const Spacer(flex: 2),
          _feature(Icons.movie_filter_outlined,   'Browse latest releases'),
          const SizedBox(height: 16),
          _feature(Icons.access_time_rounded,      'Choose your showtime'),
          const SizedBox(height: 16),
          _feature(Icons.confirmation_num_outlined, 'Instant ticket booking'),
          const Spacer(flex: 3),
          SizedBox(width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => const MovieListScreen())),
              style: ElevatedButton.styleFrom(backgroundColor: kRed, foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 18), elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
              child: const Text('Get Started', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            )),
          const SizedBox(height: 12),
          Center(child: Text('No sign-up required',
              style: TextStyle(color: Colors.white.withOpacity(0.2), fontSize: 12))),
          const SizedBox(height: 32),
        ]),
      )),
    )),
  );
}

// ── Movie List Screen ─────────────────────────────────────────
class MovieListScreen extends StatefulWidget {
  const MovieListScreen({super.key});
  @override
  State<MovieListScreen> createState() => _MovieListScreenState();
}

class _MovieListScreenState extends State<MovieListScreen> {
  final Set<String> _booking = {};

  Future<void> _book(Map m) async {
    setState(() => _booking.add(m['title']));
    await Future.delayed(const Duration(seconds: 2));
    setState(() => _booking.remove(m['title']));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('🎟️  Booked: ${m['title']}!'), backgroundColor: kRed,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: kDark,
    appBar: AppBar(
      backgroundColor: kDark,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white54, size: 18),
        onPressed: () => Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const WelcomeScreen()))),
      title: const Row(children: [
        Text('Cine', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 22)),
        Text('Pass', style: TextStyle(color: kRed,         fontWeight: FontWeight.w900, fontSize: 22)),
        SizedBox(width: 6), Text('🎬', style: TextStyle(fontSize: 18)),
      ]),
    ),
    body: ListView(padding: const EdgeInsets.all(16), children: [
      const Text('Now Showing', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
      const SizedBox(height: 4),
      const Text('Tap Book Now — then try tapping again while it loads!',
          style: TextStyle(color: Colors.white38, fontSize: 13)),
      const SizedBox(height: 20),
      ...kMovies.map((m) {
        final busy = _booking.contains(m['title']);
        final c = m['color'] as Color;
        return Padding(padding: const EdgeInsets.only(bottom: 16),
          child: AbsorbPointer(absorbing: busy, ignoringSemantics: false,
            child: AnimatedOpacity(duration: const Duration(milliseconds: 300), opacity: busy ? 0.55 : 1.0,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [c, c.withOpacity(0.35)],
                      begin: Alignment.topLeft, end: Alignment.bottomRight),
                  borderRadius: BorderRadius.circular(20)),
                padding: const EdgeInsets.all(20),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Text(m['emoji']! as String, style: const TextStyle(fontSize: 48)),
                    const SizedBox(width: 16),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(m['title'] as String, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text('${m['genre']}  ·  ${m['dur']}', style: const TextStyle(color: Colors.white60, fontSize: 13)),
                      const SizedBox(height: 6),
                      Row(children: [
                        const Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                        const SizedBox(width: 4),
                        Text(m['rat']! as String, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      ]),
                    ])),
                  ]),
                  const SizedBox(height: 14),
                  const Divider(color: Colors.white24),
                  const SizedBox(height: 10),
                  Row(children: [
                    ...['12:30 PM','3:45 PM','7:00 PM'].map((t) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.white30)),
                        child: Text(t, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w500)),
                      ))),
                    const Spacer(),
                    ElevatedButton(
                      onPressed: () => _book(m),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: busy ? Colors.grey.shade700 : kRed, foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                      child: busy
                          ? const SizedBox(width: 16, height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                          : const Text('Book Now', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    ),
                  ]),
                ]),
              ),
            ),
          ),
        );
      }),
    ]),
  );
}