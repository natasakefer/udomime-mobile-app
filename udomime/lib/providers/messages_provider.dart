import 'package:flutter/foundation.dart';

import '../models/chat_message_model.dart';
import '../models/pet_ad_model.dart';

class MessagesProvider extends ChangeNotifier {
  final List<AdoptionThread> _threads = [
    AdoptionThread(
      id: 'thread-1',
      petId: 'pet-1',
      petName: 'Maza',
      petSpecies: 'Mačka',
      petLocation: 'Liman, Novi Sad',
      advertiserName: 'Ana Petrović',
      messages: [
        const ChatMessage(
          id: 'm-1',
          senderName: 'Nataša Kefer',
          text: 'Dobar dan, zanima me udomljavanje Mace. Da li je i dalje dostupna?',
          timeLabel: '14:10',
          isMine: true,
        ),
        const ChatMessage(
          id: 'm-2',
          senderName: 'Ana Petrović',
          text: 'Dobar dan, jeste. Maza je naviknuta na stan, možemo da se dogovorimo da je upoznate.',
          timeLabel: '14:14',
          isMine: false,
        ),
      ],
    ),
    AdoptionThread(
      id: 'thread-2',
      petId: 'pet-2',
      petName: 'Laki',
      petSpecies: 'Pas',
      petLocation: 'Zemun, Beograd',
      advertiserName: 'Miloš Jovanović',
      messages: [
        const ChatMessage(
          id: 'm-3',
          senderName: 'Nataša Kefer',
          text: 'Zdravo, kakav je Laki sa drugim psima u šetnji?',
          timeLabel: 'Juče',
          isMine: true,
        ),
        const ChatMessage(
          id: 'm-4',
          senderName: 'Miloš Jovanović',
          text: 'Vrlo druželjubiv i razigran, lepo reaguje na druge pse.',
          timeLabel: 'Juče',
          isMine: false,
        ),
      ],
    ),
  ];

  String? _selectedThreadId;

  List<AdoptionThread> get threads => List.unmodifiable(_threads);

  AdoptionThread? get selectedThread {
    if (_threads.isEmpty) return null;
    for (final thread in _threads) {
      if (thread.id == _selectedThreadId) return thread;
    }
    return _threads.first;
  }

  void selectThread(String threadId) {
    _selectedThreadId = threadId;
    notifyListeners();
  }

  String openOrCreateThreadForPet(
    PetAdModel pet, {
    String currentUserName = 'Nataša Kefer',
  }) {
    for (final thread in _threads) {
      if (thread.petId == pet.id) {
        _selectedThreadId = thread.id;
        notifyListeners();
        return thread.id;
      }
    }

    final newThread = AdoptionThread(
      id: 'thread-${DateTime.now().millisecondsSinceEpoch}',
      petId: pet.id,
      petName: pet.name,
      petSpecies: pet.species,
      petLocation: pet.location,
      advertiserName: pet.advertiserName,
      messages: [
        ChatMessage(
          id: 'msg-${DateTime.now().millisecondsSinceEpoch}',
          senderName: currentUserName,
          text: 'Dobar dan, pišem u vezi oglasa za ${pet.name}.',
          timeLabel: _currentTimeLabel(),
          isMine: true,
        ),
      ],
    );

    _threads.insert(0, newThread);
    _selectedThreadId = newThread.id;
    notifyListeners();
    return newThread.id;
  }

  void sendMessage(
    String threadId,
    String text, {
    String senderName = 'Nataša Kefer',
  }) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    final index = _threads.indexWhere((t) => t.id == threadId);
    if (index == -1) return;

    final updatedMessages = [
      ..._threads[index].messages,
      ChatMessage(
        id: 'msg-${DateTime.now().microsecondsSinceEpoch}',
        senderName: senderName,
        text: trimmed,
        timeLabel: _currentTimeLabel(),
        isMine: true,
      ),
    ];

    _threads[index] = _threads[index].copyWith(messages: updatedMessages);
    notifyListeners();
  }

  String _currentTimeLabel() {
    final now = DateTime.now();
    final hh = now.hour.toString().padLeft(2, '0');
    final mm = now.minute.toString().padLeft(2, '0');
    return '$hh:$mm';
  }

  AdoptionThread? threadById(String threadId) {
  for (final thread in _threads) {
    if (thread.id == threadId) return thread;
  }
  return null;
}

}
