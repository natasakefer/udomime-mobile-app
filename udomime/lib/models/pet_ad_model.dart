class PetAdModel {
  const PetAdModel({
    required this.id,
    required this.name,
    required this.species,
    required this.gender,
    required this.age,
    required this.location,
    required this.isUrgent,
    required this.isVaccinated,
    required this.isChipped,
    required this.status,
    required this.advertiserName,
    required this.imageUrl,
    required this.description,
    required this.latitude,
    required this.longitude,
  });
  final String id,
      name,
      species,
      gender,
      age,
      location,
      status,
      advertiserName,
      imageUrl,
      description;
  final bool isUrgent, isVaccinated, isChipped;
  final double latitude, longitude;
}
