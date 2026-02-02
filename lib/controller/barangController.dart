import 'package:http/http.dart' as http;

class Barangcontroller {  
  Future<String> fetchData(String cariBarang) async{
    final response = await http.get(
     Uri.parse("http://10.2.20.14/api_Toko_Hmif/getBarang.php"));
     body:}
      "cari" : cariBarang
  )
     if (response.statusCode == 200){
      return response.body;
     }else{
      return "Data gagal diambil";
     }
  }
}