class Env {
  static const String mealsHost =
      'https://www.themealdb.com/api/json/v1/1';

  static const String planHost =
      'https://YOUR_PROJECT.mockapi.io';

  static const bool useFakes = bool.fromEnvironment(
    'USE_FAKES',
    defaultValue: false,
  );

  Env._();
}
