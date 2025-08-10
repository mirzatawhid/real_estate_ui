class HouseModel {
  final String id;
  final String title;
  final String location;
  final String price;
  final String image;
  final int bedrooms;
  final int bathrooms;
  final String? distance;
  final String description;
  final String owner;
  final List<String>? gallery;

  HouseModel({
    required this.id,
    required this.title,
    required this.location,
    required this.price,
    required this.image,
    required this.bedrooms,
    required this.bathrooms,
    this.distance,
    this.gallery,
    required this.description,
    required this.owner,
  });

  // simple factory for demo
  factory HouseModel.sample1() => HouseModel(
    id: '1',
    title: 'Dreamsville House',
    location: 'Jl. Sultan Iskandar Muda',
    price: 'Rp. 2.500.000.000 / Year',
    image: 'assets/images/house1.png',
    bedrooms: 6,
    bathrooms: 4,
    distance: '1.8 km',
    description: 'The 3 level house has a modern design, has a large pool and a garage that fits up to four cars.This spacious three-bedroom flat is situated in a quiet residential area, close to local schools and parks. It boasts a newly renovated kitchen, two bathrooms, and a large living room with plenty of natural light. The building offers a fitness center and 24/7 security.',
    owner: 'Garry Allen',
    gallery: [
        'assets/images/gallery1.jpg',
        'assets/images/gallery2.jpg',
        'assets/images/gallery3.jpg',
        'assets/images/gallery4.jpg',
        'assets/images/gallery5.jpg',
    ]
  );
}
