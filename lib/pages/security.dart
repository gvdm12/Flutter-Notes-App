import 'package:flutter/material.dart';

class Security extends StatefulWidget {
  const Security({super.key});

  @override
  State<Security> createState() => _SecurityState();
}

class _SecurityState extends State<Security> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Политика конфиденциальности',
          style: TextStyle(fontSize: 20, color: Colors.white),
        ),
        backgroundColor: Colors.black,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Created by Gadjiev M. 2025.\nДата обновления: 11 августа 2025.\nДанное приложение создано для удобного ведения заметок. Настоящая Политика конфиденциальности описывает, какие данные собираются и как они используются.',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Приложение может сохранять текст заметок, настройки темы,  и предпочитаемый язык. Личные данные, такие как email или фото,  не собираются без вашего согласия.\nДанные не передаются третьим лицам, кроме случаев когда это потребуется по закону.',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Если у вас есть вопросы свяжитесь с нами: Email: gadjiev0012@mail.ru',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Divider(height: 1),
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              'Last updated: August 11, 2025. \nThis app is designed to make taking notes easy. This Privacy Policy describes what data was passed and how it was used. The app can save note text, theme settings, and preferred language. Personal data such as email or photos are not collected without your consent. Data is not transferred to third parties, except when required by law. \nIf you have any questions, please contact us: \nEmail: gadjiev0012@mail.ru',
              style: TextStyle(fontWeight: FontWeight.w900),
            ),
          ),
        ],
      ),
    );
  }
}
