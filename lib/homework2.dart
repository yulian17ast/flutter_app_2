// Электронный чек кофейни

// Меню
Map<String, double> menu = {
  'Эспрессо': 800.0,
  'Латте': 1200.5,
  'Капучино': 1150.0,
};

// Добавки
List<String> toppings = [];

// Цена из меню
double getPrice(String drink) {
  if (menu.containsKey(drink)) {
    return menu[drink]!;
  } else {
    print('$drink — Нет в меню');
    return 0;
  }
}

// Размер через if / else
double sizeExtraIf(String size) {
  if (size == 'M') {
    return 200;
  } else if (size == 'L') {
    return 400;
  } else {
    return 0;
  }
}

// Размер через switch
double sizeExtraSwitch(String size) {
  switch (size) {
    case 'M':
      return 200;
    case 'L':
      return 400;
    default:
      return 0;
  }
}

// Скидка
int discount(bool hasCard, double sum) {
  if (hasCard) {
    return 10;
  } else if (sum >= 5000) {
    return 5;
  } else {
    return 0;
  }
}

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

// Доработка 1: промокод
int promo(String code) {
  if (code == 'STUDENT') {
    return 15;
  } else {
    return 0;
  }
}

// Доработка 2: подарок от 3 чашек
void gift(int quantity) {
  if (quantity >= 3) {
    print('Подарок: печенье!');
  }
}

// Чек
void printReceipt(
  String drink,
  String size,
  int quantity,
  bool hasCard,
  String code,
  int payType,
) {
  double price = getPrice(drink);
  if (price == 0) return;

  double cup = price + sizeExtraSwitch(size) + toppings.length * 150;
  double sum = cup * quantity;
  int percent = discount(hasCard, sum) + promo(code);
  double total = sum - sum * percent / 100;

  print('------ ЧЕК ------');
  print('Напиток: $drink, размер $size');
  print('Добавки: ${toppings.join(', ')} (${toppings.length} шт.)');
  if (toppings.contains('карамель')) {
    print('Сладкий кофе');
  }
  print('Цена чашки: $cup тг × $quantity');
  print('Скидка: $percent%');
  print('Итого: $total тг');
  print('Оплата: ${payment(payType)}');
  gift(quantity);
  print('-----------------');
}

void check_Coffee() {
  toppings.add('карамель');
  toppings.add('молоко');
  toppings.remove('молоко');

  printReceipt('Латте', 'M', 3, true, 'STUDENT', 3);
  printReceipt('Мокко', 'S', 1, false, '', 1);
}
