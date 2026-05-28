import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/photos_model.dart';

class PhotoService {
  // membuat function getPhotos()
  static Future<List<PhotoModel>> getPhotos() async {
    // membuat var untuk memanggil link API
    final res = await http.get(
      Uri.parse('https://picsum.photos/v2/list?page=2&limit=100')
    );
    
    // pengkondisian jika berhasil mengambil data
    if (res.statusCode == 200) {
      List data = jsonDecode(res.body);
      // mengambil 10 foto pertama saja dari response list menggunakan .take(10)
      return data.take(10).map((e) => PhotoModel.fromJson(e)).toList();
    }
    // pengkondisian jika gagal
    else {
      throw Exception('Gagal mengambil data foto');
    }
  }
}