import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// =====================
//   GLOBAL COLORS
// =====================

const Color kPrimaryDark = Color(0xFF18172B);
const Color kAccentYellow = Color(0xFFFED42A);
const Color kBackground = Color(0xFFF4F4F6);

// =====================
//   DATA MODELS
// =====================

class FutsalField {
  final String id;
  final String name;
  final String location;
  final String imageUrl;
  final double distanceKm;
  final double pricePerHour;
  final double rating;
  final int reviewCount;
  final bool hasDiscount;
  final String description;
  final List<String> facilities;
  final List<FieldReview> reviews;

  FutsalField({
    required this.id,
    required this.name,
    required this.location,
    required this.imageUrl,
    required this.distanceKm,
    required this.pricePerHour,
    required this.rating,
    required this.reviewCount,
    required this.hasDiscount,
    required this.description,
    required this.facilities,
    required this.reviews,
  });
}

class FieldReview {
  final String userName;
  final String comment;

  FieldReview({required this.userName, required this.comment});
}

enum PaymentMethod { bankTransfer, qris }

// SAMPLE DATA
List<FutsalField> futsalFields = [
  FutsalField(
    id: '1',
    name: 'CGV Sport Hall FX',
    location: 'Jl. Jend. Sudirman No.25, Jakarta Pusat',
    imageUrl: 'https://picsum.photos/seed/futsal1/800/500',
    distanceKm: 1.6,
    pricePerHour: 300000,
    rating: 4.2,
    reviewCount: 40,
    hasDiscount: true,
    description:
        'Lapangan futsal indoor dengan lantai berkualitas dan fasilitas lengkap.',
    facilities: ['Kantin', 'Ruang Ganti', 'Parkir Luas', 'Mushola'],
    reviews: [
      FieldReview(
        userName: 'Andi',
        comment: 'Lapangan bagus dan rapi. Worth it!',
      ),
      FieldReview(
        userName: 'Harun',
        comment: 'Staff ramah dan suasana nyaman.',
      ),
    ],
  ),
];

// =====================
//     APP ROOT
// =====================

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyFutsal.id',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: kPrimaryDark,
        scaffoldBackgroundColor: kBackground,
        useMaterial3: false,
      ),
      home: const SplashScreen(),
    );
  }
}

// =====================
//     SPLASH SCREEN
// =====================

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const WelcomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kAccentYellow,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            CircleAvatar(
              radius: 70,
              backgroundColor: Colors.white,
              child: Icon(Icons.sports_soccer, size: 60, color: kPrimaryDark),
            ),
            SizedBox(height: 20),
            Text(
              "MyFutsal.id",
              style: TextStyle(
                color: kPrimaryDark,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 6),
            Text(
              "Sewa lapangan menjadi mudah",
              style: TextStyle(color: kPrimaryDark),
            )
          ],
        ),
      ),
    );
  }
}

// =============================
//      WELCOME SCREEN
// =============================

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Image.network(
                    'https://picsum.photos/seed/futsal-illustration/400/250',
                    height: 240,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Welcome to MyFutsal',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: kPrimaryDark,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Temukan lapangan futsal terbaik di dekatmu.',
                style: TextStyle(fontSize: 14),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryDark,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const PhoneLoginScreen(),
                      ),
                    );
                  },
                  child: const Text("Daftar dengan Nomor Handphone",
                      style: TextStyle(color: Colors.white)),
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  icon: const Icon(Icons.g_mobiledata, size: 28),
                  label: const Text("Daftar dengan Google"),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const RoleSelectionScreen(
                          phoneNumber: "Google",
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 14),
              Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const PhoneLoginScreen(isLogin: true),
                      ),
                    );
                  },
                  child: const Text(
                    "Sudah punya akun? Masuk",
                    style: TextStyle(
                      decoration: TextDecoration.underline,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================
//      PHONE LOGIN
// =============================

class PhoneLoginScreen extends StatefulWidget {
  final bool isLogin;
  const PhoneLoginScreen({super.key, this.isLogin = false});

  @override
  State<PhoneLoginScreen> createState() => _PhoneLoginScreenState();
}

class _PhoneLoginScreenState extends State<PhoneLoginScreen> {
  final TextEditingController _phone = TextEditingController();

  bool get _valid => _phone.text.length >= 9;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Masukkan nomor handphone aktif:",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: kPrimaryDark,
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: const Text("+62"),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _phone,
                    keyboardType: TextInputType.phone,
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(
                      hintText: "8123456789",
                      border: UnderlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _valid
                    ? () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => OTPVerificationScreen(
                              phoneNumber: "+62${_phone.text}",
                            ),
                          ),
                        );
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _valid ? kPrimaryDark : Colors.grey,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text("Lanjut"),
              ),
            )
          ],
        ),
      ),
    );
  }
}

