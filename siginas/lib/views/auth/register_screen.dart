import 'package:flutter/material.dart';
import 'package:siginas/services/auth_service.dart'; // Pastikan path ini benar

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final AuthService _authService = AuthService();

  final TextEditingController _schoolNameController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _npsnController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Daftar provinsi yang akan digunakan di dropdown
  final List<String> _provinces = const [
    'Aceh',
    'Sumatera Utara',
    'Sumatera Barat',
    'Riau',
    'Jambi',
    'Sumatera Selatan',
    'Bengkulu',
    'Lampung',
    'Kepulauan Bangka Belitung',
    'Kepulauan Riau',
    'DKI Jakarta',
    'Jawa Barat',
    'Jawa Tengah',
    'DI Yogyakarta',
    'Jawa Timur',
    'Banten',
    'Bali',
    'Nusa Tenggara Barat',
    'Nusa Tenggara Timur',
    'Kalimantan Barat',
    'Kalimantan Tengah',
    'Kalimantan Selatan',
    'Kalimantan Timur',
    'Kalimantan Utara',
    'Gorontalo',
    'Sulawesi Utara',
    'Sulawesi Tengah',
    'Sulawesi Selatan',
    'Sulawesi Tenggara',
    'Sulawesi Barat',
    'Maluku',
    'Maluku Utara',
    'Papua',
    'Papua Barat'
  ];

  // Daftar jenjang sekolah
  final List<String> _schoolLevels = const ['SD', 'SMP', 'SMA'];

  // State untuk menyimpan provinsi dan jenjang sekolah yang dipilih
  String? _selectedProvince;
  String? _selectedSchoolLevel; // State baru untuk jenjang sekolah

  bool _obscurePassword = true;
  bool _isLoading = false; // State untuk indikator loading

  void _togglePasswordVisibility() {
    setState(() {
      _obscurePassword = !_obscurePassword;
    });
  }

  Future<void> _register() async {
    if (_formKey.currentState!.validate()) {
      if (_selectedProvince == null) {
        _showSnackBar('Provinsi asal sekolah tidak boleh kosong',
            isError: true);
        return; // Hentikan proses registrasi jika provinsi belum dipilih
      }
      if (_selectedSchoolLevel == null) {
        // Validasi untuk jenjang sekolah
        _showSnackBar('Jenjang sekolah tidak boleh kosong', isError: true);
        return; // Hentikan proses registrasi jika jenjang sekolah belum dipilih
      }

      setState(() {
        _isLoading = true; // Tampilkan loading
      });

      final String? errorMessage = await _authService.registerUser(
        schoolName: _schoolNameController.text.trim(),
        address: _addressController.text.trim(),
        npsn: _npsnController.text.trim(),
        province: _selectedProvince!, // Kirim provinsi yang dipilih
        schoolLevel:
            _selectedSchoolLevel!, // Kirim jenjang sekolah yang dipilih
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      if (!mounted) return;
      setState(() {
        _isLoading = false; // Sembunyikan loading
      });

      if (errorMessage == null) {
        _showSnackBar(
          'Registrasi berhasil! Silakan menunggu konfirmasi dari admin.',
          isError: false,
        );
        // Kembali ke halaman login setelah registrasi berhasil
        Navigator.pop(context);
      } else {
        _showSnackBar(errorMessage, isError: true);
      }
    }
  }

  // Fungsi pembantu untuk menampilkan SnackBar
  void _showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
      ),
    );
  }

  @override
  void dispose() {
    _schoolNameController.dispose();
    _addressController.dispose();
    _npsnController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Akun Baru'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const Text(
                'Monitoring Makan Siang Gratis',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16.0, color: Colors.grey),
              ),
              const SizedBox(height: 24.0),
              TextFormField(
                controller: _schoolNameController,
                decoration: const InputDecoration(
                  labelText: 'Nama Sekolah/Instansi',
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value == null || value.isEmpty
                    ? 'Nama sekolah tidak boleh kosong'
                    : null,
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                controller: _addressController,
                decoration: const InputDecoration(
                  labelText: 'Alamat',
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
                validator: (value) => value == null || value.isEmpty
                    ? 'Alamat tidak boleh kosong'
                    : null,
              ),
              const SizedBox(height: 16.0),
              // Dropdown untuk Provinsi Asal Sekolah
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Provinsi Asal Sekolah',
                  border: OutlineInputBorder(),
                ),
                value: _selectedProvince,
                hint: const Text('Pilih Provinsi'),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedProvince = newValue;
                  });
                },
                items: _provinces.map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                validator: (value) => value == null || value.isEmpty
                    ? 'Provinsi asal sekolah tidak boleh kosong'
                    : null,
              ),
              const SizedBox(height: 16.0),
              // Dropdown untuk Jenjang Sekolah
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Jenjang Sekolah',
                  border: OutlineInputBorder(),
                ),
                value: _selectedSchoolLevel,
                hint: const Text('Pilih Jenjang'),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedSchoolLevel = newValue;
                  });
                },
                items:
                    _schoolLevels.map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                validator: (value) => value == null || value.isEmpty
                    ? 'Jenjang sekolah tidak boleh kosong'
                    : null,
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                controller: _npsnController,
                decoration: const InputDecoration(
                  labelText: 'NPSN',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) => value == null || value.isEmpty
                    ? 'NPSN tidak boleh kosong'
                    : null,
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) => value == null || !value.contains('@')
                    ? 'Masukkan email yang valid'
                    : null,
              ),
              const SizedBox(height: 16.0),
              TextFormField(
                controller: _passwordController,
                decoration: InputDecoration(
                  labelText: 'Password',
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                    ),
                    onPressed: _togglePasswordVisibility,
                  ),
                ),
                obscureText: _obscurePassword,
                validator: (value) => value == null || value.length < 6
                    ? 'Password harus lebih dari 6 karakter'
                    : null,
              ),
              const SizedBox(height: 24.0),
              ElevatedButton(
                onPressed: _isLoading ? null : _register,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  textStyle: const TextStyle(fontSize: 18.0),
                ),
                child: _isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Daftar'),
              ),
              const SizedBox(height: 16.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Sudah punya akun?'),
                  TextButton(
                    onPressed: _isLoading ? null : () => Navigator.pop(context),
                    child: const Text('Masuk'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
