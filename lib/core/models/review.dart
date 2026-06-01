class Review {
  const Review({
    required this.id,
    required this.author,
    required this.rating,
    required this.comment,
    required this.timeAgo,
  });

  final String id;
  final String author;
  final double rating;
  final String comment;
  final String timeAgo;
}
