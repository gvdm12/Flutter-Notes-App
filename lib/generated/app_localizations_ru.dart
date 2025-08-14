// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get settings => 'Настройки';

  @override
  String get darkTheme => 'Тёмная тема';

  @override
  String get todoListTitle => 'СПИСОК МОИХ ДЕЛ';

  @override
  String get menu => 'Меню';

  @override
  String get rateApp => 'Оценить приложение';

  @override
  String get addNewNote => 'Добавить новую заметку';

  @override
  String get add => 'добавить';

  @override
  String get language => 'Язык / Language';

  @override
  String get notNotes => 'нет записей';

  @override
  String get deleted => 'Корзина';

  @override
  String get deletedIsnull => 'Корзина пуста';

  @override
  String get deletedClear => 'Очистить корзину?';

  @override
  String get delete => 'Удалить';

  @override
  String get not => 'Отмена';
}

/// The translations for Russian (`ru_KUM`).
class AppLocalizationsRuKum extends AppLocalizationsRu {
  AppLocalizationsRuKum() : super('ru_KUM');

  @override
  String get settings => 'Куйлевлер';

  @override
  String get darkTheme => 'Къара тема';

  @override
  String get todoListTitle => 'Мени язывларым';

  @override
  String get menu => 'Меню';

  @override
  String get rateApp => 'Оценка салыв';

  @override
  String get addNewNote => 'Янгы языв';

  @override
  String get add => 'Къош';

  @override
  String get language => 'Тил';

  @override
  String get notNotes => 'Языв ёкъ';

  @override
  String get deleted => 'Корзина';

  @override
  String get deletedIsnull => 'Корзина бош';

  @override
  String get deletedClear => 'Корзинаны тайдырыв?';

  @override
  String get delete => 'Удалить';

  @override
  String get not => 'Отмена';
}
