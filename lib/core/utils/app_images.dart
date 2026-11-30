/// Asset paths of the raster images. Use these constants instead of hardcoded strings.
class ImagePath {
  // Private constructor to prevent instantiation
  ImagePath._();
  // Base directory path for all image assets
  static const String asset = 'assets/images/';
  static const String profileAvatar = '${asset}profile_avatar.jpg';
  // Mock vehicle photos, until vehicles come from the backend
  static const String vehicleBmw = '${asset}vehicle_bmw.jpg';
  static const String vehicleToyota = '${asset}vehicle_toyota.jpg';
}
