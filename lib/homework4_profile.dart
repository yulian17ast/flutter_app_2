import 'package:flutter/material.dart';

// ДЗ к уроку 05.12: экран профиля.
// Виджеты с урока: Scaffold, AppBar, Center, Column, Image, Text, Icon,
// ElevatedButton, TextButton, IconButton, SizedBox.
//
// Дополнительно: кнопка настроек переключает светлую и тёмную тему.
// Для этого нужно состояние (тема меняется во время работы приложения),
// поэтому здесь StatefulWidget и setState. Эту тему подробно пройдём позже.

class ProfileApp extends StatefulWidget {
  const ProfileApp({super.key});

  @override
  State<ProfileApp> createState() => _ProfileAppState();
}

class _ProfileAppState extends State<ProfileApp> {
  // состояние: включена ли тёмная тема
  bool isDark = false;

  // меняем тему на противоположную и перерисовываем экран
  void toggleTheme() {
    setState(() {
      isDark = !isDark;
    });
    print(isDark ? 'Тёмная тема' : 'Светлая тема');
  }

  @override
  Widget build(BuildContext context) {
    // цвет текста зависит от темы
    final Color nameColor = isDark
        ? const Color.fromARGB(255, 130, 177, 255)
        : const Color.fromARGB(255, 16, 75, 178);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      home: Scaffold(
        // Шапка экрана
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 26, 71, 150),
          centerTitle: true,
          title: const Text(
            'Профиль',
            style: TextStyle(color: Colors.white),
          ),
          // кнопка «назад» слева
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () {
              print('Назад');
            },
          ),
          // справа: кнопка смены темы
          actions: [
            IconButton(
              // иконка меняется: луна в светлой теме, солнце в тёмной
              icon: Icon(
                isDark ? Icons.light_mode : Icons.dark_mode,
                color: Colors.white,
              ),
              tooltip: 'Сменить тему',
              onPressed: toggleTheme,
            ),
            const SizedBox(width: 8),
          ],
        ),

        // Тело экрана
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // картинка на тему программирования (ноутбук с кодом)
              Image.network(
                'https://images.unsplash.com/photo-1461749280684-dccba630e2f6?w=400&h=400&fit=crop',
                width: 220,
                height: 220,
                fit: BoxFit.cover,
              ),

              // имя пользователя
              Text(
                'Yulian',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: nameColor,
                ),
              ),

              // короткое описание
              const Text(
                'Flutter-разработчик • SmartCastle',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontStyle: FontStyle.italic,
                  color: Colors.grey,
                ),
              ),

              // основное действие — ElevatedButton
              ElevatedButton(
                child: const Text('Написать'),
                onPressed: () {
                  print('Написать сообщение');
                },
              ),

              // второстепенное действие — TextButton
              TextButton(
                child: const Text('Добавить в друзья'),
                onPressed: () {
                  print('Добавить в друзья');
                },
              ),

              // неактивная кнопка: onPressed: null
              const IconButton(
                icon: Icon(Icons.block),
                iconSize: 32,
                onPressed: null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
