class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.senderName,
    required this.text,
    required this.timeLabel,
    required this.isMine,
  });

  final String id;
  final String senderName;
  final String text;
  final String timeLabel;
  final bool isMine;
}

class AdoptionThread {
  const AdoptionThread({
    required this.id,
    required this.petId,
    required this.petName,
    required this.petSpecies,
    required this.petLocation,
    required this.advertiserName,
    required this.messages,
  });

  final String id;
  final String petId;
  final String petName;
  final String petSpecies;
  final String petLocation;
  final String advertiserName;
  final List<ChatMessage> messages;

  ChatMessage? get lastMessage => messages.isEmpty ? null : messages.last;

  AdoptionThread copyWith({List<ChatMessage>? messages}) {
    return AdoptionThread(
      id: id,
      petId: petId,
      petName: petName,
      petSpecies: petSpecies,
      petLocation: petLocation,
      advertiserName: advertiserName,
      messages: messages ?? this.messages,
    );
  }
}
