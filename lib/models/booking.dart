class Booking {
  String lapangan;
  DateTime tanggal;
  String waktu;

  Booking(this.lapangan, this.tanggal, this.waktu);

  String get info =>
      "$lapangan - ${tanggal.day}/${tanggal.month}/${tanggal.year} - $waktu";
}
