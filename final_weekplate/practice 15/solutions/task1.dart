int? secondLargest(List<int> numbers) {
  final uniqueNumbers = numbers.toSet().toList();
  uniqueNumbers.sort();

  if (uniqueNumbers.length < 2) {
    return null;
  }

  return uniqueNumbers[uniqueNumbers.length - 2];
}

void main() {
  print(secondLargest([4, 1, 7, 7, 3])); // 4
}