import 'package:flutter/material.dart';

class HelpView extends StatelessWidget {
  const HelpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        title: const Text(
          "Bantuan",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                children: [

                  Icon(
                    Icons.support_agent,
                    size: 60,
                    color: Colors.white,
                  ),

                  SizedBox(height: 15),

                  Text(
                    "Ada yang bisa kami bantu?",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Temukan jawaban dari pertanyaan yang sering diajukan mengenai penggunaan aplikasi Electronic Store.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Pertanyaan Umum",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 15),

            _helpTile(
              Icons.person_add_alt_1,
              "Bagaimana cara membuat akun?",
            ),

            _helpTile(
              Icons.shopping_cart_checkout,
              "Bagaimana cara melakukan pemesanan?",
            ),

            _helpTile(
              Icons.payment,
              "Bagaimana cara melakukan pembayaran?",
            ),

            _helpTile(
              Icons.local_shipping,
              "Bagaimana cara melacak pesanan?",
            ),

            _helpTile(
              Icons.lock_reset,
              "Bagaimana cara mengubah password?",
            ),

            _helpTile(
              Icons.support_agent,
              "Hubungi Customer Service",
            ),

            const SizedBox(height: 30),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Text(
                    "Masih membutuhkan bantuan?",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),

                  SizedBox(height: 15),

                  Row(
                    children: [

                      Icon(
                        Icons.email,
                        color: Colors.blue,
                      ),

                      SizedBox(width: 10),

                      Text(
                        "support@electronicstore.com",
                      ),

                    ],
                  ),

                  SizedBox(height: 12),

                  Row(
                    children: [

                      Icon(
                        Icons.phone,
                        color: Colors.green,
                      ),

                      SizedBox(width: 10),

                      Text(
                        "+62 812-3456-7890",
                      ),

                    ],
                  ),

                ],
              ),
            ),

          ],
        ),
      ),
    );
  }

  static Widget _helpTile(
    IconData icon,
    String title,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),

      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.blue.shade50,
          child: Icon(
            icon,
            color: Colors.blue,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
        ),
      ),
    );
  }
}