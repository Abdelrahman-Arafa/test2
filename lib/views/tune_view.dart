import 'package:flutter/material.dart';
import 'package:tunes/models/tune_model.dart';
import 'package:tunes/widgets/tune_item.dart';


class TuneView extends StatelessWidget {
  const TuneView({super.key});

  final List<TuneModel> tunes = const [
   TuneModel(color:  Color(0xff90e0ef), sound: 'note1.wav'),
    TuneModel(color:  Color(0xff48cae4), sound: 'note2.wav'),
    TuneModel(color:  Color(0xff00b4d8), sound: 'note3.wav'),
    TuneModel(color:  Color(0xff0096c7), sound: 'note4.wav'),
    TuneModel(color:  Color(0xff0077b6), sound: 'note5.wav'),
    TuneModel(color:  Color(0xff023e8a), sound: 'note6.wav'),
     TuneModel(color:  Color.fromARGB(255, 57, 59, 189), sound: 'note7.wav'),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: const Text('Tunes', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xff253238),
      ),
      body: Column(
        children: tunes.map((tune) => TuneItem(tune: tune)).toList(),
      ),
    );
  }
}
