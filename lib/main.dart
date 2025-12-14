import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.black,
        scaffoldBackgroundColor: const Color(0xFFF4F6FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          centerTitle: true,
        ),
      ),
      home: const VipPage(),
    );
  }
}

class VipPage extends StatefulWidget {
  const VipPage({super.key});

  @override
  State<VipPage> createState() => _VipPageState();
}

class _VipPageState extends State<VipPage> {
  final phoneCtrl = TextEditingController();
  bool loading = false;
  String message = "";
  List odds = [];

  Future<void> pay() async {
    setState(() {
      loading = true;
      message = "";
    });

    await http.post(
      Uri.parse("http://127.0.0.1:8000/pay/manual"),
      body: {"phone": phoneCtrl.text},
    );

    setState(() {
      loading = false;
      message = "📞 Garaac *883*0907107461*5# kadib sug admin approval";
    });
  }

  Future<void> loadOdds() async {
    setState(() {
      loading = true;
      message = "";
    });

    final res = await http.get(
      Uri.parse("http://127.0.0.1:8000/vip/odds/${phoneCtrl.text}"),
    );

    if (res.statusCode == 200) {
      odds = jsonDecode(res.body)["odds"];
    } else {
      message = "🔒 VIP Locked – sug approval";
    }

    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("VIP AI ODDS 🔥")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    TextField(
                      controller: phoneCtrl,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        labelText: "Phone Number",
                        prefixIcon: Icon(Icons.phone),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: pay,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: const Text("Pay \$5 (Sahal)"),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: loadOdds,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: const Text("Load VIP Odds"),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            if (loading) const CircularProgressIndicator(),
            if (message.isNotEmpty)
              Padding(
                padding: const EdgeInsets.all(8),
                child: Text(message),
              ),
            Expanded(
              child: ListView.builder(
                itemCount: odds.length,
                itemBuilder: (_, i) {
                  final o = odds[i];
                  return Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: ListTile(
                      title: Text(
                        o["match"],
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(o["selection"]),
                      trailing: Chip(
                        label: Text("${o["confidence"]}%"),
                        backgroundColor: Colors.green.shade100,
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
