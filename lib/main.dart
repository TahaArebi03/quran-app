import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(QuranWidget());
}

class QuranWidget extends StatefulWidget {
  const QuranWidget({super.key});

  @override
  State<QuranWidget> createState() => _QuranWidgetState();
}

class _QuranWidgetState extends State<QuranWidget> {
  final AudioPlayer player = AudioPlayer();

  void playQuran(String quranName) {
    player.play(AssetSource(quranName));
  }

  Expanded myButton(String quranName, String suraName, Color color) {
    return Expanded(
      child: ElevatedButton(
        onPressed: () {
          playQuran(quranName);
        },
        child: Row(
          children: [
            Icon(Icons.music_note, color: color),
            Text(suraName, style: TextStyle(color: color, fontSize: 20)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Color.fromARGB(55, 8, 109, 13),
        appBar: AppBar(
          backgroundColor: Color.fromARGB(255, 94, 167, 12),
          title: Text("Quran"),
        ),
        body: Column(
          children: [
            myButton("hujuorat.mp3", "سورة الحجرات", Colors.black),
            myButton("taha.mp3", "سورة طه", Colors.black),
          ],
        ),
      ),
    );
  }
}
