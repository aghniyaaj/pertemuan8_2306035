import 'package:flutter/material.dart';
import 'models/post_model.dart';
import 'services/post_service.dart';
import 'models/photos_model.dart';
import 'services/photos_service.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pertemuan 8 - Consume API',
      home: MainPage(), // mengubah PostPage menjadi MainPage karena sebelumnya kan cuma satu halaman sekarang dua halaman
    );
  }
}

// navigasi utama dgn MainPage
class MainPage extends StatefulWidget {
  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  // inisialisasi indeks awal
  int _selectedIndex = 0;

  // daftar halaman yang dituju
  final List<Widget> _pages = [
    PostPage(),
    PhotoPage(),
  ];

  // fungsi saat tombol navigasi ditekan
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex], // menampilkan halaman sesuai indeks
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Posts',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.image),
            label: 'Photos',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        onTap: _onItemTapped,
      ),
    );
  }
}

  

class PostPage extends StatefulWidget{
  // menginisialisasi class state
  @override
  State<PostPage> createState()=> _PostPageState();
}

// membuat class state
class _PostPageState extends State<PostPage>{
  // var penampung data
  late Future<List<PostModel>> futurePost;

  // pemanggilan data dari API
  @override
  void initState(){
    super.initState();
    futurePost = PostService.getPosts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Daftar Postingan",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: .bold
          ),
        ),
        backgroundColor: Colors.blue,
      ),
      body: FutureBuilder(
        future: futurePost, 
        builder: (context, snapshot) {
          // pengkondisian jika data ada
          if (snapshot.hasData) {
            // ambil data tsb
            final posts = snapshot.data!;
            return ListView.builder(
              itemCount: posts.length,
              itemBuilder:(context, index) {
                final post = posts[index];
                return Card(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(post.title,
                      style: TextStyle(
                        fontWeight: .bold
                      ),
                      ),
                      Text(post.body)
                    ],
                  ),
                );
              },
            );
          }
          // jika data error
          else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          // jika loading
          else{
            return Center(child: CircularProgressIndicator());
          }
        }
        )
    );
  }
}

// untuk foto
class PhotoPage extends StatefulWidget {
  @override
  State<PhotoPage> createState() => _PhotoPageState();
}

class _PhotoPageState extends State<PhotoPage> {
  late Future<List<PhotoModel>> futurePhotos;

  @override
  void initState() {
    super.initState();
    futurePhotos = PhotoService.getPhotos();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Daftar Foto",
        style: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: .bold
          ),
        ),
        backgroundColor: Colors.blueAccent,
      ),
      body: FutureBuilder(
        future: futurePhotos, 
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            final photos = snapshot.data!;
            return ListView.builder(
              itemCount: photos.length,
              itemBuilder: (context, index) {
                final  photo = photos[index];
                return Card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Image.network(
                        photo.downloadUrl,
                        height: 200,
                        fit: BoxFit.cover,
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Text(
                          "Fotografer: ${photo.author}",
                          style: TextStyle(
                            fontWeight: .bold
                          ),
                        ),
                      )
                    ],
                  ),
                );
              }, 
            );
          } else if (snapshot.hasError) {
                return Center(
                  child: Text('Error: ${snapshot.error}')
                );
              } else {
                return Center(
                  child: CircularProgressIndicator(),
                );
              }
        }
        ),
    );
  }
}