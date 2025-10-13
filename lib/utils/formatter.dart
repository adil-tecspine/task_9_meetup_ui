extension StringCasingExtension on String {
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1).toLowerCase()}';
  }

  String capitalizeFirstofEach() {
    return split(" ")
        .map((str) {
          if (str.isEmpty) return str;
          return str[0].toUpperCase() + str.substring(1).toLowerCase();
        })
        .join(" ");
  }
}
