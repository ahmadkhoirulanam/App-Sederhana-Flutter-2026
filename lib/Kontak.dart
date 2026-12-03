import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Telepon extends StatelessWidget {
  const Telepon({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('URL Launcher')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                launchUrl(Uri.parse('https://simekar.upgris.ac.id'));
              },
              child: const Text('Masuk ke SIMEKAR UPGRIS'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                launchUrl(Uri.parse('tel:081234567890'));
              },
              child: const Text('Telepon'),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                launchUrl(
                  Uri.parse(
                    'sms:081234567890?body=${Uri.encodeComponent('Halo')}',
                  ),
                );
              },
              child: const Text('SMS'),
            ),
            SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                final pesan =
                    'Halo, saya ingin bertanya mengenai informasi lebih lanjut. Terima kasih.';

                launchUrl(
                  Uri.parse(
                    'https://wa.me/6281234567890?text=${Uri.encodeComponent(pesan)}',
                  ),
                );
              },

              child: const Text('WhatsApp Kami'),
            ),
          ],
        ),
      ),
    );
  }
}