// =============================
//      OTP SCREEN
// =============================

class OTPVerificationScreen extends StatefulWidget {
  final String phoneNumber;
  const OTPVerificationScreen({super.key, required this.phoneNumber});

  @override
  State<OTPVerificationScreen> createState() => _OTPVerificationScreenState();
}

class _OTPVerificationScreenState extends State<OTPVerificationScreen> {
  final TextEditingController _otp = TextEditingController();

  bool get ready => _otp.text.length == 4;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Masukkan kode OTP yang dikirim ke ${widget.phoneNumber}",
              style: const TextStyle(
                fontSize: 16,
                color: kPrimaryDark,
              ),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _otp,
              maxLength: 4,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                counterText: "",
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                hintText: "••••",
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: ready
                    ? () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => RoleSelectionScreen(
                              phoneNumber: widget.phoneNumber,
                            ),
                          ),
                        );
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                    backgroundColor: ready ? kPrimaryDark : Colors.grey),
                child: const Text("Verifikasi"),
              ),
            )
          ],
        ),
      ),
    );
  }
}
// =============================
//      ROLE SELECTION
// =============================

class RoleSelectionScreen extends StatefulWidget {
  final String phoneNumber;
  const RoleSelectionScreen({super.key, required this.phoneNumber});

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen> {
  String _selected = "Penyewa";

  @override
  Widget build(BuildContext context) {
    bool isManager = _selected == "Pengelola";
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Masuk Sebagai",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: kPrimaryDark,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: _RoleCard(
                    label: "Pengelola",
                    selected: isManager,
                    onTap: () => setState(() => _selected = "Pengelola"),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _RoleCard(
                    label: "Penyewa",
                    selected: !isManager,
                    onTap: () => setState(() => _selected = "Penyewa"),
                  ),
                ),
              ],
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryDark,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => HomeScreen(
                        userName: "Alfan",
                        isManager: isManager,
                      ),
                    ),
                  );
                },
                child: const Text("Masuk"),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

