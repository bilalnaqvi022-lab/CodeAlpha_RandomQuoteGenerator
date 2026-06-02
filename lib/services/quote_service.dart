import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;
import '../models/quote.dart';

class QuoteService {
  static const String _zenQuotesUrl = 'https://zenquotes.io/api/random';

  // Fallback quotes in case API fails or no internet
  static const List<Map<String, String>> _fallbackQuotes = [
    {'text': 'The only way to do great work is to love what you do.', 'author': 'Steve Jobs'},
    {'text': 'In the middle of every difficulty lies opportunity.', 'author': 'Albert Einstein'},
    {'text': 'It does not matter how slowly you go as long as you do not stop.', 'author': 'Confucius'},
    {'text': 'Life is what happens when you\'re busy making other plans.', 'author': 'John Lennon'},
    {'text': 'The future belongs to those who believe in the beauty of their dreams.', 'author': 'Eleanor Roosevelt'},
    {'text': 'You miss 100% of the shots you don\'t take.', 'author': 'Wayne Gretzky'},
    {'text': 'Whether you think you can or you think you can\'t, you\'re right.', 'author': 'Henry Ford'},
    {'text': 'The best time to plant a tree was 20 years ago. The second best time is now.', 'author': 'Chinese Proverb'},
    {'text': 'An unexamined life is not worth living.', 'author': 'Socrates'},
    {'text': 'Spread love everywhere you go. Let no one ever come to you without leaving happier.', 'author': 'Mother Teresa'},
    {'text': 'When you reach the end of your rope, tie a knot in it and hang on.', 'author': 'Franklin D. Roosevelt'},
    {'text': 'Always remember that you are absolutely unique. Just like everyone else.', 'author': 'Margaret Mead'},
    {'text': 'Do not go where the path may lead, go instead where there is no path and leave a trail.', 'author': 'Ralph Waldo Emerson'},
    {'text': 'You will face many defeats in life, but never let yourself be defeated.', 'author': 'Maya Angelou'},
    {'text': 'The greatest glory in living lies not in never falling, but in rising every time we fall.', 'author': 'Nelson Mandela'},
    {'text': 'In the end, it\'s not the years in your life that count. It\'s the life in your years.', 'author': 'Abraham Lincoln'},
    {'text': 'Never let the fear of striking out keep you from playing the game.', 'author': 'Babe Ruth'},
    {'text': 'Life is either a daring adventure or nothing at all.', 'author': 'Helen Keller'},
    {'text': 'Many of life\'s failures are people who did not realize how close they were to success when they gave up.', 'author': 'Thomas A. Edison'},
    {'text': 'You have brains in your head. You have feet in your shoes. You can steer yourself any direction you choose.', 'author': 'Dr. Seuss'},
  ];

  Future<Quote> fetchRandomQuote() async {
    try {
      final response = await http
          .get(Uri.parse(_zenQuotesUrl))
          .timeout(const Duration(seconds: 8));

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        if (data.isNotEmpty) {
          return Quote.fromZenQuotes(data[0] as Map<String, dynamic>);
        }
      }
      return _getLocalFallback();
    } catch (_) {
      return _getLocalFallback();
    }
  }

  Quote _getLocalFallback() {
    final random = Random();
    final map = _fallbackQuotes[random.nextInt(_fallbackQuotes.length)];
    return Quote(text: map['text']!, author: map['author']!);
  }
}
