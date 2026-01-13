import '../models/product.dart';

final List<Product> cartItems = [];
final Set<String> wishlistIds = {}; // store product IDs only
final List<String> orderHistory = [];

bool isWishlisted(String productId) => wishlistIds.contains(productId);

void toggleWishlist(String productId) {
  if (wishlistIds.contains(productId)) {
    wishlistIds.remove(productId);
  } else {
    wishlistIds.add(productId);
  }
}
