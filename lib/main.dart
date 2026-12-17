import 'package:flutter/material.dart';

void main() {
  runApp(const KosFinderApp());
}

class KosFinderApp extends StatelessWidget {
  const KosFinderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KosFinder Mini',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const KosHomePage(),
    );
  }
}

class Kos {
  const Kos({
    required this.id,
    required this.nama,
    required this.harga,
    required this.lokasi,
  });

  final int id;
  final String nama;
  final String harga;
  final String lokasi;
}

class KosHomePage extends StatefulWidget {
  const KosHomePage({super.key});

  @override
  State<KosHomePage> createState() => _KosHomePageState();
}

class _KosHomePageState extends State<KosHomePage> {
  final List<Kos> _daftarKos = const [
    Kos(
      id: 1,
      nama: 'Kos Melati',
      harga: 'Rp 850.000 / bulan',
      lokasi: 'Jl. Mawar, Yogyakarta',
    ),
    Kos(
      id: 2,
      nama: 'Pondok Damai',
      harga: 'Rp 1.200.000 / bulan',
      lokasi: 'Jl. Kaliurang, Yogyakarta',
    ),
    Kos(
      id: 3,
      nama: 'Kos Cendana',
      harga: 'Rp 950.000 / bulan',
      lokasi: 'Jl. Gejayan, Yogyakarta',
    ),
    Kos(
      id: 4,
      nama: 'Griya Mahasiswa',
      harga: 'Rp 750.000 / bulan',
      lokasi: 'Jl. Colombo, Yogyakarta',
    ),
    Kos(
      id: 5,
      nama: 'Kos Anggrek',
      harga: 'Rp 1.500.000 / bulan',
      lokasi: 'Jl. Seturan, Yogyakarta',
    ),
    Kos(
      id: 6,
      nama: 'Paviliun Asri',
      harga: 'Rp 1.000.000 / bulan',
      lokasi: 'Jl. Pringwulung, Yogyakarta',
    ),
  ];

  final Set<int> _kosFavorit = {};
  String _kataPencarian = '';
  int _counter = 0;

  List<Kos> get _hasilPencarian {
    final kataKunci = _kataPencarian.trim().toLowerCase();
    if (kataKunci.isEmpty) return _daftarKos;

    return _daftarKos
        .where((kos) => kos.nama.toLowerCase().contains(kataKunci))
        .toList();
  }

  void _ubahFavorit(int id) {
    setState(() {
      if (!_kosFavorit.add(id)) {
        _kosFavorit.remove(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final hasil = _hasilPencarian;

    return Scaffold(
      appBar: AppBar(
        title: const Text('KosFinder Mini'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Cari nama kos',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _kataPencarian.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Hapus pencarian',
                        onPressed: () {
                          setState(() {
                            _kataPencarian = '';
                          });
                        },
                        icon: const Icon(Icons.clear),
                      ),
                border: const OutlineInputBorder(),
              ),
              onChanged: (teks) {
                setState(() {
                  _kataPencarian = teks;
                });
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Text(
              'Kos tersedia (${hasil.length})',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          Expanded(
            child: hasil.isEmpty
                ? const Center(
                    child: Text('Kos tidak ditemukan'),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 80),
                    itemCount: hasil.length,
                    itemBuilder: (context, index) {
                      final kos = hasil[index];
                      return KosCard(
                        kos: kos,
                        isFavorit: _kosFavorit.contains(kos.id),
                        onFavoritePressed: () => _ubahFavorit(kos.id),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          setState(() {
            _counter++;
          });
        },
        tooltip: 'Increment',
        icon: const Icon(Icons.add),
        label: Text('$_counter'),
      ),
    );
  }
}

class KosCard extends StatelessWidget {
  const KosCard({
    required this.kos,
    required this.isFavorit,
    required this.onFavoritePressed,
    super.key,
  });

  final Kos kos;
  final bool isFavorit;
  final VoidCallback onFavoritePressed;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    kos.nama,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    kos.harga,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined, size: 18),
                      const SizedBox(width: 4),
                      Expanded(child: Text(kos.lokasi)),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: isFavorit ? 'Hapus dari favorit' : 'Tambah ke favorit',
              onPressed: onFavoritePressed,
              icon: Icon(
                isFavorit ? Icons.favorite : Icons.favorite_border,
                color: isFavorit ? Colors.red : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
