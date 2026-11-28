// Электронный чек кофейни — версия 2
// Доработка: циклы for и while, анонимные функции, forEach и where.

// Меню: напиток -> цена
Map<String, double> menu = {
  'Эспрессо': 800.0,
  'Латте': 1200.5,
  'Капучино': 1150.0,
  'Раф': 1400.0,
  'Американо': 900.0,
};

// Добавки: название -> цена
Map<String, double> toppingPrices = {
  'карамель': 150,
  'молоко': 150,
  'сироп': 200,
  'корица': 100,
};

// Анонимная (стрелочная) функция в переменной: доплата за размер
var sizeExtra = (String size) => size == 'L'
    ? 400.0
    : size == 'M'
    ? 200.0
    : 0.0;

// Анонимная функция в переменной: скидка в процентах
var discount = (bool hasCard, double sum, String promo) {
  var percent = 0;
  if (hasCard) {
    percent += 10;
  } else if (sum >= 5000) {
    percent += 5;
  }
  if (promo == 'STUDENT') percent += 15;
  return percent;
};

// Способ оплаты
String payment(int type) {
  switch (type) {
    case 1:
      return 'картой';
    case 2:
      return 'наличными';
    default:
      return 'по QR-коду';
  }
}

// Одна позиция заказа
class OrderItem {
  final String drink;
  final String size;
  final int quantity;
  final List<String> toppings;

  OrderItem(this.drink, this.size, this.quantity, this.toppings);

  // Цена одной чашки: напиток + размер + все добавки
  double get cupPrice {
    var price = menu[drink]! + sizeExtra(size);
    // for-in: суммируем добавки
    for (final t in toppings) {
      price += toppingPrices[t] ?? 0;
    }
    return price;
  }

  double get total => cupPrice * quantity;
}

void printMenu() {
  print('========= МЕНЮ =========');
  // forEach + анонимная функция: выводим каждую позицию меню
  menu.forEach((drink, price) {
    print('  $drink — $price тг');
  });

  // where: оставляем только недорогие напитки (до 1000 тг)
  final cheap = menu.entries.where((e) => e.value <= 1000).map((e) => e.key);
  print('Недорогие напитки: ${cheap.join(', ')}');
  print('========================');
}

void printReceipt(List<OrderItem> order, bool hasCard, String promo, int payType) {
  // where: убираем напитки, которых нет в меню
  final notInMenu = order.where((item) => !menu.containsKey(item.drink));
  notInMenu.forEach((item) => print('${item.drink} — нет в меню, пропускаем'));
  final valid = order.where((item) => menu.containsKey(item.drink)).toList();

  print('--------- ЧЕК ---------');

  // Классический for по индексу: нумеруем позиции
  var sum = 0.0;
  var cups = 0;
  for (int i = 0; i < valid.length; i++) {
    final item = valid[i];
    final toppingsText =
        item.toppings.isEmpty ? 'без добавок' : item.toppings.join(', ');
    print('${i + 1}. ${item.drink} (${item.size}), $toppingsText');
    print('   ${item.cupPrice} тг × ${item.quantity} = ${item.total} тг');
    sum += item.total;
    cups += item.quantity;
  }

  final percent = discount(hasCard, sum, promo);
  final total = sum - sum * percent / 100;

  print('Сумма: $sum тг');
  print('Скидка: $percent%');
  print('Итого: $total тг');
  print('Оплата: ${payment(payType)}');

  // where + isNotEmpty: есть ли сладкие напитки
  final sweet = valid.where((item) => item.toppings.contains('карамель'));
  if (sweet.isNotEmpty) {
    print('Сладкие напитки: ${sweet.map((i) => i.drink).join(', ')}');
  }

  // while: одно печенье в подарок за каждые 3 чашки
  var left = cups;
  var cookies = 0;
  while (left >= 3) {
    cookies++;
    left -= 3;
  }
  if (cookies > 0) print('Подарок: печенье × $cookies');

  print('-----------------------');
}

void checkCoffee() {
  printMenu();

  final order = [
    OrderItem('Латте', 'M', 2, ['карамель']),
    OrderItem('Американо', 'S', 1, []),
    OrderItem('Мокко', 'L', 1, ['сироп']), // нет в меню
    OrderItem('Раф', 'L', 4, ['сироп', 'корица']),
  ];

  printReceipt(order, true, 'STUDENT', 1);

  // continue и break: ищем первую позицию дороже 5000 тг, пропуская латте
  for (final item in order) {
    if (!menu.containsKey(item.drink)) continue;
    if (item.drink == 'Латте') continue;
    if (item.total > 5000) {
      print('Первая позиция дороже 5000 тг (кроме латте):${item.drink} — ${item.total} тг');
      break;
    }
  }
}

void main() {
  checkCoffee();
}
