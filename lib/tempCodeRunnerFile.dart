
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