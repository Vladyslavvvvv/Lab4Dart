class Pryjom {
  String day;
  int shift;
  int visitors;

  Pryjom(this.day, this.shift, this.visitors);

  @override
  String toString() => "День: $day, Зміна: $shift, Відвідувачів: $visitors";
}

class SpecialPryjom extends Pryjom {
  String note;

  SpecialPryjom(String day, int shift, int visitors, this.note)
    : super(day, shift, visitors);

  @override
  String toString() =>
      "День: $day, Зміна: $shift, Відвідувачів: $visitors, Примітка: $note";
}

class Doctor<T> {
  String surname;
  String speciality;
  Map<T, Pryjom> pryjomy = {};

  Doctor(this.surname, this.speciality);

  // 1) generic-метод додавання прийому
  void addPryjom<U extends T>(U id, Pryjom p) {
    pryjomy[id] = p;
  }

  // 2) generic-метод підрахунку відвідувачів
  U totalVisitors<U extends num>() {
    int sum = 0;
    pryjomy.forEach((key, p) => sum += p.visitors);
    if (U == double) return sum.toDouble() as U;
    return sum as U;
  }

  // 3) generic-метод пошуку прийому з мінімальною кількістю відвідувачів
  U minVisitorsPryjom<U>() {
    if (pryjomy.isEmpty) throw Exception("Немає прийомів");
    Pryjom minP = pryjomy.values.reduce(
      (a, b) => a.visitors < b.visitors ? a : b,
    );
    return minP as U;
  }

  int surnameLength() => surname.length;

  @override
  String toString() =>
      "Лікар: $surname, Фах: $speciality, Кількість прийомів: ${pryjomy.length}";
}

void main() {
  // === Лікар з ключами String ===
  Doctor<String> doctorStr = Doctor("Петренко", "Терапевт");

  doctorStr.addPryjom("p1", Pryjom("Понеділок", 1, 7));
  doctorStr.addPryjom("p2", Pryjom("Середа", 2, 9));
  doctorStr.addPryjom("p3", Pryjom("П’ятниця", 1, 3));

  print("=== Doctor<String> ===");
  print(doctorStr);
  print("Загальна кількість відвідувачів: ${doctorStr.totalVisitors<int>()}");
  print("Мінімальний прийом: ${doctorStr.minVisitorsPryjom<Pryjom>()}");
  print("Довжина прізвища: ${doctorStr.surnameLength()}\n");

  // === Лікар з ключами int ===
  Doctor<int> doctorInt = Doctor("Іваненко", "Хірург");

  doctorInt.addPryjom(1, SpecialPryjom("Вівторок", 1, 12, "Sp1"));
  doctorInt.addPryjom(2, SpecialPryjom("Четвер", 2, 7, "Sp2"));
  doctorInt.addPryjom(3, SpecialPryjom("П’ятниця", 1, 9, "Sp3"));

  print("=== Doctor<int> ===");
  print(doctorInt);
  print(
    "Загальна кількість відвідувачів: ${doctorInt.totalVisitors<double>()}",
  );
  print("Мінімальний прийом: ${doctorInt.minVisitorsPryjom<SpecialPryjom>()}");
  print("Довжина прізвища: ${doctorInt.surnameLength()}");
}
