class Env {
  static const String mealsHost = 'https://www.themealdb.com/api/json/v1/1';

  static const String planHost = 'https://6b17cc52130972d84bdc8edd.mockapi.io';

  static const bool useFakes = bool.fromEnvironment(
    'USE_FAKES',
    defaultValue: false,
  );

  Env._();
}
