class Validators {
  Validators._();

  static String? required(String? value, String message) {
    if (value == null || value.trim().isEmpty) return message;
    return null;
  }

  static String? price(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Informe o preço';
    }

    final normalized = value.trim().replaceAll(',', '.');
    final price = double.tryParse(normalized);

    if (price == null || !price.isFinite || price < 0) {
      return 'Informe um preço válido';
    }

    return null;
  }
}