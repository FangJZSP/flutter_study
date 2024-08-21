void main() {
  Future.delayed(
    const Duration(seconds: 1),
    () => throw 401,
  ).then((value) {
    throw 'Unreachable';
  }).catchError((err) {
    print('Error: $err'); // Prints 401.
  }, test: (error) {
    return error is int && error >= 403;
  });
}
