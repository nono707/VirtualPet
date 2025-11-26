import 'package:flutter/material.dart';
import '../data/pet_model.dart';
import '../data/puzzle_data.dart';
import '../widgets/pet_image.dart';
import '../widgets/puzzle_button.dart';

class VirtualPetPage extends StatefulWidget {
  @override
  State<VirtualPetPage> createState() => _VirtualPetPageState();
}

class _VirtualPetPageState extends State<VirtualPetPage> {
  PetModel pet = PetModel();

  void openPuzzle(int index) {
    TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          backgroundColor: Color(0xfffee3ff),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text("Puzzle Time!"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                puzzleQuestions[index],
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: controller,
                decoration: InputDecoration(
                  hintText: "Type your answer...",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              )
            ],
          ),
          actions: [
            TextButton(
              child: const Text("Submit"),
              onPressed: () {
                String answer = controller.text.trim().toLowerCase();

                if (answer == puzzleAnswers[index]) {
                  pet.updateHappiness(15);
                  Navigator.pop(context);
                  showMessage("Correct! +15 happiness");
                } else {
                  pet.updateHappiness(-10);
                  Navigator.pop(context);
                  showMessage("Wrong! -10 happiness");
                }

                setState(() {});
              },
            ),
          ],
        );
      },
    );
  }

  void showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor:
            pet.happiness >= 50 ? Colors.pink : Colors.redAccent,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("${pet.name} • Happiness ${pet.happiness}%"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),

          PetImage(imagePath: pet.getPetImage()),

          const SizedBox(height: 10),
          Text(
            pet.name,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.pink,
            ),
          ),

          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: LinearProgressIndicator(
              minHeight: 12,
              value: pet.happiness / 100,
              color: Colors.pink,
              backgroundColor: Colors.pink.shade100,
            ),
          ),

          const SizedBox(height: 25),
          const Text(
            "Solve puzzles to make your pet happy!",
            style: TextStyle(fontSize: 18),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: ListView.builder(
              itemCount: puzzleQuestions.length,
              itemBuilder: (_, index) {
                return PuzzleButton(
                  index: index,
                  onPressed: () => openPuzzle(index),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
