import 'dart:async';
import 'package:flutter/material.dart';

void main() => runApp(const TempoApp());

// ----- Colors -----
const kBg = Color(0xFF121414);
const kCard = Color(0xFF1F2421);
const kCardBorder = Color(0xFF2C322E);
const kLime = Color(0xFFD4F79A);
const kCream = Color(0xFFF5F5EE);
const kMuted = Color(0xFF9AA39C);

class TempoApp extends StatelessWidget {
  const TempoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tempo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: kBg,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class TimeControl {
  final String label;
  final int minutes;
  final int incrementSec;
  const TimeControl(this.label, this.minutes, this.incrementSec);
}

const bulletOptions = [
  TimeControl('1 min', 1, 0),
  TimeControl('1 + 1', 1, 1),
  TimeControl('2 + 1', 2, 1),
];
const blitzOptions = [
  TimeControl('3 min', 3, 0),
  TimeControl('3 + 2', 3, 2),
  TimeControl('5 min', 5, 0),
];
const rapidOptions = [
  TimeControl('10 min', 10, 0),
  TimeControl('10 + 5', 10, 5),
  TimeControl('15 + 10', 15, 10),
];

// ================= HOME SCREEN =================
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TimeControl _selected = bulletOptions[0];

  @override
  Widget build(BuildContext context) {
    final inc = _selected.incrementSec;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 16),
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: kLime,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(Icons.timer_outlined, color: Colors.black),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Tempo',
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: kCream),
                  ),
                  const Spacer(),
                  _pill('LOCAL PLAY'),
                ],
              ),
              const SizedBox(height: 28),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Make your\nmove.',
                  style: TextStyle(
                    fontSize: 46,
                    height: 1.05,
                    fontWeight: FontWeight.bold,
                    color: kCream,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text('A chess clock for two.', style: TextStyle(fontSize: 18, color: kMuted)),
              ),
              const SizedBox(height: 28),
              Expanded(
                child: ListView(
                  children: [
                    _section('Bullet', Icons.bolt, 'Fastest', bulletOptions),
                    const SizedBox(height: 28),
                    _section('Blitz', Icons.menu, 'Quick games', blitzOptions),
                    const SizedBox(height: 28),
                    _section('Rapid', Icons.timer, 'More time to think', rapidOptions),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 62,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kLime,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => GameScreen(control: _selected)),
                    );
                  },
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Start game', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                '${_selected.minutes} minutes per player · '
                '${inc == 0 ? "No increment" : "+$inc sec per move"}',
                style: const TextStyle(color: kMuted),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  Widget _section(String title, IconData icon, String subtitle, List<TimeControl> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(color: const Color(0xFF2A3A2C), borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, color: kLime, size: 20),
            ),
            const SizedBox(width: 12),
            Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: kCream)),
            const Spacer(),
            Text(subtitle, style: const TextStyle(color: kMuted)),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            for (int i = 0; i < options.length; i++) ...[
              Expanded(child: _chip(options[i])),
              if (i < options.length - 1) const SizedBox(width: 10),
            ],
          ],
        ),
      ],
    );
  }

  Widget _chip(TimeControl option) {
    final selected = identical(_selected, option);
    return GestureDetector(
      onTap: () => setState(() => _selected = option),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 64,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: kCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: selected ? kLime : kCardBorder, width: selected ? 1.5 : 1),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (selected) const Icon(Icons.check, color: kLime, size: 18),
            if (selected) const SizedBox(width: 6),
            Text(
              option.label,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: selected ? kLime : kCream,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _pill(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: kCardBorder),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.circle, color: kLime, size: 8),
          const SizedBox(width: 8),
          Text(text, style: const TextStyle(color: kMuted, fontSize: 12, letterSpacing: 1.2)),
        ],
      ),
    );
  }
}

