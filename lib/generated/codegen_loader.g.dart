// DO NOT EDIT. This is code generated via package:easy_localization/generate.dart

// ignore_for_file: prefer_single_quotes, avoid_renaming_method_parameters, constant_identifier_names

import 'dart:ui';

import 'package:easy_localization/easy_localization.dart' show AssetLoader;

class CodegenLoader extends AssetLoader{
  const CodegenLoader();

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) {
    return Future.value(mapLocales[locale.toString()]);
  }

  static const Map<String,dynamic> _uk_UA = {
  "app_bar": {
    "title": "Вітаємо на домашній сторінці!"
  },
  "button": {
    "cancel": "Скасувати"
  },
  "language": {
    "label": "Мова",
    "english": "Англійська",
    "ukrainian": "Українська"
  },
  "theme": {
    "change_theme": "Змінити тему"
  },
  "plural": {
    "zero": "Будь ласка, почніть натискати кнопку '+'",
    "one": "Ви натиснули кнопку один раз",
    "other": "Ви натиснули кнопку {} раз."
  },
  "fetch_posts": "Оновити пости",
  "system": "системна",
  "light": "світла",
  "dark": "темна",
  "resolution_aware_img": "Приклад використання зображення з урахуванням роздільної здатності екрану",
  "app": {
    "title": "Flutter Web Training",
    "subtitle": "Навчальний проєкт"
  },
  "nav": {
    "users": "Користувачі",
    "posts": "Дописи",
    "comments": "Коментарі"
  },
  "users": {
    "community": "Спільнота",
    "profile": "Профіль",
    "view_profile": "Переглянути профіль",
    "view_all_posts": "Усі дописи",
    "posts": "Дописи",
    "no_posts": "У цього користувача ще немає дописів.",
    "users_count": "користувачів",
    "likes": "{} вподобань"
  },
  "posts": {
    "feed": "Стрічка",
    "post": "Допис",
    "comments": "Коментарі",
    "view_post": "Переглянути допис",
    "view_comments": "Переглянути коментарі",
    "no_comments": "Коментарів ще немає.",
    "posts_count": "дописів",
    "comments_count": "коментарів"
  },
  "comments": {
    "feed": "Коментарі",
    "comment": "Коментар",
    "view_comment": "Переглянути коментар",
    "view_post": "Переглянути допис",
    "view_author": "Переглянути автора",
    "comments_count": "коментарів",
    "not_found": "Коментар не знайдено. Відкрийте його зі списку коментарів."
  },
  "common": {
    "error": "Помилка: {}",
    "load_failed": "Не вдалося завантажити екран: {}"
  },
  "pagination": {
    "showed": "Показано",
    "of": "з",
    "previous": "Попередня сторінка",
    "next": "Наступна сторінка"
  },
  "debug": {
    "title": "Налагодження",
    "send_test_error": "Надіслати тестову помилку",
    "reports_to_sentry": "Відправляє в Sentry",
    "test_error_sent": "Тестову помилку надіслано в Sentry"
  }
};
static const Map<String,dynamic> _en_US = {
  "app_bar": {
    "title": "Welcome to the home page"
  },
  "button": {
    "cancel": "Cancel"
  },
  "language": {
    "label": "Language",
    "english": "English",
    "ukrainian": "Ukrainian"
  },
  "theme": {
    "change_theme": "Change theme"
  },
  "plural": {
    "zero": "Please start pushing the 'plus' button.",
    "one": "You have pushed the button one time.",
    "other": "You have pushed the button {} times."
  },
  "fetch_posts": "Fetch posts",
  "system": "system",
  "light": "light",
  "dark": "dark",
  "resolution_aware_img": "Example of resolution-aware image usage",
  "app": {
    "title": "Flutter Web Training",
    "subtitle": "Training project"
  },
  "nav": {
    "users": "Users",
    "posts": "Posts",
    "comments": "Comments"
  },
  "users": {
    "community": "Community",
    "profile": "Profile",
    "view_profile": "View profile",
    "view_all_posts": "View all posts",
    "posts": "Posts",
    "no_posts": "This user has no posts yet.",
    "users_count": "users",
    "likes": "{} likes"
  },
  "posts": {
    "feed": "Feed",
    "post": "Post",
    "comments": "Comments",
    "view_post": "View post",
    "view_comments": "View comments",
    "no_comments": "No comments yet.",
    "posts_count": "posts",
    "comments_count": "comments"
  },
  "comments": {
    "feed": "Comments",
    "comment": "Comment",
    "view_comment": "View comment",
    "view_post": "View post",
    "view_author": "View author",
    "comments_count": "comments",
    "not_found": "Comment not found. Open it from the comments list."
  },
  "common": {
    "error": "Error: {}",
    "load_failed": "Failed to load screen: {}"
  },
  "pagination": {
    "showed": "Showed",
    "of": "of",
    "previous": "Previous page",
    "next": "Next page"
  },
  "debug": {
    "title": "Debug",
    "send_test_error": "Send test error",
    "reports_to_sentry": "Reports to Sentry",
    "test_error_sent": "Test error sent to Sentry"
  }
};
static const Map<String, Map<String,dynamic>> mapLocales = {"uk_UA": _uk_UA, "en_US": _en_US};
}