const _RoleCard({
  Key? key,
  required this.label,
  required this.selected,
  required this.onTap,
}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    bool isManager = label == "Pengelola";
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected ? kPrimaryDark : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Icon(
              isManager ? Icons.manage_accounts : Icons.person,
              size: 42,
              color: selected ? kAccentYellow : kPrimaryDark,
            ),
            const SizedBox(height: 10),
            Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: selected ? Colors.white : kPrimaryDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================
//          HOME SCREEN
// =============================

class HomeScreen extends StatefulWidget {
  final String userName;
  final bool isManager;

  const HomeScreen({
    super.key,
    required this.userName,
    required this.isManager,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int bottomIndex = 0;
  String filter = "Terdekat";

  @override
  Widget build(BuildContext context) {
    bool isManager = widget.isManager;

    return Scaffold(
      backgroundColor: kBackground,
      appBar: _buildHeader(context),
      body: bottomIndex == 0 ? _buildHomeList() : _buildProfile(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: bottomIndex,
        selectedItemColor: kPrimaryDark,
        onTap: (i) => setState(() => bottomIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Beranda"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
        ],
      ),
      floatingActionButton: isManager && bottomIndex == 0
          ? FloatingActionButton.extended(
              backgroundColor: kAccentYellow,
              icon: const Icon(Icons.add, color: kPrimaryDark),
              label: const Text(
                "Tambah Lapangan",
                style: TextStyle(color: kPrimaryDark),
              ),
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AddFieldScreen()),
                );
                setState(() {}); // refresh
              },
            )
          : null,
    );
  }

  // HEADER APPBAR
  PreferredSizeWidget _buildHeader(BuildContext context) {
    return AppBar(
      backgroundColor: kPrimaryDark,
      automaticallyImplyLeading: false,
      toolbarHeight: 120,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Halo, ${widget.userName}",
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
          const SizedBox(height: 6),
          const Text(
            "Mau sewa lapangan dimana?",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          _buildSearchBar(),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.chat_bubble_outline, color: Colors.white),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ChatScreen()),
            );
          },
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: const [
                Icon(Icons.search, color: Colors.white),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "Cari Lapangan di Jakarta",
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: const [
              Icon(Icons.location_on, size: 18),
              SizedBox(width: 4),
              Text("Jakarta"),
            ],
          ),
        ),
      ],
    );
  }

  // BODY LIST HOME
  Widget _buildHomeList() {
    return ListView(
      padding: const EdgeInsets.only(top: 18, bottom: 18),
      children: [
        _buildFilterChips(),
        const SizedBox(height: 18),
        _sectionTitle("Rekomendasi untuk kamu"),
        const SizedBox(height: 8),
        _buildHorizontalCards(),
        const SizedBox(height: 24),
        _sectionTitle("Tersedia di sekitar kamu"),
        const SizedBox(height: 10),
        ...futsalFields.map((f) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: _FieldListCard(field: f),
            )),
      ],
    );
  }

  Widget _buildFilterChips() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          _chip("Terdekat"),
          const SizedBox(width: 6),
          _chip("Termurah"),
          const SizedBox(width: 6),
          _chip("Fasilitas Lengkap"),
        ],
      ),
    );
  }

  Widget _chip(String label) {
    bool sel = filter == label;
    return ChoiceChip(
      label: Text(label),
      selected: sel,
      selectedColor: kAccentYellow,
      onSelected: (_) => setState(() => filter = label),
    );
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
          color: kPrimaryDark,
        ),
      ),
    );
  }

  Widget _buildHorizontalCards() {
    return SizedBox(
      height: 220,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: futsalFields.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (_, i) => _RecommendationCard(field: futsalFields[i]),
      ),
    );
  }

  Widget _buildProfile() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.person, size: 64, color: kPrimaryDark),
          SizedBox(height: 8),
          Text("Profil sederhana untuk demo"),
        ],
      ),
    );
  }
}

// =============================
//    RECOMMENDATION CARD
// =============================

class _RecommendationCard extends StatelessWidget {
  final FutsalField field;

 const _RecommendationCard({
  Key? key,
  required this.field,
}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => FieldDetailScreen(field: field)),
      ),
      child: Container(
        width: 250,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.05),
              blurRadius: 8,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(18)),
              child: Image.network(
                field.imageUrl,
                height: 130,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    field.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: kPrimaryDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star,
                          color: Colors.orangeAccent, size: 16),
                      const SizedBox(width: 4),
                      Text("${field.rating} (${field.reviewCount})"),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Rp ${field.pricePerHour.toStringAsFixed(0)}/jam",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: kPrimaryDark,
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

// =============================
//      VERTICAL LIST CARD
// =============================

class _FieldListCard extends StatelessWidget {
  final FutsalField field;

  const _FieldListCard({
    Key? key,
    required this.field,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => FieldDetailScreen(field: field)),
      ),
      child: Container(
        // ... lanjut kode kamu
      ),
    );
  }
}


// =============================
//           CHAT
// =============================

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class ChatMessage {
  final String text;
  final bool fromMe;

  ChatMessage(this.text, this.fromMe);
}

class _ChatScreenState extends State<ChatScreen> {
  final List<ChatMessage> messages = [
    ChatMessage("Halo, apakah masih ada slot untuk booking lapangan 2?", true),
  ];

  final TextEditingController c = TextEditingController();

