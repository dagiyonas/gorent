class Car {
  const Car({
    required this.name,
    required this.location,
    required this.price,
    required this.status,
    this.category = 'Sedan',
    this.year = 2022,
    this.description = 'A comfortable car for everyday trips around Addis Ababa.',
    this.ownerName = 'GoRent owner',
    this.ownerRating = 4.8,
    this.rating = 4.7,
    this.reviewCount = 12,
    this.seats = 5,
    this.transmission = 'Automatic',
  });

  final String name;
  final String location;
  final int price;
  final String status;
  final String category;
  final int year;
  final String description;
  final String ownerName;
  final double ownerRating;
  final double rating;
  final int reviewCount;
  final int seats;
  final String transmission;
}

const sampleCars = [
  Car(name: 'Toyota Corolla', location: 'Bole', price: 48, status: 'Available', category: 'Sedan', year: 2022, ownerName: 'Marta Tesfaye', rating: 4.8, reviewCount: 18),
  Car(name: 'Toyota RAV4', location: 'Kazanchis', price: 72, status: 'Available', category: 'SUV', year: 2023, ownerName: 'Dawit Bekele', rating: 4.9, reviewCount: 24),
  Car(name: 'Honda Civic', location: 'Piassa', price: 55, status: 'Popular', category: 'Sedan', year: 2021, ownerName: 'Liya Alemu', rating: 4.6, reviewCount: 11),
  Car(name: 'Hyundai Tucson', location: 'Megenagna', price: 68, status: 'Available', category: 'SUV', year: 2022, ownerName: 'Samuel Girma', rating: 4.7, reviewCount: 15),
  Car(name: 'Nissan X-Trail', location: 'CMC', price: 80, status: 'Available', category: 'SUV', year: 2023, ownerName: 'Hana Worku', rating: 4.9, reviewCount: 9),
  Car(name: 'Suzuki Swift', location: 'Gerji', price: 39, status: 'Limited', category: 'Compact', year: 2020, ownerName: 'Abel Tadesse', rating: 4.5, reviewCount: 8),
];
