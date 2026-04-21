import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/* =======================
   APP ROOT
======================= */
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Phim yêu thích',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const FavoriteMoviesPage(),
    );
  }
}

/* =======================
   MODEL
======================= */
class Movie {
  String title;
  int year;
  double rating;
  String image;

  Movie({
    required this.title,
    required this.year,
    required this.rating,
    required this.image,
  });
}

/* =======================
   MAIN PAGE
======================= */
class FavoriteMoviesPage extends StatefulWidget {
  const FavoriteMoviesPage({super.key});

  @override
  State<FavoriteMoviesPage> createState() => _FavoriteMoviesPageState();
}

class _FavoriteMoviesPageState extends State<FavoriteMoviesPage> {
  final List<Movie> movies = [];

  /* =======================
     ADD / EDIT MOVIE
  ======================= */
  void openMovieDialog({Movie? movie}) {
    final titleCtrl = TextEditingController(text: movie?.title ?? "");
    final yearCtrl =
        TextEditingController(text: movie?.year.toString() ?? "");
    final ratingCtrl =
        TextEditingController(text: movie?.rating.toString() ?? "");
    final imageCtrl =
        TextEditingController(text: movie?.image ?? "");

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(movie == null ? "Thêm phim" : "Sửa phim"),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleCtrl,
                decoration: const InputDecoration(labelText: "Tên phim"),
              ),
              TextField(
                controller: yearCtrl,
                decoration: const InputDecoration(labelText: "Năm"),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: ratingCtrl,
                decoration: const InputDecoration(labelText: "Rating"),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: imageCtrl,
                decoration:
                    const InputDecoration(labelText: "Link ảnh (URL)"),
              ),
              const SizedBox(height: 10),
              if (imageCtrl.text.isNotEmpty)
                Image.network(
                  imageCtrl.text,
                  height: 120,
                  errorBuilder: (_, __, ___) =>
                      const Icon(Icons.image_not_supported),
                ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Hủy"),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                if (movie == null) {
                  movies.add(
                    Movie(
                      title: titleCtrl.text,
                      year: int.parse(yearCtrl.text),
                      rating: double.parse(ratingCtrl.text),
                      image: imageCtrl.text.isEmpty
                          ? "https://picsum.photos/100/150?random=${movies.length}"
                          : imageCtrl.text,
                    ),
                  );
                } else {
                  movie.title = titleCtrl.text;
                  movie.year = int.parse(yearCtrl.text);
                  movie.rating = double.parse(ratingCtrl.text);
                  movie.image = imageCtrl.text;
                }
              });
              Navigator.pop(context);
            },
            child: const Text("Lưu"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => openMovieDialog(),
        child: const Icon(Icons.add),
      ),
      body: CustomScrollView(
        slivers: [
          /* ===== COVER ===== */
          SliverAppBar(
            expandedHeight: 180,
            pinned: false,
            flexibleSpace: Image.network(
              "https://images.unsplash.com/photo-1489599849927-2ee91cede3ba",
              fit: BoxFit.cover,
            ),
          ),

          /* ===== BUTTON TITLE CENTER ===== */
          SliverToBoxAdapter(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.favorite),
                  label: const Text(
                    "Phim yêu thích",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ),
          ),

          /* ===== LIST + SWIPE DELETE ===== */
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final movie = movies[index];

                return Dismissible(
                  key: ValueKey(movie.title + index.toString()),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    color: Colors.red,
                    child:
                        const Icon(Icons.delete, color: Colors.white, size: 30),
                  ),
                  onDismissed: (_) {
                    setState(() => movies.removeAt(index));
                  },
                  child: Card(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    child: ListTile(
                      leading: Image.network(
                        movie.image,
                        width: 50,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            const Icon(Icons.movie),
                      ),
                      title: Text(movie.title),
                      subtitle:
                          Text("Năm: ${movie.year}\n⭐ ${movie.rating}"),
                      isThreeLine: true,
                      onTap: () => openMovieDialog(movie: movie),
                    ),
                  ),
                );
              },
              childCount: movies.length,
            ),
          ),
        ],
      ),
    );
  }
}
