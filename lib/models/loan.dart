class Loan {
  final int id;
  final int bookId;
  final int userId;
  final DateTime tanggalPinjam;
  final DateTime? tanggalKembali;
  final String status;

  Loan({
    required this.id,
    required this.bookId,
    required this.userId,
    required this.tanggalPinjam,
    this.tanggalKembali,
    required this.status,
  });

  factory Loan.fromJson(Map<String, dynamic> json) {
    return Loan(
      id: json['id'],
      bookId: json['book_id'],
      userId: json['user_id'],
      tanggalPinjam: DateTime.parse(json['tanggal_pinjam']),
      tanggalKembali: json['tanggal_kembali'] != null
          ? DateTime.parse(json['tanggal_kembali'])
          : null,
      status: json['status'],
    );
  }
}
