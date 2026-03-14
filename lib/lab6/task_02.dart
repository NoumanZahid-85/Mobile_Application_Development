import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class Task02 extends StatefulWidget {
  const Task02({super.key});

  @override
  State<Task02> createState() => _Task02State();
}

class _Task02State extends State<Task02> {
  static const List<Color> _keyColors = <Color>[
    Colors.red,
    Colors.orange,
    Colors.yellow,
  ];

  Future<void> _playSound(int noteNumber) async {
    final player = AudioPlayer();
    await player.play(AssetSource('note$noteNumber.wav'));
    await player.dispose();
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
            (int index) =>
                _buildKey(color: _keyColors[index], noteNumber: index + 1),
          ),
        ),
      ),
    );
  }
}
