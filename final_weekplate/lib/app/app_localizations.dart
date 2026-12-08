import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    final result = Localizations.of<AppLocalizations>(
      context,
      AppLocalizations,
    );

    if (result == null) {
      throw StateError('AppLocalizations not found');
    }

    return result;
  }

  static const Map<String, Map<String, String>> _texts = {
    'en': {
      'appName': 'WeekPlate',
      'home': 'Home',
      'weekPlan': 'Week Plan',
      'profile': 'Profile',
      'settings': 'Settings',
      'language': 'Language',
      'theme': 'Theme',
      'logout': 'Log out',
      'login': 'Log in',
      'email': 'Email',
      'password': 'Password',
      'welcome': 'Welcome to WeekPlate',
      'search': 'Search meals',
      'noMealsFound': 'No meals found',
      'noMealsAvailable': 'No meals available',
      'couldNotLoadMeals': 'Could not load meals',
      'couldNotLoadDetails': 'Could not load meal details',
      'couldNotLoadPlan': 'Could not load week plan',
      'somethingWentWrong': 'Something went wrong',
      'retry': 'Retry',
      'refresh': 'Refresh',
      'savedRecipes':
          'You are viewing saved recipes. Connect to the internet to refresh.',
      'mealDetails': 'Meal Details',
      'category': 'Category',
      'area': 'Area',
      'ingredients': 'Ingredients',
      'instructions': 'Instructions',
      'addToPlan': 'Add to plan',
      'chooseMeal': 'Choose meal',
      'date': 'Date',
      'mealType': 'Meal type',
      'breakfast': 'Breakfast',
      'lunch': 'Lunch',
      'dinner': 'Dinner',
      'addMeal': 'Add Meal',
      'editMeal': 'Edit Meal',
      'saveChanges': 'Save changes',
      'pleaseChooseMeal': 'Please choose a meal',
      'cancel': 'Cancel',
      'confirmDelete': 'Delete this meal?',
      'deleteMessage':
          'Are you sure you want to delete this meal from your plan?',
      'delete': 'Delete',
      'edit': 'Edit',
      'emptyPlan': 'Your week plan is empty',
      'about': 'About WeekPlate',
      'aboutDescription': 'Plan your meals and discover new recipes.',
      'light': 'Light',
      'dark': 'Dark',
      'confirmLogout': 'Log out?',
      'logoutMessage': 'Are you sure you want to log out?',
      'save': 'Save',
    },
    'ru': {
      'appName': 'WeekPlate',
      'home': 'Главная',
      'weekPlan': 'План на неделю',
      'profile': 'Профиль',
      'settings': 'Настройки',
      'language': 'Язык',
      'theme': 'Тема',
      'logout': 'Выйти',
      'login': 'Войти',
      'email': 'Электронная почта',
      'password': 'Пароль',
      'welcome': 'Добро пожаловать в WeekPlate',
      'search': 'Поиск рецептов',
      'noMealsFound': 'Рецепты не найдены',
      'noMealsAvailable': 'Нет доступных рецептов',
      'couldNotLoadMeals': 'Не удалось загрузить рецепты',
      'couldNotLoadDetails': 'Не удалось загрузить информацию о рецепте',
      'couldNotLoadPlan': 'Не удалось загрузить план на неделю',
      'somethingWentWrong': 'Что-то пошло не так',
      'retry': 'Повторить',
      'refresh': 'Обновить',
      'savedRecipes': 'Вы просматриваете сохранённые рецепты. Подключитесь к интернету, чтобы обновить список.',
      'mealDetails': 'Информация о рецепте',
      'category': 'Категория',
      'area': 'Кухня',
      'ingredients': 'Ингредиенты',
      'instructions': 'Инструкция по приготовлению',
      'addToPlan': 'Добавить в план',
      'chooseMeal': 'Выберите блюдо',
      'date': 'Дата',
      'mealType': 'Приём пищи',
      'breakfast': 'Завтрак',
      'lunch': 'Обед',
      'dinner': 'Ужин',
      'addMeal': 'Добавить блюдо',
      'editMeal': 'Изменить блюдо',
      'saveChanges': 'Сохранить изменения',
      'pleaseChooseMeal': 'Пожалуйста, выберите блюдо',
      'cancel': 'Отмена',
      'confirmDelete': 'Удалить это блюдо?',
      'deleteMessage': 'Вы уверены, что хотите удалить это блюдо из плана?',
      'delete': 'Удалить',
      'edit': 'Изменить',
      'emptyPlan': 'Ваш план на неделю пуст',
      'about': 'О приложении WeekPlate',
      'aboutDescription': 'Планируйте питание и открывайте новые рецепты.',
      'light': 'Светлая',
      'dark': 'Тёмная',
      'confirmLogout': 'Выйти из аккаунта?',
      'logoutMessage': 'Вы уверены, что хотите выйти?',
      'save': 'Сохранить',
    },
    'kk': {
      'appName': 'WeekPlate',
      'home': 'Басты бет',
      'weekPlan': 'Апталық жоспар',
      'profile': 'Профиль',
      'settings': 'Баптаулар',
      'language': 'Тіл',
      'theme': 'Тақырып',
      'logout': 'Шығу',
      'login': 'Кіру',
      'email': 'Электрондық пошта',
      'password': 'Құпиясөз',
      'welcome': 'WeekPlate қосымшасына қош келдіңіз',
      'search': 'Тағамдарды іздеу',
      'noMealsFound': 'Тағамдар табылмады',
      'noMealsAvailable': 'Қолжетімді тағамдар жоқ',
      'couldNotLoadMeals': 'Тағамдарды жүктеу мүмкін болмады',
      'couldNotLoadDetails': 'Тағам туралы ақпаратты жүктеу мүмкін болмады',
      'couldNotLoadPlan': 'Апталық жоспарды жүктеу мүмкін болмады',
      'somethingWentWrong': 'Қате орын алды',
      'retry': 'Қайталау',
      'refresh': 'Жаңарту',
      'savedRecipes':
          'Сақталған рецепттер көрсетілуде. Жаңарту үшін интернетке қосылыңыз.',
      'mealDetails': 'Тағам туралы ақпарат',
      'category': 'Санат',
      'area': 'Асхана',
      'ingredients': 'Құрамы',
      'instructions': 'Дайындау жолы',
      'addToPlan': 'Жоспарға қосу',
      'chooseMeal': 'Тағамды таңдаңыз',
      'date': 'Күні',
      'mealType': 'Тамақтану түрі',
      'breakfast': 'Таңғы ас',
      'lunch': 'Түскі ас',
      'dinner': 'Кешкі ас',
      'addMeal': 'Тағам қосу',
      'editMeal': 'Тағамды өзгерту',
      'saveChanges': 'Өзгерістерді сақтау',
      'pleaseChooseMeal': 'Тағамды таңдаңыз',
      'cancel': 'Болдырмау',
      'confirmDelete': 'Бұл тағамды өшіресіз бе?',
      'deleteMessage': 'Бұл тағамды жоспардан өшіруге сенімдісіз бе?',
      'delete': 'Өшіру',
      'edit': 'Өзгерту',
      'emptyPlan': 'Апталық жоспарыңыз бос',
      'about': 'WeekPlate туралы',
      'aboutDescription': 'Тамақтануды жоспарлап, жаңа рецепттерді ашыңыз.',
      'light': 'Ашық',
      'dark': 'Қараңғы',
      'confirmLogout': 'Аккаунттан шығасыз ба?',
      'logoutMessage': 'Шығуға сенімдісіз бе?',
      'save': 'Сақтау',
    },
  };

  String get(String key) {
    final language = _texts[locale.languageCode];

    if (language == null) {
      return _texts['en']![key] ?? key;
    }

    return language[key] ?? _texts['en']![key] ?? key;
  }
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'ru', 'kk'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(AppLocalizations(locale));
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) {
    return false;
  }
}
