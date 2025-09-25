// lib/screens/home_page.dart
import 'package:flutter/material.dart';
import '../models/booking.dart';
import 'booking_page.dart';
import 'jadwal_page.dart';
import 'login_page.dart';

class HomePage extends StatefulWidget {
  final String username;
  const HomePage({super.key, required this.username});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // List Booking dengan konsep OOP
  final List<Booking> bookings = [
    Booking("Lapangan Indoor", DateTime(2025, 9, 25), "09:00"),
    Booking("Lapangan Outdoor", DateTime(2025, 9, 26), "15:00"),
    Booking("Lapangan Indoor", DateTime(2025, 9, 27), "18:00"),
  ];

  void _logout(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  void _goToDetail(BuildContext context, Booking booking) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => JadwalPage(
          bookingData: {
            "lapangan": booking.lapangan,
            "tanggal":
                "${booking.tanggal.day}/${booking.tanggal.month}/${booking.tanggal.year}",
            "waktu": booking.waktu,
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("HoopRent"),
          backgroundColor: Colors.orange,
          actions: [
            IconButton(
              icon: const Icon(Icons.logout),
              tooltip: "Logout",
              onPressed: () => _logout(context),
            ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.sports_basketball), text: "Booking"),
              Tab(icon: Icon(Icons.list), text: "Daftar Booking"),
              Tab(icon: Icon(Icons.calendar_month), text: "Jadwal"),
              Tab(icon: Icon(Icons.person), text: "Profil"),
            ],
          ),
        ),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.black87, Colors.orange],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: TabBarView(
            children: [
              // Tab Booking
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Selamat datang, ${widget.username}!",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.sports_basketball),
                      label: const Text("Booking Lapangan"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 16,
                        ),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const BookingPage(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              // Tab Daftar Booking (List dengan OOP)
              ListView.builder(
                itemCount: bookings.length,
                itemBuilder: (context, index) {
                  final booking = bookings[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: ListTile(
                      leading: const Icon(
                        Icons.sports_basketball,
                        color: Colors.orange,
                      ),
                      title: Text(booking.lapangan),
                      subtitle: Text(
                        "Tanggal: ${booking.tanggal.day}/${booking.tanggal.month}/${booking.tanggal.year}\nJam: ${booking.waktu}",
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () => _goToDetail(context, booking),
                    ),
                  );
                },
              ),
              // Tab Jadwal
              Center(
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.calendar_month),
                  label: const Text("Lihat Jadwal Booking"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => JadwalPage(
                          bookingData: {
                            "lapangan": "Belum ada booking",
                            "tanggal": "-",
                            "waktu": "-",
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
              // Tab Profil
              Center(
                child: Container(
                  width: 320,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.95),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.person, size: 60, color: Colors.orange),
                      const SizedBox(height: 16),
                      Text(
                        widget.username,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.orange,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "Role: User",
                        style: TextStyle(fontSize: 16, color: Colors.black87),
                      ),
                      const Divider(height: 32),
                      const Text(
                        "Aplikasi Rental Lapangan Basket",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "Dibuat oleh:\nFaiz Ramadhani Ghilman Nugroho",
                        style: TextStyle(fontSize: 14, color: Colors.black54),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
