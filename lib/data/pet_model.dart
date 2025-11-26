class PetModel {
  String name = "Pingo";
  int happiness = 50;

  String getPetImage() {
    if (happiness >= 70) return "assets/pet_happy.png";
    if (happiness >= 40) return "assets/pet_normal.png";
    return "assets/pet_sad.png";
  }

  void updateHappiness(int amount) {
    happiness += amount;
    if (happiness > 100) happiness = 100;
    if (happiness < 0) happiness = 0;
  }
}
