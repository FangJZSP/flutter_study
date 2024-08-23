void main() {
  var fullName = '';

  // 不是空 放行 / 是空 不放行
  assert(fullName.isNotEmpty);

  // 是空 放行 / 不是空 不放行
  assert(fullName.isEmpty);
}
