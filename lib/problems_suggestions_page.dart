import 'package:flutter/material.dart';

class ProblemsSuggestionsPage extends StatefulWidget {
  @override
  _ProblemsSuggestionsPageState createState() => _ProblemsSuggestionsPageState();
}

class _ProblemsSuggestionsPageState extends State<ProblemsSuggestionsPage> {
  final List<Map<String, String>> problems = [
    {'problem': 'Dry Skin', 'suggestion': 'Use a hydrating moisturizer daily to lock in moisture and prevent dryness. Consider using products with hyaluronic acid or ceramides.'},
    {'problem': 'Acne', 'suggestion': 'Cleanse your face twice a day with a gentle, non-comedogenic cleanser. Incorporate products with salicylic acid or benzoyl peroxide.'},
    {'problem': 'Oily Skin', 'suggestion': 'Use a mattifying primer and oil-free products. Consider using a gentle exfoliant to control excess oil production.'},
    {'problem': 'Sensitive Skin', 'suggestion': 'Opt for fragrance-free and hypoallergenic products. Avoid using harsh scrubs and opt for soothing ingredients like aloe vera and chamomile.'},
    {'problem': 'Dark Circles', 'suggestion': 'Use an eye cream with caffeine and vitamin K. Ensure you get enough sleep and consider using products with peptides for added benefits.'},
    // Hair-related problems
    {'problem': 'Dry Hair', 'suggestion': 'Use a nourishing hair mask weekly and avoid excessive heat styling. Consider products with natural oils like argan or coconut oil.'},
    {'problem': 'Oily Hair', 'suggestion': 'Use a clarifying shampoo to remove excess oil and avoid heavy conditioners. Consider using dry shampoo in between washes.'},
    {'problem': 'Frizzy Hair', 'suggestion': 'Apply a smoothing serum or leave-in conditioner. Use a wide-tooth comb and avoid brushing wet hair to reduce frizz.'},
    {'problem': 'Hair Loss', 'suggestion': 'Consider using a scalp treatment with ingredients like biotin or minoxidil. Ensure a balanced diet with adequate protein and iron.'},
    {'problem': 'Dull Hair', 'suggestion': 'Use a shine-boosting shampoo and get regular trims to keep hair healthy. Consider using a clarifying shampoo once a month to remove product buildup.'},
    {'problem': 'Split Ends', 'suggestion': 'Regularly trim your hair to remove split ends. Use a strengthening conditioner and avoid overusing heat styling tools.'},
    {'problem': 'Itchy Scalp', 'suggestion': 'Use a soothing shampoo with ingredients like tea tree oil or menthol. Avoid using hot water and consider using a gentle scalp scrub.'},
    {'problem': 'Color Fading', 'suggestion': 'Use color-safe shampoos and conditioners to maintain color vibrancy. Avoid excessive sun exposure and use UV-protectant hair products.'},
  ];

  String query = '';

  @override
  Widget build(BuildContext context) {
    // Filter the problems based on the query
    final filteredProblems = problems.where((problem) {
      return problem['problem']!.toLowerCase().contains(query.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('Problems and Suggestions'),
        backgroundColor: Colors.pink, // Match the app bar color
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              onChanged: (value) {
                setState(() {
                  query = value;
                });
              },
              decoration: InputDecoration(
                labelText: 'Enter your problem',
                border: OutlineInputBorder(),
                suffixIcon: Icon(Icons.search),
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: filteredProblems.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                      decoration: BoxDecoration(
                        color: Colors.purple[50], // Lavender background color
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.purple.withOpacity(0.3),
                            spreadRadius: 3,
                            blurRadius: 5,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple[200], // Lavender button color
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: EdgeInsets.all(16.0),
                        ),
                        onPressed: () {},
                        child: Row(
                          children: [
                            Icon(Icons.help_outline, color: Colors.white), // Symbol for help
                            SizedBox(width: 8.0),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    filteredProblems[index]['problem']!,
                                    style: TextStyle(
                                      fontSize: 18.0,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(height: 8.0),
                                  Text(
                                    filteredProblems[index]['suggestion']!,
                                    style: TextStyle(fontSize: 16.0, color: Colors.white70),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
