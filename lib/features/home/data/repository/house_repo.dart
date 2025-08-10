import '../models/house_model.dart';

class HouseRepository {
  List<String> getLocations() {
    return ['Jakarta', 'Bandung', 'Surabaya'];
  }

  List<HouseModel> getHousesNearYou() {
    return [
      HouseModel.sample1(),
      HouseModel(
        id: '2',
        title: 'Ascot House',
        location: 'Jl. Cilandak',
        price: 'Rp. 2.200.000.000 / Year',
        image: 'assets/images/house2.jpg',
        bedrooms: 5,
        bathrooms: 3,
        distance: '2.4 km',
        description:
        'Charming one-bedroom flat with open-plan living area and balcony.',
        owner: 'Garry Allen',
      ),
    ];
  }

  List<HouseModel> getBestForYou() {
    return [
      HouseModel(
        id: '3',
        title: 'Orchard House',
        location: 'Jakarta',
        price: 'Rp. 2.500.000.000 / Year',
        image: 'assets/images/house3.jpg',
        bedrooms: 6,
        bathrooms: 4,
        description:
        'Modern architecture with open-plan living, natural light, and a spacious backyard.',
        owner: 'IRD Foundation',
      ),
      HouseModel(
        id: '4',
        title: 'The Hollies House',
        location: 'Jakarta',
        price: 'Rp. 2.000.000.000 / Year',
        image: 'assets/images/house4.jpg',
        bedrooms: 5,
        bathrooms: 2,
        description:
        'Cozy family home in a quiet neighborhood, close to parks and schools.',
        owner: 'IDR Foundation',
      ),
    ];
  }
}