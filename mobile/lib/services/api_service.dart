import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/estacion.dart';

class ApiService {
  final String baseUrl = "http://localhost:8000";

  Future<List<Estacion>> fetchEstaciones() async {
    final response = await http.get(Uri.parse('$baseUrl/estaciones/'));

    if (response.statusCode == 200) {
      List data = json.decode(response.body);
      return data.map((e) => Estacion.fromJson(e)).toList();
    } else {
      throw Exception('Error');
    }
  }
}
