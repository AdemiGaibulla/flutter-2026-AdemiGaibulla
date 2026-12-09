Map<String, int> countWords(String text) {
  final words = text.split(' ');
  final result = <String, int>{};

  for (final word in words) {
    if (word.isEmpty) continue;

    result[word] = (result[word] ?? 0) + 1;
  }

  return result;
}

void main() {
  print(countWords('flutter dart flutter'));
  // {flutter: 2, dart: 1}
}