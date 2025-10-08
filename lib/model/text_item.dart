class TextItem {
  final String text;
  final DateTime time;

  TextItem({required this.text, required this.time});

  Map<String, dynamic> toJson() => {
    'text': text,
    'time': time.toIso8601String(),
  };

  factory TextItem.fromJson(Map<String, dynamic> json) {
    return TextItem(
      text: json['text'],
      time: DateTime.parse(json['time']),
    );
  }
}
