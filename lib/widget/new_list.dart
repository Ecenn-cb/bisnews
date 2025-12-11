import 'package:bisnewsapp/views/halaman_detail_berita.dart';
import 'package:flutter/material.dart';
import 'package:bisnewsapp/models/berita_model.dart';
import 'package:bisnewsapp/widget/api_services.dart';

class NewsList extends StatefulWidget {
  final VoidCallback? onRefreshNeeded;

  const NewsList({
    super.key,
    this.onRefreshNeeded,
  });

  @override
  State<NewsList> createState() => _NewsListState();
}

class _NewsListState extends State<NewsList> {
  late Future<List<Berita>> _futureBerita;
  bool _isRefreshing = false;

  @override
  void initState() {
    super.initState();
    _loadBerita();
  }

  Future<void> _loadBerita() async {
    setState(() {
      _futureBerita = ApiService().fetchBerita();
    });
  }

  Future<void> refreshData() async {
    setState(() => _isRefreshing = true);
    await _loadBerita();
    setState(() => _isRefreshing = false);

    widget.onRefreshNeeded?.call();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      key: GlobalKey<RefreshIndicatorState>(),
      onRefresh: refreshData,
      child: FutureBuilder<List<Berita>>(
        future: _futureBerita,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting &&
              !_isRefreshing) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error, size: 50, color: Colors.red),
                  const SizedBox(height: 10),
                  Text(
                    "Gagal memuat berita",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[700],
                    ),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: refreshData,
                    child: const Text("Coba Lagi"),
                  ),
                ],
              ),
            );
          }

          final List<Berita> data = snapshot.data ?? [];

          if (data.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.newspaper, size: 50, color: Colors.grey),
                  const SizedBox(height: 10),
                  const Text("Tidak ada berita tersedia"),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: refreshData,
                    child: const Text("Refresh"),
                  ),
                ],
              ),
            );
          }

          return ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              // ===========================
              //   JUDUL DAILY NEWS
              // ===========================
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Text(
                  "Daily News",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              // ===========================
              //       LIST BERITA
              // ===========================
              ...List.generate(data.length, (index) {
                final berita = data[index];

                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(10),
                    leading: berita.fotoBerita != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              berita.fotoBerita!,
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  width: 80,
                                  height: 80,
                                  color: Colors.grey[200],
                                  child: const Icon(
                                    Icons.image_not_supported,
                                    color: Colors.grey,
                                  ),
                                );
                              },
                              loadingBuilder:
                                  (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return Container(
                                  width: 80,
                                  height: 80,
                                  color: Colors.grey[200],
                                  child: const Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                );
                              },
                            ),
                          )
                        : Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.article,
                              color: Colors.grey,
                              size: 40,
                            ),
                          ),
                    title: Text(
                      berita.namaBerita,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 5),
                        Text(
                          berita.deskripsiBerita ?? "",
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              HalamanDetailBerita(berita: berita),
                        ),
                      );
                    },
                  ),
                );
              }),
            ],
          );
        },
      ),
    );
  }
}
