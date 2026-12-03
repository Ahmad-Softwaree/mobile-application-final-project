import '../models/category.dart';

const List<Category> categories = [
  Category(id: 1, name: 'Food'),
  Category(id: 2, name: 'Superpowers'),
  Category(id: 3, name: 'Travel'),
  Category(id: 4, name: 'Money'),
  Category(id: 5, name: 'Animals'),
  Category(id: 6, name: 'Technology'),
  Category(id: 7, name: 'University'),
  Category(id: 8, name: 'Movies & Games'),
  Category(id: 9, name: 'Lifestyle'),
  Category(id: 10, name: 'Crazy'),
];

/// Emoji shown on each category card (kept out of the model on purpose).
const Map<int, String> categoryEmoji = {
  1: '🍕',
  2: '🦸',
  3: '✈️',
  4: '💰',
  5: '🐶',
  6: '📱',
  7: '🎓',
  8: '🎮',
  9: '🏡',
  10: '🤪',
};
