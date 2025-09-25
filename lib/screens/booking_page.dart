import 'package:flutter/material.dart';
import 'jadwal_page.dart';

class BookingPage extends StatefulWidget {
  const BookingPage({super.key});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  String? selectedLapangan;
  DateTime? selectedDate;
  TimeOfDay? selectedTime;

  final lapanganList = ["Lapangan Indoor", "Lapangan Outdoor"];

  void _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(DateTime.now().year + 1),
    );
    if (date != null) setState(() => selectedDate = date);
  }

  void _pickTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (time != null) setState(() => selectedTime = time);
  }

  void _book() {
    if (selectedLapangan != null &&
        selectedDate != null &&
        selectedTime != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => JadwalPage(
            bookingData: {
              "lapangan": selectedLapangan!,
              "tanggal":
                  "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
              "waktu":
                  "${selectedTime!.hour}:${selectedTime!.minute.toString().padLeft(2, '0')}",
            },
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Lengkapi data booking!")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Booking Lapangan"),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: "Pilih Lapangan"),
              items: lapanganList
                  .map((lap) => DropdownMenuItem(value: lap, child: Text(lap)))
                  .toList(),
              value: selectedLapangan,
              onChanged: (val) => setState(() => selectedLapangan = val),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _pickDate,
              child: Text(
                selectedDate == null
                    ? "Pilih Tanggal"
                    : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _pickTime,
              child: Text(
                selectedTime == null
                    ? "Pilih Jam"
                    : "${selectedTime!.hour}:${selectedTime!.minute.toString().padLeft(2, '0')}",
              ),
            ),
            const Spacer(),
            ElevatedButton.icon(
              icon: const Icon(Icons.check),
              label: const Text("Booking"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
              ),
              onPressed: _book,
            ),
          ],
        ),
      ),
    );
  }
}
