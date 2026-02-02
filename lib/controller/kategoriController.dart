import 'package:http/http.dart' as http;

class KategoriController {
  Future<String> fetchData() async {
    final response = await http.get(
      Uri.parse("http://10.2.20.14/api_Toko_Hmif/getBarang.php"),
    );
    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception('Failed to read API');
    }
  }
}
