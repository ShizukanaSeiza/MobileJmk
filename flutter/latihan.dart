void main(List<String> args) {
  List<String> nama = ['Jono', 'Mawar', 'Melati', 'Lily'];

  // Menambah list
  nama.add("Dede");
  // Menghapus salah satu value
  nama.removeAt(4);

  // Mengambil value dari list
  print(nama);
  print(nama[2]);

  // Mengubah isi list

  print(
    nama.map((el) {
      String hasil = 'Nama kamu $el';
      return hasil;
    }).toList(),
  );

  print(nama.map(
    (el) => el == 'Jono' ? '$el 
    di blacklist' : el )
    .toList());
}
