class OptimizedImage {
  static String optImage(String url) {
    if (url.contains('images.unsplash.com')) {
      return '$url?w=300&h=300&fit=crop';
    }
    return url;
  }
}
