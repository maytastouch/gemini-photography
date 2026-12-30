/// A client review featured on the editorial storefront.
class Testimonial {
  const Testimonial({
    required this.id,
    required this.quote,
    required this.clientName,
    required this.sessionType,
    required this.location,
  });

  final String id;
  final String quote;
  final String clientName;
  final String sessionType;
  final String location;
}
