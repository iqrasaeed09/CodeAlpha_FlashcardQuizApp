import 'package:flutter/material.dart';
void main() {
  runApp(const FlashcardApp());
}

class FlashcardApp extends StatelessWidget {
  const FlashcardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flashcard Quiz',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const FlashcardHome(),
    );
  }
}

class Flashcard {
  String question;
  String answer;

  Flashcard({required this.question, required this.answer});
}

class FlashcardHome extends StatefulWidget {
  const FlashcardHome({super.key});

  @override
  State<FlashcardHome> createState() => _FlashcardHomeState();
}

class _FlashcardHomeState extends State<FlashcardHome> {
  List<Flashcard> cards = [
    Flashcard(
      question: 'What is Flutter?',
      answer: 'Flutter is a UI framework by Google.',
    ),
    Flashcard(
      question: 'What is Dart?',
      answer: 'Dart is a programming language.',
    ),
    Flashcard(
      question: 'What is a Widget?',
      answer: 'A widget is a building block of Flutter UI.',
    ),
  ];

  int currentIndex = 0;
  bool showAnswer = false;
 @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flashcard Quiz App'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Flashcard ${currentIndex + 1} of ${cards.length}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            Container(
              width: 320,
              height: 220,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade100,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(
                  showAnswer
                      ? cards[currentIndex].answer
                      : cards[currentIndex].question,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  showAnswer = !showAnswer;
                });
              },
              child: Text(showAnswer ? 'Show Question' : 'Show Answer'),
            ),

            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: currentIndex > 0
                      ? () {
                          setState(() {
                            currentIndex--;
                            showAnswer = false;
                          });
                        }
                      : null,
                  child: const Text('Previous'),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: currentIndex < cards.length - 1
                      ? () {
                          setState(() {
                            currentIndex++;
                            showAnswer = false;
                          });
                        }
                      : null,
                  child: const Text('Next'),
                ),
              ],
            ),

            const SizedBox(height: 25),
            Wrap(
              spacing: 10,
              children: [
                ElevatedButton.icon(
                  onPressed: addCard,
                  icon: const Icon(Icons.add),
                  label: const Text('Add'),
                ),
                ElevatedButton.icon(
                  onPressed: cards.isNotEmpty ? editCard : null,
                  icon: const Icon(Icons.edit),
                  label: const Text('Edit'),
                ),
                ElevatedButton.icon(
                  onPressed: cards.isNotEmpty ? deleteCard : null,
                  icon: const Icon(Icons.delete),
                  label: const Text('Delete'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  void addCard() {
    showCardDialog();
  }
  void editCard() {
    showCardDialog(
      oldQuestion: cards[currentIndex].question,
      oldAnswer: cards[currentIndex].answer,
      isEdit: true,
    );
  }

  void deleteCard() {
    setState(() {
      cards.removeAt(currentIndex);
      showAnswer = false;

      if (cards.isEmpty) {
        currentIndex = 0;
      } else if (currentIndex >= cards.length) {
        currentIndex = cards.length - 1;
      }
    });
  }
  
  void showCardDialog({
    String oldQuestion = '',
    String oldAnswer = '',
    bool isEdit = false,
  }) {
    final questionController = TextEditingController(text: oldQuestion);
    final answerController = TextEditingController(text: oldAnswer);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(isEdit ? 'Edit Flashcard' : 'Add Flashcard'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: questionController,
                decoration: const InputDecoration(
                  labelText: 'Question',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: answerController,
                decoration: const InputDecoration(
                  labelText: 'Answer',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (questionController.text.trim().isEmpty ||
                    answerController.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please enter both question and answer'),
                    ),
                  );
                  return;
                }

                setState(() {
                  if (isEdit) {
                    cards[currentIndex].question =
                        questionController.text.trim();
                    cards[currentIndex].answer =
                        answerController.text.trim();
                  } else {
                    cards.add(
                      Flashcard(
                        question: questionController.text.trim(),
                        answer: answerController.text.trim(),
                      ),
                    );
                    currentIndex = cards.length - 1;
                  }
                  showAnswer = false;
                });

                Navigator.pop(context);
              },
              child: Text(isEdit ? 'Save' : 'Add'),
            ),
          ],
        );
      },
    );
  }
}