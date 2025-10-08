import 'package:flutter/material.dart';
import '../model/text_item.dart';


class TextCard extends StatelessWidget {
  final TextItem item;
  final VoidCallback onDelete;
  final VoidCallback onShare;

  const TextCard({
    super.key,
    required this.item,
    required this.onDelete,
    required this.onShare,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        title: Text(item.text, maxLines: 2, overflow: TextOverflow.ellipsis),
        subtitle: Text(item.time.toString()),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(icon: const Icon(Icons.share), onPressed: onShare),
            IconButton(icon: const Icon(Icons.delete), onPressed: onDelete),
          ],
        ),
      ),
    );
  }
}
