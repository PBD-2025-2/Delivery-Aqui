bool validarCPF(String cpf) {
  cpf = cpf.replaceAll(RegExp(r'\D'), '');

  if (cpf.length != 11 ||
      RegExp(r'^(\d)\1{10}$').hasMatch(cpf)) {
    return false;
  }

  for (int i = 9; i < 11; i++) {
    int soma = 0;

    for (int j = 0; j < i; j++) {
      soma += int.parse(cpf[j]) * ((i + 1) - j);
    }

    int resto = (soma * 10) % 11;
    if (resto == 10) resto = 0;

    if (resto != int.parse(cpf[i])) {
      return false;
    }
  }

  return true;
}