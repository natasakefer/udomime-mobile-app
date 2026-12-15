import 'package:flutter/material.dart';

import '../../models/pet_ad_model.dart';

class EditMyAdDialog extends StatefulWidget {
  const EditMyAdDialog({super.key, required this.pet});

  final PetAdModel pet;

  @override
  State<EditMyAdDialog> createState() => _EditMyAdDialogState();
}

class _EditMyAdDialogState extends State<EditMyAdDialog> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _locationCtrl;
  late final TextEditingController _descCtrl;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.pet.name);
    _locationCtrl = TextEditingController(text: widget.pet.location);
    _descCtrl = TextEditingController(text: widget.pet.description);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _locationCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Izmeni oglas'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(labelText: 'Ime ljubimca'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _locationCtrl,
              decoration: const InputDecoration(labelText: 'Lokacija'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _descCtrl,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Opis'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Otkaži'),
        ),
        FilledButton(
          onPressed: () {
            FocusScope.of(context).unfocus();
            Navigator.pop(context, {
              'name': _nameCtrl.text,
              'location': _locationCtrl.text,
              'description': _descCtrl.text,
            });
          },
          child: const Text('Sačuvaj'),
        ),
      ],
    );
  }
}
