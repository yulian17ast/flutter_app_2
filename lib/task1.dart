void main() {
  /*
  // ===== СПИСКИ (List) =====
  // Список — упорядоченный набор элементов. Индексы начинаются с 0.
  List<String> celebrities = [
    "Taylor Swift",   // индекс 0
    "Cameron Diaz",   // индекс 1
    "Kayrat Nurtas",  // индекс 2
    "Keanu Reeves",   // индекс 3
  ];

  print(celebrities);        // вывод всего списка в квадратных скобках
  print(celebrities.first);  // первый элемент
  print(celebrities.last);   // последний элемент
  // print(celebrities.length); // количество элементов
  print(celebrities[2]);     // элемент по индексу
  // print(celebrities.isEmpty);    // проверяем, пустой ли наш список
  // print(celebrities.isNotEmpty); // проверяем, не пустой ли наш список

  print(celebrities.contains("Kayrat Nurtas")); // проверка наличия: true / false
  print(celebrities.indexOf("Kayrat Nurtas"));  // индекс элемента (-1, если его нет)
  print(celebrities.join(", "));                // объединение элементов в строку через запятую

  celebrities.add("Nurlan Onerbay");    // добавить в конец
  print(celebrities.join(", "));

  celebrities.insert(0, "Jason Huang"); // вставить по индексу 0 (на первое место)
  print(celebrities.join(", "));

  celebrities.insert(1, "Alice Huang"); // вставить по индексу 1 (на второе место)
  print(celebrities.join(", "));

  celebrities.remove("Cameron Diaz");   // удалить по значению
  print(celebrities.join(", "));

  celebrities.removeAt(0);              // удалить по индексу
  print(celebrities.join(", "));

  celebrities.removeLast();             // удалить последний элемент
  print(celebrities.join(", "));

  celebrities.clear();                  // очистить список, удалить всё
  print(celebrities.join(", "));        // пустая строка

  celebrities.add("Nurlan Onerbay");    // список снова можно заполнять
  print(celebrities.join(", "));

  celebrities.addAll(["Kayrat Nurtas", "Angelina Jolie", "Xavier Milley"]); // добавить несколько элементов сразу
  print(celebrities.join(", "));

  // ===== СЛОВАРИ (Map) =====
  // Map хранит пары «ключ: значение». Здесь ключ — товар (String), значение — цена (int).
  Map<String, int> prices = {"Хлеб": 290, "Молоко": 800, "Яблоки": 950};
  print(prices); // вывод всего словаря в фигурных скобках
}
*/

  // 1. список из 5 городов Казахстана
  List<String> cities = [
    'Алматы',
    'Шымкент',
    'Караганда',
    'Актобе',
    'Павлодар',
  ];
  print('Весь список: $cities');
  print('Первый город: ${cities.first}'); // или cities[0]
  print('Последний город: ${cities.last}'); // или cities[cities.length - 1]
  print('Количество городов: ${cities.length}');

  // 2. Операции со списком: добавление, вставка, удаление
  cities.add('Костанай');
  cities.insert(0, 'Астана');
  cities.remove('Павлодар');
  print('Новый список: $cities');

  // 3. Проверяем, есть ли Шымкент, и находим его индекс
  bool hasShymkent = cities.contains('Шымкент'); // проверка наличия элемента
  int index = cities.indexOf('Шымкент'); // нахождение индекса элемента
  print('Есть ли Шымкент: $hasShymkent');
  print('Индекс Шымкента: $index');

  // 4. Список оценок: заменяем 75 на 80 и считаем сумму через индексы
  List<int> grades = [90, 75, 100];
  grades[1] = 80; // 75 стоит под индексом 1
  int sum = grades[0] + grades[1] + grades[2];
  print('Оценки: $grades');
  print('Сумма: $sum');
}