// ================= GAME SCREEN =================
class GameScreen extends StatefulWidget {
  final TimeControl control;
  const GameScreen({super.key, required this.control});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  // Index 0 = white (bottom), 1 = black (top). -1 = nobody running.
  late List<int> _ms;
  int _active = 0;
  bool _over = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startNewGame();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startNewGame() {
    final startMs = widget.control.minutes * 60 * 1000;
    _ms = [startMs, startMs];
    _active = 0;
    _over = false;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 100), _tick);
  }

  void _tick(Timer _) {
    if (_active < 0 || _over) return;
    setState(() {
      _ms[_active] -= 100;
      if (_ms[_active] <= 0) {
        _ms[_active] = 0;
        _over = true;
        _active = -1;
        _timer?.cancel();
      }
    });
    if (_over) _showWinner();
  }

  void _showWinner() {
    // The player whose clock ran out loses
    final loser = _ms[0] == 0 ? 'White' : 'Black';
    final winner = loser == 'White' ? 'Black' : 'White';

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        backgroundColor: kCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text('Game over', style: TextStyle(color: kMuted, fontSize: 16)),
        content: Text(
          '$winner wins!',
          style: const TextStyle(color: kLime, fontSize: 32, fontWeight: FontWeight.bold),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context);
            },
            child: const Text('Back', style: TextStyle(color: kMuted)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: kLime, foregroundColor: Colors.black),
            onPressed: () {
              Navigator.pop(ctx);
              setState(_startNewGame);
            },
            child: const Text('Play again'),
          ),
        ],
      ),
    );
  }

  // Passes the turn to the other player. Only the running side can pass.
  void _pass(int side) {
    if (_over || _active < 0 || side != _active) return;
    setState(() {
      _ms[side] += widget.control.incrementSec * 1000;
      _active = 1 - side;
    });
  }

  // Tap anywhere on the screen: passes the turn for whoever is running
  void _tapAnywhere() {
    if (_active >= 0) _pass(_active);
  }

  String _format(int ms) {
    final secs = (ms / 1000).ceil();
    final m = secs ~/ 60;
    final s = secs % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  Widget _panel(int side, {required bool flip}) {
    final isActive = _active == side;
    final label = side == 0 ? 'WHITE' : 'BLACK';
    final String status;
    if (_over && _ms[side] == 0) {
      status = 'OUT OF TIME';
    } else if (isActive) {
      status = 'YOUR TURN';
    } else {
      status = 'WAITING';
    }

    final textColor = isActive ? Colors.black : kCream;
    final mutedColor = isActive ? Colors.black54 : kMuted;

    final card = AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isActive ? kLime : kCard,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: kCardBorder),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.circle_outlined, size: 16, color: textColor),
              const SizedBox(width: 8),
              Text(label,
                  style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5, color: textColor)),
              const Spacer(),
              _statusPill(status, isActive),
            ],
          ),
          Expanded(
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  _format(_ms[side]),
                  style: TextStyle(
                    fontSize: 110,
                    fontWeight: FontWeight.bold,
                    fontFeatures: const [FontFeature.tabularFigures()],
                    color: textColor,
                  ),
                ),
              ),
            ),
          ),
          if (isActive)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.swap_horiz, color: mutedColor),
                const SizedBox(width: 6),
                Text('Tap anywhere to pass',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: mutedColor)),
              ],
            ),
        ],
      ),
    );

    final panel = SizedBox.expand(child: card);
    return Expanded(
      child: flip ? RotatedBox(quarterTurns: 2, child: panel) : panel,
    );
  }

  Widget _statusPill(String text, bool dark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: dark ? Colors.black : kCardBorder,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 1,
          color: dark ? kLime : kMuted,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.control;
    return Scaffold(
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _tapAnywhere,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    children: [
                      IconButton(
                        style: IconButton.styleFrom(
                          backgroundColor: kCard,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back, color: kCream),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            Text(_titleFor(c),
                                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: kCream)),
                            Text(
                              '${c.minutes} min · ${c.incrementSec == 0 ? "No increment" : "+${c.incrementSec} sec"}',
                              style: const TextStyle(color: kMuted),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFF2A3A2C),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.circle, color: kLime, size: 8),
                            SizedBox(width: 6),
                            Text('LIVE', style: TextStyle(color: kLime, fontWeight: FontWeight.bold, fontSize: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                _panel(1, flip: true),
                const SizedBox(height: 12),
                _panel(0, flip: false),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 10),
                  child: Text(
                    'Place your phone between both players',
                    style: TextStyle(color: kMuted),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _titleFor(TimeControl c) {
    if (rapidOptions.contains(c)) return 'Rapid';
    if (blitzOptions.contains(c)) return 'Blitz';
    return 'Bullet';
  }
}