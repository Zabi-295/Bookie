class Hotel {
  final int id;
  final String name;
  final String city;
  final double pricePerNight;
  final double rating;
  final List<String> images;
  final String description;
  final String category; // Budget, Luxury, Family

  Hotel({
    required this.id,
    required this.name,
    required this.city,
    required this.pricePerNight,
    required this.rating,
    required this.images,
    required this.description,
    required this.category,
  });
}
