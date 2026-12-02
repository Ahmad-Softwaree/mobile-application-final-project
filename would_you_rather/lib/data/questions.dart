import '../models/question.dart';

/// Builds a question. [n] is the number inside the category (1..10),
/// [pctA] is the % of people who picked the first answer.
Question _q(int cat, int n, String a, String b, int pctA) {
  return Question(
    id: cat * 10 + n, // unique id
    categoryId: cat,
    text: 'Would you rather...',
    answers: [
      Answer(id: 1, name: a, percentage: pctA),
      Answer(id: 2, name: b, percentage: 100 - pctA),
    ],
  );
}

final List<Question> allQuestions = [
  // 1 - Food
  _q(1, 1, 'Eat pizza every day for a year', 'Eat burgers every day for a year', 58),
  _q(1, 2, 'Never eat sweets again', 'Never eat salty food again', 34),
  _q(1, 3, 'Only eat spicy food', 'Only eat bland food', 61),
  _q(1, 4, 'Have unlimited ice cream', 'Have unlimited chocolate', 47),
  _q(1, 5, 'Cook every meal yourself', 'Eat at restaurants every meal', 29),
  _q(1, 6, 'Give up bread forever', 'Give up rice forever', 36),
  _q(1, 7, 'Drink only tea', 'Drink only coffee', 52),
  _q(1, 8, 'Eat breakfast for every meal', 'Eat dinner for every meal', 44),
  _q(1, 9, 'Eat a whole lemon', 'Eat a whole raw onion', 49),
  _q(1, 10, 'Have a free meal every day', 'Have a free coffee every day', 71),

  // 2 - Superpowers
  _q(2, 1, 'Be able to fly', 'Be invisible', 64),
  _q(2, 2, 'Read minds', 'Predict the future', 43),
  _q(2, 3, 'Teleport anywhere', 'Stop time', 57),
  _q(2, 4, 'Be super strong', 'Be super fast', 38),
  _q(2, 5, 'Talk to animals', 'Speak every language', 55),
  _q(2, 6, 'Never need sleep', 'Never need food', 62),
  _q(2, 7, 'Breathe underwater', 'Walk through walls', 46),
  _q(2, 8, 'Control fire', 'Control water', 51),
  _q(2, 9, 'Be a genius', 'Be super lucky', 53),
  _q(2, 10, 'Live forever', 'Live one perfect life of 80 years', 41),

  // 3 - Travel
  _q(3, 1, 'Visit the beach', 'Visit the mountains', 56),
  _q(3, 2, 'Travel by plane', 'Travel by train', 60),
  _q(3, 3, 'Live in a big city', 'Live in a quiet village', 48),
  _q(3, 4, 'Travel the world for a year', 'Own your dream home', 52),
  _q(3, 5, 'Visit the past', 'Visit the future', 37),
  _q(3, 6, 'Go on a road trip with friends', 'Go on a trip alone', 83),
  _q(3, 7, 'Live where it is always summer', 'Live where it is always winter', 78),
  _q(3, 8, 'Visit the Moon', 'Visit the bottom of the ocean', 69),
  _q(3, 9, 'Stay in a luxury hotel', 'Sleep in a tent in nature', 45),
  _q(3, 10, 'Never travel again', 'Never use the internet again', 33),

  // 4 - Money
  _q(4, 1, 'Win 1 million dollars today', 'Get 1,000 dollars every week for life', 42),
  _q(4, 2, 'Be rich and lonely', 'Be poor and loved', 18),
  _q(4, 3, 'Have a job you love with low pay', 'Have a job you hate with high pay', 66),
  _q(4, 4, 'Find 100 dollars on the street', 'Get a surprise 100 dollar gift', 54),
  _q(4, 5, 'Never pay for food again', 'Never pay for transport again', 59),
  _q(4, 6, 'Have a private jet', 'Have a private island', 40),
  _q(4, 7, 'Save every penny', 'Spend and enjoy now', 50),
  _q(4, 8, 'Own a small business', 'Work for a big company', 63),
  _q(4, 9, 'Double your salary', 'Work half the hours for the same pay', 35),
  _q(4, 10, 'Have unlimited money but no time', 'Have unlimited time but no money', 32),

  // 5 - Animals
  _q(5, 1, 'Have a dog', 'Have a cat', 51),
  _q(5, 2, 'Fight one horse-sized duck', 'Fight 100 duck-sized horses', 39),
  _q(5, 3, 'Have a pet lion', 'Have a pet dolphin', 44),
  _q(5, 4, 'Be a bird for a day', 'Be a fish for a day', 74),
  _q(5, 5, 'Live with 10 cats', 'Live with 10 dogs', 38),
  _q(5, 6, 'Swim with sharks', 'Sleep in a room full of snakes', 67),
  _q(5, 7, 'Have a talking parrot', 'Have a smart dog', 31),
  _q(5, 8, 'Ride an elephant', 'Ride a horse', 40),
  _q(5, 9, 'Hug a bear', 'Kiss a frog', 27),
  _q(5, 10, 'Be able to fly like an eagle', 'Run like a cheetah', 68),

  // 6 - Technology
  _q(6, 1, 'Lose your phone for a month', 'Lose your computer for a month', 30),
  _q(6, 2, 'Have unlimited internet', 'Have unlimited battery', 57),
  _q(6, 3, 'Never use social media again', 'Never watch videos again', 49),
  _q(6, 4, 'Have a robot that cleans your home', 'Have a robot that cooks for you', 46),
  _q(6, 5, 'Live without games', 'Live without music', 28),
  _q(6, 6, 'Have the newest phone every year', 'Have the fastest laptop forever', 41),
  _q(6, 7, 'Be a famous YouTuber', 'Be a famous programmer', 62),
  _q(6, 8, 'Have a self-driving car', 'Have a flying car', 35),
  _q(6, 9, 'Text only for a year', 'Call only for a year', 55),
  _q(6, 10, 'Know how to build any app', 'Know how to fix any machine', 64),

  // 7 - University
  _q(7, 1, 'Have no exams but many projects', 'Have exams but no projects', 58),
  _q(7, 2, 'Study alone', 'Study in a group', 45),
  _q(7, 3, 'Wake up at 6 AM every day', 'Stay up until 3 AM every day', 31),
  _q(7, 4, 'Have a morning lecture', 'Have an evening lecture', 36),
  _q(7, 5, 'Always get an A with a lot of stress', 'Always get a B with no stress', 40),
  _q(7, 6, 'Write code on paper', 'Take an oral exam', 33),
  _q(7, 7, 'Have a very kind but boring teacher', 'Have a strict but amazing teacher', 43),
  _q(7, 8, 'Have a free printer for life', 'Have free coffee at university for life', 29),
  _q(7, 9, 'Study at night', 'Study in the early morning', 59),
  _q(7, 10, 'Finish university in 2 years', 'Enjoy it for 6 years', 70),

  // 8 - Movies & Games
  _q(8, 1, 'Watch a movie at the cinema', 'Watch a movie at home', 42),
  _q(8, 2, 'Live in a video game', 'Live in a movie', 56),
  _q(8, 3, 'Only play single player games', 'Only play multiplayer games', 37),
  _q(8, 4, 'Be the hero in a movie', 'Be the villain in a movie', 48),
  _q(8, 5, 'Watch a comedy', 'Watch a horror movie', 60),
  _q(8, 6, 'Never play games again', 'Never watch movies again', 39),
  _q(8, 7, 'Have unlimited game money', 'Have unlimited cinema tickets', 65),
  _q(8, 8, 'Be a pro gamer', 'Be a film director', 54),
  _q(8, 9, 'Watch a sequel', 'Watch a brand new movie', 32),
  _q(8, 10, 'Play on a phone only', 'Play on a console only', 26),

  // 9 - Lifestyle
  _q(9, 1, 'Be a morning person', 'Be a night owl', 47),
  _q(9, 2, 'Always be 10 minutes late', 'Always be 20 minutes early', 44),
  _q(9, 3, 'Live with no weekends', 'Live with no holidays', 41),
  _q(9, 4, 'Have a clean room but no free time', 'Have a messy room and lots of free time', 38),
  _q(9, 5, 'Get a perfect body with no effort', 'Get a perfect mind with no effort', 35),
  _q(9, 6, 'Exercise every day', 'Eat healthy every day', 46),
  _q(9, 7, 'Have a big family', 'Have a small circle of close friends', 33),
  _q(9, 8, 'Always have to say what you think', 'Never be able to speak your mind', 72),
  _q(9, 9, 'Live without a car', 'Live without a TV', 52),
  _q(9, 10, 'Be famous', 'Be unknown but happy', 21),

  // 10 - Crazy
  _q(10, 1, 'Have hands for feet', 'Have feet for hands', 45),
  _q(10, 2, 'Sneeze every minute', 'Hiccup every minute', 40),
  _q(10, 3, 'Sing every time you speak', 'Dance every time you walk', 57),
  _q(10, 4, 'Have a tail', 'Have wings that cannot fly', 59),
  _q(10, 5, 'Be tiny like a mouse', 'Be giant like a building', 31),
  _q(10, 6, 'Have everything you touch turn to gold', 'Have everything you touch turn to chocolate', 50),
  _q(10, 7, 'Laugh at every joke', 'Never laugh again', 77),
  _q(10, 8, 'Always speak in rhymes', 'Always whisper', 53),
  _q(10, 9, 'Have a pet dinosaur', 'Have a pet dragon', 36),
  _q(10, 10, 'Wear a clown costume for a week', 'Wear pajamas for a month', 64),
];

/// All questions that belong to one category.
List<Question> questionsOf(int categoryId) {
  return allQuestions.where((q) => q.categoryId == categoryId).toList();
}
