import 'package:flutter/foundation.dart';

import '../models/pet_ad_model.dart';

class PetAdsProvider extends ChangeNotifier {
  final List<PetAdModel> _ads =  [
    PetAdModel(
      id: 'pet-1',
      name: 'Maza',
      species: 'Mačka',
      gender: 'Ženka',
      age: 'Mlad',
      location: 'Liman, Novi Sad',
      isUrgent: true,
      isVaccinated: true,
      isChipped: true,
      status: 'Dostupan',
      advertiserName: 'Ana Petrović',
      imageUrl: 'https://images.unsplash.com/photo-1573865526739-10659fec78a5?auto=format&fit=crop&w=1000&q=85',
      description: 'Maza je umiljata i razigrana mačka koja traži svoj stalni dom. Naviknuta je na život u stanu i lepo se slaže sa ljudima.',
      latitude: 45.2396,
      longitude: 19.8297,
    ),
    PetAdModel(
      id: 'pet-2',
      name: 'Laki',
      species: 'Pas',
      gender: 'Mužjak',
      age: 'Štene',
      location: 'Zemun, Beograd',
      isUrgent: false,
      isVaccinated: true,
      isChipped: false,
      status: 'Dostupan',
      advertiserName: 'Miloš Jovanović',
      imageUrl: 'https://images.unsplash.com/photo-1552053831-71594a27632d?auto=format&fit=crop&w=1000&q=85',
      description: 'Laki je veseo i druželjubiv pas. Voli šetnje, igru i društvo, a spreman je da upozna svoju novu porodicu.',
      latitude: 44.8447,
      longitude: 20.4012,
    ),
    PetAdModel(
      id: 'pet-3',
      name: 'Luna',
      species: 'Pas',
      gender: 'Ženka',
      age: 'Odrastao',
      location: 'Vračar, Beograd',
      isUrgent: true,
      isVaccinated: true,
      isChipped: true,
      status: 'Dostupan',
      advertiserName: 'Jelena Ilić',
      imageUrl: 'https://images.unsplash.com/photo-1517849845537-4d257902454a?auto=format&fit=crop&w=1000&q=85',
      description: 'Luna je mirna, nežna i privržena. Traži dom u kom će imati vremena za šetnje i puno pažnje.',
      latitude: 44.8008,
      longitude: 20.4754,
    ),
    PetAdModel(
      id: 'pet-4',
      name: 'Piksi',
      species: 'Mačka',
      gender: 'Mužjak',
      age: 'Senior',
      location: 'Niš',
      isUrgent: false,
      isVaccinated: false,
      isChipped: false,
      status: 'Dostupan',
      advertiserName: 'Udruženje Šapica',
      imageUrl: 'https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?auto=format&fit=crop&w=1000&q=85',
      description: 'Piksi je nežan mačak koji uživa u mirnom domu i maženju. Odlično bi se uklopio kod osobe koja želi vernog saputnika.',
      latitude: 43.3209,
      longitude: 21.8958,
    ),
    PetAdModel(
      id: 'pet-5',
      name: 'Boni',
      species: 'Pas',
      gender: 'Ženka',
      age: 'Mlad',
      location: 'Subotica',
      isUrgent: false,
      isVaccinated: true,
      isChipped: true,
      status: 'Dostupan',
      advertiserName: 'Ivana Savić',
      imageUrl: 'https://images.unsplash.com/photo-1518717758536-85ae29035b6d?auto=format&fit=crop&w=1000&q=85',
      description: 'Boni je pametna i energična mlada kujica. Rado uči nove stvari i obožava boravak napolju.',
      latitude: 46.1000,
      longitude: 19.6650,
    ),
  ];
  String _search = '';
  String? _species, _gender, _age, _location;
  bool _urgentOnly = false;
  List<PetAdModel> get ads => List.unmodifiable(_ads);
  String? get species => _species;
  String? get gender => _gender;
  String? get age => _age;
  String? get location => _location;
  bool get urgentOnly => _urgentOnly;
    List<PetAdModel> get filteredAds {
    final q = _search.trim().toLowerCase();
    return _ads
        .where((pet) {
          if (pet.status == 'Na čekanju') return false;

          final searchable =
              '${pet.name} ${pet.species} ${pet.location} ${pet.advertiserName}'
                  .toLowerCase();
          return (q.isEmpty || searchable.contains(q)) &&
              (_species == null || pet.species == _species) &&
              (_gender == null || pet.gender == _gender) &&
              (_age == null || pet.age == _age) &&
              (_location == null || pet.location.contains(_location!)) &&
              (!_urgentOnly || pet.isUrgent);
        })
        .toList(growable: false);
  }

