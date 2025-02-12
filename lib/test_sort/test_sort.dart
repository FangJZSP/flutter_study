void main() {
  /// a compare b => a-b => a>b a移到b后面；a<b a不需要动
  final numbers = <String>['one', 'two', 'three', 'four'];
  numbers.sort((a, b) => a.length.compareTo(b.length));
  print(numbers); // [one, two, four, three] OR [two, one, four, three]
}
