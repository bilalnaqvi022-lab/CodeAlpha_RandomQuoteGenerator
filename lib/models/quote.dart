class Quote {
  final String text;
  final String author;

  const Quote({required this.text, required this.author});

  factory Quote.fromZenQuotes(Map<String, dynamic> json) {
    return Quote(
      text: json['q'] as String? ?? '',
      author: json['a'] as String? ?? 'Unknown',
    );
  }

  factory Quote.fromFallback(Map<String, dynamic> json) {
    return Quote(
      text: json['text'] as String? ?? '',
      author: json['author'] as String? ?? 'Unknown',
    );
  }
}
