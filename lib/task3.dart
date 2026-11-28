// Четное или нечетное число
void main() {
  int number = 7;

  if (number % 2 == 0) {
    print('$number - четное число');
  } else {
    print('$number - нечетное число');
  }

  // Оценка по баллам
  int score = 82;
  //от 90 A
  //от 80 B
  //от 70 C
  if (score >= 90) {
    print('Оценка: A');
  } else if (score >= 75) {
    print('Оценка: B');
  } else if (score >= 60) {
    print('Оценка: C');
  } else {
    print('Оценка: F');
  }
  String login = 'admin';
  String password = '1234';
  // Вход по отдельности неверный логин и неверный пароль если оба верны то добро пожаловать
  if (login == 'admin' && password == '1234') {
    print('Добро пожаловать!');
  } else if (login != 'admin' && password != '1234') {
    print('Неверный логин и пароль');
  } else if (login != 'admin') {
    print('Неверный логин');
  } else if (password != '1234') {
    print('Неверный пароль');
  }
}
