// membuat model foto
class PhotoModel {
  // inisialisasi var data foto
  String id;
  String author;
  String downloadUrl;

  // constructor
  PhotoModel({
    required this.id,
    required this.author,
    required this.downloadUrl,
  });

  // membuat factory method
  factory PhotoModel.fromJson(Map<String, dynamic> json) {
    return PhotoModel(
      id: json['id'],
      author: json['author'],
      downloadUrl: json['download_url'],
    );
  }
}