class Product {
  final String id;
  final String name;
  final String origin;
  final double price;

  final String description;
  final String? imagePath;

  final bool isNewArrival;

  // NEW: AR overlay image (PNG with transparent background)
  // Optional so it does NOT break existing logic
  final String? arOverlayImage;

  final List<String> orderHistory = [];

  Product({
    required this.id,
    required this.name,
    required this.origin,
    required this.price,
    required this.description,
    this.imagePath,
    this.arOverlayImage, 
    this.isNewArrival = false, // default
  });
}
