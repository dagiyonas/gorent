class Car {
  const Car({required this.name, required this.location, required this.price, required this.status});

  final String name;
  final String location;
  final int price;
  final String status;
}

const sampleCars = [
  Car(name: 'Tesla Model 3', location: 'Downtown', price: 74, status: 'Available'),
  Car(name: 'Toyota RAV4', location: 'Airport', price: 62, status: 'Available'),
  Car(name: 'Honda Civic', location: 'Westside', price: 48, status: 'Popular'),
];
