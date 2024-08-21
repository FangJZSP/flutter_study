void main() {
  double i = 2.1999999;
  print(double.parse(i.toStringAsFixed(2)));
  double? m;
  m = double.parse(i.toStringAsFixed(2));
  print(m);
}
