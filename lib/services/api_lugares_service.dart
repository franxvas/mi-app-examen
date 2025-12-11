import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiLugar {
  final int id;
  final String title;
  final String body;

  ApiLugar({required this.id, required this.title, required this.body});

  factory ApiLugar.fromJson(Map<String, dynamic> json) {
    return ApiLugar(
      id: json['id'],
      title: json['title'],
      body: json['body'],
    );
  }
}

class ApiLugaresService {
  static const String _url = 'https://jsonplaceholder.typicode.com/posts';

  Future<List<ApiLugar>> fetchLugaresExternos() async {
    final response = await http.get(Uri.parse(_url));

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      // Mapear respuesta a lista de objetos simples
      return data.map((json) => ApiLugar.fromJson(json)).toList();
    } else {
      throw Exception('Error al cargar datos de la API');
    }
  }
}