class Env {
  static const String name = String.fromEnvironment(
    'ENV_NAME',
    defaultValue: 'local',
  );

  static const String host = String.fromEnvironment(
    'API_HOST',
    defaultValue: 'https://jsonplaceholder.typicode.com',
  );

  static const bool useFakes = bool.fromEnvironment(
    'USE_FAKES',
    defaultValue: false,
  );
}
