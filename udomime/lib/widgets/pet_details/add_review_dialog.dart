import 'package:flutter/material.dart';

class AddReviewDialog extends StatefulWidget {
  const AddReviewDialog({super.key, required this.advertiserName});
  final String advertiserName;

  @override
  State<AddReviewDialog> createState() => _AddReviewDialogState();
}

class _AddReviewDialogState extends State<AddReviewDialog> {
  int _rating = 5;
  late final TextEditingController _commentCtrl;

  @override
  void initState() {
    super.initState();
    _commentCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _commentCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Oceni oglašivača'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Oglašivač: ${widget.advertiserName}'),
            const SizedBox(height: 12),
            DropdownButtonFormField<int>(
              isExpanded: true,
              value: _rating,
              decoration: const InputDecoration(labelText: 'Ocena (1–5)'),
              items: [5, 4, 3, 2, 1]
                  .map(
                    (r) => DropdownMenuItem<int>(
                      value: r,
                      child: Text('$r / 5 ★'),
                    ),
                  )
                  .toList(),
              onChanged: (val) {
                if (val != null) {
                  setState(() => _rating = val);
                }
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _commentCtrl,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Kratak komentar (opciono)',
                hintText: 'npr. Brz i korektan dogovor',
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            FocusScope.of(context).unfocus();
            Navigator.pop(context);
          },
          child: const Text('Otkaži'),
        ),
        FilledButton(
          onPressed: () {
            final commentText = _commentCtrl.text.trim();
            FocusScope.of(context).unfocus();
            Navigator.pop(context, {
              'rating': _rating,
              'comment': commentText,
            });
          },
          child: const Text('Sačuvaj'),
        ),
      ],
    );
  }
}
