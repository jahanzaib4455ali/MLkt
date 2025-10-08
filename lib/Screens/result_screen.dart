import 'dart:io';
import 'package:flutter/material.dart';
import '../model/text_item.dart';
import '../services/ocr_service.dart';
import '../services/hive_service.dart';


class ResultScreen extends StatefulWidget {
  final File imageFile;
  const ResultScreen({required this.imageFile, super.key});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  String extractedText = "";
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _processImage();
  }

  Future<void> _processImage() async {
    final text = await OcrService.processImage(widget.imageFile);
    setState(() {
      extractedText = text;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Extracted Text")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(child: Text(extractedText)),
      ),
      floatingActionButton: loading
          ? null
          : FloatingActionButton.extended(
        icon: const Icon(Icons.save),
        label: const Text("Save"),
        onPressed: () {
          HiveService.addText(
            TextItem(text: extractedText, time: DateTime.now()),
          );
          Navigator.pop(context);
        },
      ),
    );
  }
}
