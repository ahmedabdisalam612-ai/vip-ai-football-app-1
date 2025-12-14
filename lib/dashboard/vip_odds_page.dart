import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class VipOddsPage extends StatefulWidget {
  const VipOddsPage({Key? key}) : super(key: key);

  @override
  State<VipOddsPage> createState() => _VipOddsPageState();
}

class _VipOddsPageState extends State<VipOddsPage> {
  bool loading = false;
  String error = '';
  Map<String, dynamic>? result;

  final String phone = "0612345678"; // demo VIP phone

  Future<void> loadVipOdds() async {
    setState(() {
      loading = true;
      error = '';
      result = null;
    });

    try {
      final res = await http.get(
        Uri.parse("http://127.0.0.1:8000/vip-odds/$phone"),
      );

      if (res.statusCode == 200) {
        result = jsonDecode(res.body);
      } else {
        error = res.body;
      }
    } catch (e) {
      error = e.toString();
    }

    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("VIP Odds 🔒")),
      body: Center(
        child: loading
            ? const CircularProgressIndicator()
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: loadVipOdds,
                    child: const Text("Get VIP Odds"),
                  ),
                  const SizedBox(height: 20),
                  if (error.isNotEmpty)
                    Text(error, style: const TextStyle(color: Colors.red)),
                  if (result != null)
                    Text(
                      jsonEncode(result),
                      textAlign: TextAlign.center,
                    ),
                ],
              ),
      ),
    );
  }
}
