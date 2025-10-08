import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:share_plus/share_plus.dart';


import '../services/hive_service.dart';
import '../widgets/text_card.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final box = Hive.box('texts');

    return Scaffold(
      appBar: AppBar(title: const Text("History")),
      body: ValueListenableBuilder(
        valueListenable: box.listenable(),
        builder: (context, Box box, _) {
          final texts = HiveService.getAllTexts();
          if (texts.isEmpty) {
            return const Center(child: Text("No saved texts yet."));
          }
          return ListView.builder(
            itemCount: texts.length,
            itemBuilder: (context, index) {
              final item = texts[index];
              return TextCard(
                item: item,
                onDelete: () => HiveService.deleteText(index),
                onShare: () => Share.share(item.text),
              );
            },
          );
        },
      ),
    );
  }
}
