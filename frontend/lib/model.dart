class Mahasiswa {
  final String nim;
  final String nama;
  final String jurusan;
  final String fakultas;
  final String alamat;
  final String telp;
  final String email;
  final String tglLahir;

  Mahasiswa({
    required this.nim,
    required this.nama,
    required this.jurusan,
    required this.fakultas,
    required this.alamat,
    required this.telp,
    required this.email,
    required this.tglLahir,
  });

  factory Mahasiswa.fromJson(Map<String, dynamic> json) => Mahasiswa(
        nim: json['nim'],
        nama: json['nama'],
        jurusan: json['jurusan'],
        fakultas: json['fakultas'],
        alamat: json['alamat'],
        telp: json['telp'],
        email: json['email'],
        tglLahir: json['tgl_lahir'],
      );

  Map<String, dynamic> toJson() => {
        'nim': nim,
        'nama': nama,
        'jurusan': jurusan,
        'fakultas': fakultas,
        'alamat': alamat,
        'telp': telp,
        'email': email,
        'tgl_lahir': tglLahir,
      };
}