  PetAdModel? findById(String id) {
    for (final pet in _ads) {
      if (pet.id == id) return pet;
    }
    return null;
  }

  void setSearch(String value) {
    _search = value;
    notifyListeners();
  }

  void setSpecies(String? value) {
    _species = value;
    notifyListeners();
  }

  void setGender(String? value) {
    _gender = value;
    notifyListeners();
  }

  void setAge(String? value) {
    _age = value;
    notifyListeners();
  }

  void setLocation(String? value) {
    _location = value;
    notifyListeners();
  }

  void setUrgentOnly(bool value) {
    _urgentOnly = value;
    notifyListeners();
  }

  void resetFilters() {
    _search = '';
    _species = _gender = _age = _location = null;
    _urgentOnly = false;
    notifyListeners();
  }
  void addAd(PetAdModel ad) {
  _ads.insert(0, ad);
  notifyListeners();
}

void deleteAd(String id) {
    _ads.removeWhere((pet) => pet.id == id);
    notifyListeners();
  }

  void updateAdStatus(String id, String newStatus) {
    final index = _ads.indexWhere((pet) => pet.id == id);
    if (index == -1) return;

    final old = _ads[index];
    _ads[index] = PetAdModel(
      id: old.id,
      name: old.name,
      species: old.species,
      gender: old.gender,
      age: old.age,
      location: old.location,
      isUrgent: old.isUrgent,
      isVaccinated: old.isVaccinated,
      isChipped: old.isChipped,
      status: newStatus,
      advertiserName: old.advertiserName,
      imageUrl: old.imageUrl,
      description: old.description,
      latitude: old.latitude,
      longitude: old.longitude,
    );
    notifyListeners();
  }

  void toggleAdUrgent(String id) {
    final index = _ads.indexWhere((pet) => pet.id == id);
    if (index == -1) return;

    final old = _ads[index];
    _ads[index] = PetAdModel(
      id: old.id,
      name: old.name,
      species: old.species,
      gender: old.gender,
      age: old.age,
      location: old.location,
      isUrgent: !old.isUrgent,
      isVaccinated: old.isVaccinated,
      isChipped: old.isChipped,
      status: old.status,
      advertiserName: old.advertiserName,
      imageUrl: old.imageUrl,
      description: old.description,
      latitude: old.latitude,
      longitude: old.longitude,
    );
    notifyListeners();
  }

  void approveAd(String id) {
    updateAdStatus(id, 'Dostupan');
  }

  void rejectAd(String id) {
    deleteAd(id);
  }

    void updateAd({
    required String id,
    required String name,
    required String location,
    required String description,
  }) {
    final index = _ads.indexWhere((pet) => pet.id == id);
    if (index == -1) return;

    final old = _ads[index];
    _ads[index] = PetAdModel(
      id: old.id,
      name: name,
      species: old.species,
      gender: old.gender,
      age: old.age,
      location: location,
      isUrgent: old.isUrgent,
      isVaccinated: old.isVaccinated,
      isChipped: old.isChipped,
      status: old.status,
      advertiserName: old.advertiserName,
      imageUrl: old.imageUrl,
      description: description,
      latitude: old.latitude,
      longitude: old.longitude,
    );
    notifyListeners();
  }

}
