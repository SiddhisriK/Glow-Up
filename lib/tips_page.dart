import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class TipsPage extends StatefulWidget {
  @override
  _TipsPageState createState() => _TipsPageState();
}

class _TipsPageState extends State<TipsPage> {
  final List<Map<String, dynamic>> tips = [
    // Skincare Tips
    {
      'title': 'Moisturize Daily',
      'content': 'Apply a good moisturizer every morning and night to keep your skin hydrated and soft.',
      'icon': Icons.water_drop,
    },
    {
      'title': 'Use Sunscreen',
      'content': 'Always apply sunscreen with SPF 30+ before going outside to protect your skin from UV damage.',
      'icon': Icons.wb_sunny,
    },
    {
      'title': 'Gentle Cleansing',
      'content': 'Use a gentle cleanser suited to your skin type to avoid stripping natural oils.',
      'icon': Icons.clean_hands,
    },
    {
      'title': 'Exfoliate Weekly',
      'content': 'Exfoliate 1-2 times a week to remove dead skin cells and brighten your skin.',
      'icon': Icons.explore,
    },
    {
      'title': 'Stay Hydrated',
      'content': 'Drink plenty of water daily to keep your skin healthy and glowing.',
      'icon': Icons.local_drink,
    },

    // Haircare Tips
    {
      'title': 'Oil Your Hair',
      'content': 'Massage your scalp with coconut or argan oil once or twice a week to nourish hair.',
      'icon': Icons.circle, // placeholder icon
    },
    {
      'title': 'Avoid Heat Styling',
      'content': 'Limit the use of hair dryers and straighteners to prevent hair damage.',
      'icon': Icons.no_food, // placeholder icon
    },
    {
      'title': 'Trim Regularly',
      'content': 'Get regular trims every 6-8 weeks to avoid split ends and promote healthy growth.',
      'icon': Icons.content_cut,
    },
    {
      'title': 'Use Mild Shampoo',
      'content': 'Choose a sulfate-free shampoo that suits your hair type to maintain natural oils.',
      'icon': Icons.bathtub, // placeholder icon if available
    },
    {
      'title': 'Protect From Sun',
      'content': 'Cover your hair or use hair sunscreen when exposed to the sun for long periods.',
      'icon': Icons.wb_sunny,
    },
  ];

  late List<Map<String, dynamic>> filteredTips;
  TextEditingController searchController = TextEditingController();
  TextEditingController userMessageController = TextEditingController();

  List<Map<String, String>> messages = []; // Stores chat messages

  @override
  void initState() {
    super.initState();
    filteredTips = tips;
    searchController.addListener(() {
      filterTips();
    });
  }

  void filterTips() {
    final query = searchController.text.toLowerCase();
    setState(() {
      filteredTips = tips.where((tip) {
        final titleLower = tip['title'].toString().toLowerCase();
        final contentLower = tip['content'].toString().toLowerCase();
        return titleLower.contains(query) || contentLower.contains(query);
      }).toList();
    });
  }

  // Gemini API call
  Future<String> getGeminiResponse(String prompt) async {
    const apiKey = 'AIzaSyBye4n5ZuosjuEIw8R2SKRm-1fEtFlVVMk';
    const model = 'gemini-pro';
    final url =
        Uri.parse('https://generativelanguage.googleapis.com/v1beta/models/$model:generateContent?key=$apiKey');

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        "contents": [
          {
            "parts": [
              {"text": prompt}
            ]
          }
        ]
      }),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final text = data['candidates'][0]['content']['parts'][0]['text'];
      return text ?? 'No response';
    } else {
      return 'Error: ${response.reasonPhrase}';
    }
  }

  void showChatDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: Container(
            padding: EdgeInsets.all(16.0),
            height: 500,
            child: Column(
              children: [
                Text('GlowUp ChatBot 💬', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Expanded(
                  child: ListView.builder(
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final msg = messages[index];
                      return Align(
                        alignment: msg['role'] == 'user'
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Container(
                          margin: EdgeInsets.symmetric(vertical: 4),
                          padding: EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: msg['role'] == 'user' ? Colors.pink[100] : Colors.grey[200],
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(msg['text'] ?? ''),
                        ),
                      );
                    },
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: userMessageController,
                        decoration: InputDecoration(hintText: 'Ask something...'),
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.send),
                      onPressed: () async {
                        final userText = userMessageController.text.trim();
                        if (userText.isEmpty) return;

                        setState(() {
                          messages.add({'role': 'user', 'text': userText});
                          userMessageController.clear();
                        });

                        final responseText = await getGeminiResponse(userText);

                        setState(() {
                          messages.add({'role': 'bot', 'text': responseText});
                        });
                      },
                    )
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Beauty Tips'),
        backgroundColor: Colors.pink,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                labelText: 'Search Tips',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
            ),
            SizedBox(height: 16.0),
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10.0,
                  mainAxisSpacing: 10.0,
                  childAspectRatio: 3.0,
                ),
                itemCount: filteredTips.length,
                itemBuilder: (context, index) {
                  final tip = filteredTips[index];
                  return Container(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pink[100],
                        foregroundColor: Colors.pink,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                      ),
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              title: Text(tip['title']!,
                                  style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold)),
                              content: Text(tip['content']!, style: TextStyle(fontSize: 16.0)),
                              actions: [
                                TextButton(
                                  child: Text('Close'),
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                ),
                              ],
                            );
                          },
                        );
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (tip.containsKey('icon'))
                            Icon(tip['icon'], color: Colors.pink, size: 24.0),
                          SizedBox(width: 8.0),
                          Expanded(
                            child: Text(
                              tip['title']!,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: 16.0, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: showChatDialog,
        backgroundColor: Colors.pink,
        child: Icon(Icons.chat_bubble_outline),
      ),
    );
  }
}