  void send() {
    if (c.text.trim().isEmpty) return;
    setState(() {
      messages.add(ChatMessage(c.text.trim(), true));
      messages.add(ChatMessage("Baik, kami cek dulu ya.", false));
      c.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Chat Penyewa")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: messages.length,
              itemBuilder: (_, i) {
                final m = messages[i];
                return Align(
                  alignment: m.fromMe
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: m.fromMe ? kPrimaryDark : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      m.text,
                      style: TextStyle(
                        color: m.fromMe ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: c,
                    decoration: const InputDecoration(
                      hintText: "Tulis pesan...",
                      border: InputBorder.none,
                    ),
                    onSubmitted: (_) => send(),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: send,
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

// =============================
//     ADD FIELD (PENGELOLA)
// =============================

class AddFieldScreen extends StatefulWidget {
  const AddFieldScreen({super.key});

  @override
  State<AddFieldScreen> createState() => _AddFieldScreenState();
}

class _AddFieldScreenState extends State<AddFieldScreen> {
  final keyForm = GlobalKey<FormState>();
  final nameC = TextEditingController();
  final locC = TextEditingController();
  final priceC = TextEditingController();
  final imgC = TextEditingController();

  @override
  void dispose() {
    nameC.dispose();
    locC.dispose();
    priceC.dispose();
    imgC.dispose();
    super.dispose();
  }

  void save() {
    if (!keyForm.currentState!.validate()) return;

    futsalFields.add(
      FutsalField(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: nameC.text.trim(),
        location: locC.text.trim(),
        imageUrl: imgC.text.trim().isEmpty
            ? "https://picsum.photos/seed/new/800/500"
            : imgC.text.trim(),
        distanceKm: 2.0,
        pricePerHour: double.tryParse(priceC.text.trim()) ?? 0,
        rating: 0,
        reviewCount: 0,
        hasDiscount: false,
        description: "Lapangan baru ditambahkan oleh pengelola.",
        facilities: const ["Ruang Ganti"],
        reviews: const [],
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Lapangan")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: keyForm,
          child: ListView(
            children: [
              const Text(
                "Isi data lapangan baru:",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: kPrimaryDark,
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: nameC,
                decoration: const InputDecoration(
                  labelText: "Nama Lapangan",
                  border: OutlineInputBorder(),
                ),
                validator: (v) => v!.isEmpty ? "Harus diisi" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: locC,
                decoration: const InputDecoration(
                  labelText: "Lokasi",
                  border: OutlineInputBorder(),
                ),
                validator: (v) => v!.isEmpty ? "Harus diisi" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: priceC,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Harga per jam (contoh: 250000)",
                  border: OutlineInputBorder(),
                ),
                validator: (v) => v!.isEmpty ? "Harus diisi" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: imgC,
                decoration: const InputDecoration(
                  labelText: "URL Gambar (opsional)",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: kAccentYellow,
                  foregroundColor: kPrimaryDark,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: save,
                child: const Text("Simpan Lapangan"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
// ====== DETAIL LAPANGAN ======

class FieldDetailScreen extends StatelessWidget {
  final FutsalField field;

  const FieldDetailScreen({super.key, required this.field});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black87,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(24),
                        bottomRight: Radius.circular(24),
                      ),
                      child: Image.network(
                        field.imageUrl,
                        height: 220,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      left: 16,
                      bottom: 16,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: kAccentYellow,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.place,
                                size: 16, color: kPrimaryDark),
                            const SizedBox(width: 4),
                            Text(
                              '${field.distanceKm.toStringAsFixed(1)} km',
                              style: const TextStyle(
                                  color: kPrimaryDark,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        field.name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: kPrimaryDark,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.star,
                              color: Colors.orangeAccent, size: 18),
                          const SizedBox(width: 4),
                          Text(
                            '${field.rating} (${field.reviewCount})',
                            style: const TextStyle(fontSize: 13),
                          ),
                          const SizedBox(width: 8),
                          if (field.hasDiscount)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.green.shade100,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text(
                                '10% Discount area',
                                style: TextStyle(
                                    color: Colors.green, fontSize: 11),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        field.location,
                        style:
                            const TextStyle(fontSize: 13, color: Colors.black87),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          const Icon(Icons.map_outlined, size: 18),
                          const SizedBox(width: 4),
                          Text(
                            'Buka di Google Maps',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.blue.shade700,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Fasilitas',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: kPrimaryDark,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: field.facilities
                            .map(
                              (e) => Chip(
                                label: Text(e),
                                backgroundColor: Colors.white,
                              ),
                            )
                            .toList(),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Review',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: kPrimaryDark,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...field.reviews.map(
                        (r) => Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                r.userName,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: kPrimaryDark,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                r.comment,
                                style: const TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            color: Colors.white,
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Harga lapangan perjam'),
                    Text(
                      'Rp ${field.pricePerHour.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: kPrimaryDark,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kAccentYellow,
                    foregroundColor: kPrimaryDark,
                    padding: const EdgeInsets.symmetric(
                        vertical: 14, horizontal: 24),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => OrderSummaryScreen(field: field),
                      ),
                    );
                  },
                  child: const Text('Sewa Sekarang'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
// ====== ORDER SUMMARY ======

class OrderSummaryScreen extends StatefulWidget {
  final FutsalField field;
  const OrderSummaryScreen({super.key, required this.field});

  @override
  State<OrderSummaryScreen> createState() => _OrderSummaryScreenState();
}

class _OrderSummaryScreenState extends State<OrderSummaryScreen> {
  PaymentMethod? paymentMethod;

  @override
  Widget build(BuildContext context) {
    final field = widget.field;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryDark,
        foregroundColor: Colors.white,
        title: const Text('Pesanan Anda'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              children: [
                _OrderSection(
                  title: 'Data Pesanan',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('Sabtu, 3 Januari 2023',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      SizedBox(height: 4),
                      Text('Lapangan 2'),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                _OrderSection(
                  title: 'Pemesan',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('Alfan',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      SizedBox(height: 4),
                      Text('+62812345678'),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                _OrderSection(
                  title: 'Pembayaran',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        paymentMethod == null
                            ? 'Pilih Metode Pembayaran'
                            : paymentMethod == PaymentMethod.bankTransfer
                                ? 'BCA Transfer BCA'
                                : 'OVO (QRIS)',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () async {
                            final selected =
                                await Navigator.push<PaymentMethod>(
                              context,
                              MaterialPageRoute(
                                builder: (_) => PaymentMethodSelectionScreen(
                                  current: paymentMethod,
                                ),
                              ),
                            );
                            if (selected != null) {
                              setState(() {
                                paymentMethod = selected;
                              });
                            }
                          },
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: kAccentYellow),
                          ),
                          child: const Text('Ubah'),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Harga Total'),
                    Text(
                      'Rp ${field.pricePerHour.toStringAsFixed(0)}',
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const Spacer(),
                SizedBox(
                  width: 150,
                  child: ElevatedButton(
                    onPressed: paymentMethod == null
                        ? null
                        : () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => PaymentConfirmationScreen(
                                  field: field,
                                  paymentMethod: paymentMethod!,
                                ),
                              ),
                            );
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          paymentMethod == null ? Colors.grey : kAccentYellow,
                      foregroundColor: kPrimaryDark,
                    ),
                    child: const Text('Pembayaran'),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _OrderSection extends StatelessWidget {
  final String title;
  final Widget child;

  const _OrderSection({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, color: kPrimaryDark)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}
// ====== PILIH METODE PEMBAYARAN ======

class PaymentMethodSelectionScreen extends StatelessWidget {
  final PaymentMethod? current;
  const PaymentMethodSelectionScreen({super.key, this.current});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pilih Metode Pembayaran'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _paymentTile(
            context,
            label: 'BCA Transfer BCA',
            method: PaymentMethod.bankTransfer,
          ),
          const SizedBox(height: 12),
          _paymentTile(
            context,
            label: 'OVO (QRIS)',
            method: PaymentMethod.qris,
          ),
        ],
      ),
    );
  }

  Widget _paymentTile(BuildContext context,
      {required String label, required PaymentMethod method}) {
    final isSelected = current == method;

    return ListTile(
      tileColor: isSelected ? kAccentYellow.withOpacity(0.3) : Colors.white,
      title: Text(label),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          color: isSelected ? kAccentYellow : Colors.grey.shade300,
        ),
      ),
      trailing:
          isSelected ? const Icon(Icons.check_circle, color: kAccentYellow) : null,
      onTap: () {
        Navigator.pop(context, method);
      },
    );
  }
}
// ====== KONFIRMASI PEMBAYARAN ======

class PaymentConfirmationScreen extends StatelessWidget {
  final FutsalField field;
  final PaymentMethod paymentMethod;

  const PaymentConfirmationScreen({
    super.key,
    required this.field,
    required this.paymentMethod,
  });

  @override
  Widget build(BuildContext context) {
    final methodText = paymentMethod == PaymentMethod.bankTransfer
        ? 'Transfer BCA'
        : 'OVO (QRIS)';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryDark,
        foregroundColor: Colors.white,
        title: const Text('Konfirmasi Pembayaran'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(field.name,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: kPrimaryDark)),
                      const SizedBox(height: 8),
                      const Text('Lapangan 2 • Sabtu, 3 Januari 2023 • 18.00'),
                      const SizedBox(height: 16),
                      Text(methodText,
                          style: const TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      const Text('0123456789 a.n SportCentre'),
                      const SizedBox(height: 16),
                      Row(
                        children: const [
                          Icon(Icons.timer_outlined, color: kPrimaryDark),
                          SizedBox(width: 6),
                          Text('Lakukan pembayaran dalam'),
                          Spacer(),
                          Text('21:45',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: kPrimaryDark)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Harga Total'),
                    Text(
                      'Rp ${field.pricePerHour.toStringAsFixed(0)}',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                  ],
                ),
                const Spacer(),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kAccentYellow,
                    foregroundColor: kPrimaryDark,
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            PaymentSuccessScreen(field: field),
                      ),
                    );
                  },
                  child: const Text('Konfirmasi Pembayaran'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
// ====== PEMBAYARAN BERHASIL ======

class PaymentSuccessScreen extends StatelessWidget {
  final FutsalField field;
  const PaymentSuccessScreen({super.key, required this.field});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pembayaran Berhasil'),
        backgroundColor: kPrimaryDark,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 32),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.check_circle,
                        color: Colors.green, size: 60),
                    const SizedBox(height: 16),
                    const Text(
                      'Penyewaan Lapangan Berhasil',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    const SizedBox(height: 12),
                    Text(field.name, style: const TextStyle(color: kPrimaryDark)),
                    const SizedBox(height: 8),
                    const Text('Sabtu, 3 Januari 2023 • 18.00 • Lapangan 2'),
                    const SizedBox(height: 16),
                    Text(
                      'Total Biaya: Rp ${field.pricePerHour.toStringAsFixed(0)}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: kAccentYellow,
                foregroundColor: kPrimaryDark,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ETicketScreen(),
                  ),
                );
              },
              child: const Text('Lihat E-Tiket'),
            ),
          )
        ],
      ),
    );
  }
}
// ====== E-TICKET ======

class ETicketScreen extends StatelessWidget {
  const ETicketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('E-Tiket Anda'),
        backgroundColor: kPrimaryDark,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 32),
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: kAccentYellow,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: const [
                          Text('CGV Sport Hall FX',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: kPrimaryDark)),
                          SizedBox(height: 4),
                          Text('Lapangan 2 • Sabtu, 3 Januari 2023 • 18.00',
                              style: TextStyle(color: kPrimaryDark)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text('Booking Code',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 14)),
                    const SizedBox(height: 6),
                    const Text('3123182',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 24)),
                    const SizedBox(height: 16),
                    Container(
                      height: 150,
                      width: 150,
                      color: Colors.grey.shade300,
                      child: const Center(
                        child: Icon(Icons.qr_code, size: 96),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Tunjukkan tiket ini ke pengelola lapangan',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text('Kembali'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kAccentYellow,
                      foregroundColor: kPrimaryDark,
                    ),
                    onPressed: () {},
                    child: const Text('Unduh E-Tiket'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
