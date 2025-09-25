import 'package:flutter/material.dart';

class JadwalPage extends StatelessWidget {
  final Map<String, String> bookingData;
  const JadwalPage({super.key, required this.bookingData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Jadwal Booking"),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          child: ListTile(
            leading: const Icon(
              Icons.sports_basketball,
              color: Colors.orange,
              size: 40,
            ),
            title: Text(bookingData["lapangan"] ?? ""),
            subtitle: Text(
              "Tanggal: ${bookingData["tanggal"]}\nJam: ${bookingData["waktu"]}",
            ),
          ),
        ),
      ),
    );
  }
}
