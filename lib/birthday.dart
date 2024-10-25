void main() {
  String birthday = '11-3-2000';
  String formattedBirthday = formatDate(birthday);

  print('Formatted birthday: $formattedBirthday');
}

String formatDate(String birthday) {
  List<String> parts = birthday.split('-');
  if (parts.length != 3) {
    return '';
  }

  String year = parts[2].padLeft(4, '0');
  String month = parts[0].padLeft(2, '0');
  String day = parts[1].padLeft(2, '0');

  String formattedDate = year + month + day;
  return formattedDate;
}
