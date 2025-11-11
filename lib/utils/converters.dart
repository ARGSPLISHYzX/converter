double _convertLength(double value, String from, String to)
{
  const factors =
  {
    'мм': 0.001,
    'см': 0.01,
    'м': 1.0,
    'км': 1000.0,
    'миля': 1609.34,
    'дюйм': 0.0254,
  };
  return value * factors[from]! / factors[to]!;
}

double _convertMass(double value, String from, String to)
{
  const factors =
  {
    'г': 1.0,
    'кг': 1000.0,
    'т': 1000000.0,
    'фунт': 453.592,
  };
  return value * factors[from]! / factors[to]!;
}

double _convertTemperature(double value, String from, String to)
{
  if (from == to) return value;
  double celsius;
  if (from == '°C')
  {
    celsius = value;
  }
  else if (from == '°F')
  {
    celsius = (value - 32) * 5 / 9;
  }
  else
  {
    celsius = value - 273.15;
  }
  if (to == '°C') return celsius;
  if (to == '°F') return celsius * 9 / 5 + 32;
  return celsius + 273.15;
}
double _convertArea(double value, String from, String to)
{
  const factors =
  {
    'м²': 1.0,
    'км²': 1e6,
    'см²': 0.0001,
    'га': 10000.0,
  };
  return value * factors[from]! / factors[to]!;
}
double _convertCurrency(double value, String from, String to)
{
  const rubRates =
  {
    'RUB': 1.0,
    'USD': 80.80,
    'EUR': 94.39,
    'JPY': 0.534,
  };
  final valueInRub = value * (rubRates[from] ?? 1.0);
  final result = valueInRub / (rubRates[to] ?? 1.0);
  return result;
}
String convertValue(double value, String category, String from, String to) {
  try {
    double result;
    switch (category) {
      case 'Длина':
        result = _convertLength(value, from, to);
        break;
      case 'Масса':
        result = _convertMass(value, from, to);
        break;
      case 'Температура':
        result = _convertTemperature(value, from, to);
        break;
      case 'Площадь':
        result = _convertArea(value, from, to);
        break;
      case 'Валюта':
        result = _convertCurrency(value, from, to);
        break;
      default:
        throw Exception('Неизвестная категория');
    }
    String formatted;
    if (result.abs() < 0.001 && result != 0)
    {
      formatted = result.toStringAsFixed(5);
    }
    else
    {
      formatted = result.toStringAsFixed(6).replaceAll(RegExp(r'0*$'), '').replaceAll(RegExp(r'\.$'), '');
    }
    return formatted;
  }
  catch (e)
  {
    return 'Ошибка';
  }
}