import 'package:flutter/material.dart';

class ReportAdDialog extends StatefulWidget {
  const ReportAdDialog({super.key, required this.adName});
  final String adName;

  @override
  State<ReportAdDialog> createState() => _ReportAdDialogState();
}

class _ReportAdDialogState extends State<ReportAdDialog> {
  static const List<String> _reasons = [
    'Netačne informacije o ljubimcu',
    'Neprimeren ili uvredljiv sadržaj',
    'Sumnja na prevaru / zloupotrebu',
    'Duplikat oglasa',
  ];

  String _selectedReason = _reasons.first;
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
      title: const Text('Prijavi oglas'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Oglas: ${widget.adName}'),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              isExpanded: true,
              value: _selectedReason,
              decoration: const InputDecoration(labelText: 'Razlog prijave'),
              items: _reasons
                  .map(
                    (r) => DropdownMenuItem<String>(
                      value: r,
                      child: Text(
                        r,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (val) {
                if (val != null) {
                  setState(() => _selectedReason = val);
                }
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _commentCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Dodatni komentar (opciono)',
                hintText: 'Opišite ukratko problem...',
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
              'reason': _selectedReason,
              'comment': commentText,
            });
          },
          child: const Text('Pošalji prijavu'),
        ),
      ],
    );
  }
}
