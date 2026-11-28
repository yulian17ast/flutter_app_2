// ДЗ к уроку 22.11.2026: циклы, анонимные функции, методы списков.

void main() {
  final ages = [5, 7, 30, 41, 60, 72];

  // ───────────── 1. Классический цикл for по индексу ─────────────
  var total = 0;
  for (int i = 0; i < ages.length; i++) {
    total += ages[i]; // обращаемся к элементу по индексу
  }
  print('Сумма возрастов (for по индексу): $total'); // 215

  // ───────────── 2. for-in (короткий современный for) ─────────────
  var totalIn = 0;
  for (final age in ages) {
    totalIn += age;
  }
  print('Сумма возрастов (for-in): $totalIn'); // 215

  // ───────────── 3. continue — пропустить одну итерацию ─────────────
  var withoutIndex2 = 0;
  for (int i = 0; i < ages.length; i++) {
    if (i == 2) continue; // пропускаем элемент с индексом 2 (это 30)
    withoutIndex2 += ages[i];
  }
  print('Сумма без элемента с индексом 2 (continue): $withoutIndex2'); // 185

  // ───────────── 4. break — прервать весь цикл ─────────────
  var untilIndex3 = 0;
  for (int i = 0; i < ages.length; i++) {
    if (i == 2) continue;
    if (i == 3) break; // дальше цикл не идёт вообще
    untilIndex3 += ages[i];
  }
  print(
    'Сумма до индекса 3, без индекса 2 (break + continue): $untilIndex3',
  ); // 12

  // ───────────── 5. Обычная функция vs анонимная в переменной ─────────────
  print('Обычная функция: ${sumAges(ages)}');

  // Анонимная функция (без имени), присвоенная переменной.
  // Это присваивание, поэтому стоит "=" и в конце ";".
  var sumAgesAnon = (List<int> list) {
    var t = 0;
    for (final a in list) {
      t += a;
    }
    return t;
  };
  print('Анонимная функция в переменной: ${sumAgesAnon(ages)}');

  // Стрелочная функция — короткая запись, когда тело = одно выражение.
  var isOld = (int age) => age >= 60;
  print('72 — пожилой? ${isOld(72)}'); // true

  // ───────────── 6. forEach — анонимная функция прямо внутри вызова ─────────────
  print('Все возрасты через forEach:');
  ages.forEach((age) {
    if (age < 18) {
      print('  $age — ребёнок');
    } else if (age < 60) {
      print('  $age — взрослый');
    } else {
      print('  $age — пожилой');
    }
  });

  // ───────────── 7. where — фильтр (оставляет элементы, где функция вернула true) ─────────────
  final old = ages.where((age) => age >= 60).toList();
  print('Пожилые (where): $old'); // [60, 72]

  // ───────────── 8. firstWhere — первый подходящий элемент ─────────────
  final firstAdult = ages.firstWhere((age) => age >= 18);
  print('Первый взрослый (firstWhere): $firstAdult'); // 30

  // orElse — что вернуть, если подходящих нет (иначе будет ошибка)
  final over100 = ages.firstWhere((age) => age > 100, orElse: () => -1);
  print('Старше 100 (firstWhere + orElse): $over100'); // -1

  // ───────────── 9. any / every ─────────────
  final hasOld = ages.any((age) => age >= 60);
  final allOld = ages.every((age) => age >= 60);
  print('Есть ли пожилые? ${hasOld ? "да" : "нет"}'); // да
  print('Все ли пожилые? ${allOld ? "да" : "нет"}'); // нет

  // Особенность из урока: every на ПУСТОМ списке возвращает true
  // (нет ни одного неподходящего элемента), а any — false.
  final empty = <int>[];
  print('every на пустом списке: ${empty.every((a) => a >= 60)}'); // true
  print('any на пустом списке: ${empty.any((a) => a >= 60)}'); // false

  // ───────────── 10. Пример с городами (население в тысячах) ─────────────
  final cities = {'Москва': 13000, 'Казань': 1300, 'Сочи': 450, 'Елабуга': 75};
  final millionCities = cities.entries
      .where((c) => c.value >= 1000)
      .map((c) => c.key)
      .toList();
  print('Города-миллионники: $millionCities');
  print(
    'Все города больше 100 тыс.? '
    '${cities.values.every((p) => p >= 100)}',
  ); // false — Елабуга меньше

  // ───────────── 11. while ─────────────
  var i = 0;
  var sumWhile = 0;
  while (i < ages.length) {
    sumWhile += ages[i];
    i++;
  }
  print('Сумма через while: $sumWhile'); // 215
}

// Обычная именованная функция. Переменная t видна только внутри неё.
int sumAges(List<int> list) {
  var t = 0;
  for (final a in list) {
    t += a;
  }
  return t;
}
