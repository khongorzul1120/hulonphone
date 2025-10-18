import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const Hulonphone());
}

class Hulonphone extends StatefulWidget {
  const Hulonphone({super.key});

  @override
  State<Hulonphone> createState() => _HulonphoneState();
}

class _HulonphoneState extends State<Hulonphone> {

 final AudioPlayer audioPlayer = AudioPlayer();

 void soundPlayer(int soundNumber) {
  audioPlayer.play(AssetSource('note$soundNumber.wav'));
 }

 Expanded buildKey({required Color color,required int soundNumber}) {
  return Expanded(child: TextButton(
    style: ButtonStyle(backgroundColor: WidgetStateProperty.all(color)),
    onPressed:(){
    soundPlayer(soundNumber);
  } , child: Container()));
 }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Scaffold(body: Column(children: [
      buildKey(color: Colors.red, soundNumber: 1),
      buildKey(color: Colors.orange, soundNumber: 2),
      buildKey(color: Colors.yellow, soundNumber: 3),
      buildKey(color: Colors.purple, soundNumber: 4),
      buildKey(color: Colors.green, soundNumber: 5),
      buildKey(color: Colors.blue, soundNumber: 6),
      buildKey(color: Colors.limeAccent, soundNumber: 7),
    ],),),);
  }
}