import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class Task02 extends StatefulWidget {
  const Task02({super.key});

  @override
  State<Task02> createState() => _Task02State();
}

class _Task02State extends State<Task02> {
  late AudioPlayer player;

  static const List<Color> _keyColors = <Color>[
    Colors.red,
    Colors.orange,
    Colors.yellow,
  ];

  @override
  void initState() {
    super.initState();
    player = AudioPlayer();
    player.setReleaseMode(ReleaseMode.stop);
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  Future<void> _playSound(int noteNumber) async {
    try {
      await player.stop();
      await player.setSource(AssetSource('note$noteNumber.wav'));
      await player.resume();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not play note $noteNumber')),
      );
    }
  }

  Widget _buildKey({required Color color, required int noteNumber}) {
    return Expanded(
      child: SizedBox(
        width: double.infinity,
        child: TextButton(
          style: TextButton.styleFrom(
            backgroundColor: color,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.zero,
            ),
          ),
          onPressed: () => _playSound(noteNumber),
          child: Text(
            'Note $noteNumber',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Xylophone')),
      body: SafeArea(
        child: Column(
          children: List<Widget>.generate(
            _keyColors.length,
            (int index) => _buildKey(
              color: _keyColors[index],
              noteNumber: index + 1,
            ),
          ),
        ),
      ),
    );
  }
}
