import 'package:flutter/material.dart';
import 'dart:math' as math; // For the gradient animation

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'the Grc profile',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: ProfilePage(),
    );
  }
}

class ProfilePage extends StatefulWidget {
  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage>
    with SingleTickerProviderStateMixin {
  final String imageUrl = 'https://media.licdn.com/dms/image/C560BAQFFiR2IYmFM8A/company-logo_200_200/0/1607082150098?e=2147483647&v=beta&t=qt02ltiO6tRAyCWqWB0eQcK1sC186hOtRqNLw4rrPE0';
  // If you changed imageUrl to empty string:
  // final String imageUrl = ''; // This will cause an image loading error, but not an import error

  late AnimationController _animationController;
  late Animation<double> _borderAnimation;

  final List<String> academicOffers = [ // Changed from 'skills'
    "Bachelor of science in Information technology",
    "Bachelor of science in Bussiness Administration",
    "Bachelor of science in ACCOUNTANCY",
    "Bachelor of science in Education",
    "Bachelor of science in Enterpreneurship"
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    )..repeat(reverse: true);

    _borderAnimation = Tween<double>(begin: 4.0, end: 8.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text('Global Reciprocal College'),
        centerTitle: true,
        backgroundColor: Colors.red,
        foregroundColor: Colors.black87,
        elevation: 1.0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AnimatedBuilder(
                animation: _borderAnimation,
                builder: (context, child) {
                  return Container(
                    width: 160,
                    height: 160,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.blueAccent, // Consistent color
                        width: _borderAnimation.value,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blueAccent.withOpacity(0.3 + (_borderAnimation.value - 4.0) * 0.1),
                          blurRadius: 10 + (_borderAnimation.value - 4.0) * 2,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: child,
                  );
                },
                child: ClipOval(
                  child: Image.network(
                    imageUrl, // Uses the imageUrl defined in this class
                    width: 150,
                    height: 150,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      print('Error loading image: $error');
                      return Container(
                        width: 150,
                        height: 150,
                        color: Colors.grey[300],
                        child: Icon(Icons.business, size: 80, color: Colors.grey[600]),
                      );
                    },
                    loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Center(
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.blueAccent),
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                              : null,
                        ),
                      );
                    },
                  ),
                ),
              ),
              SizedBox(height: 25),
              Text(
                "GLOBAL RECIPROCAL COLLEGE",
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5),
              ),
              SizedBox(height: 8),
              Text(
                "admissions@grc.edu.ph",
                style: TextStyle(fontSize: 16, color: Colors.grey[700]),
              ),
              SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  "ADDRESS |454 GRC BLDG. Rizal Ave. Cor. 9th ave. East Grace Park, Caloocan City 1400 Metro Manila. | View in Google Map|",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, color: Colors.grey[800], fontStyle: FontStyle.italic),
                ),
              ),
              SizedBox(height: 30),
              Text(
                "Academic Offers",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.black87),
              ),
              SizedBox(height: 15),
              Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                alignment: WrapAlignment.center,
                children: academicOffers.map((offer) => Chip( // Using academicOffers
                  label: Text(offer, style: TextStyle(color: Colors.white)),
                  backgroundColor: Colors.blueAccent.shade200,
                  padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                  avatar: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(Icons.school, size: 18, color: Colors.blueAccent.shade400),
                  ),
                )).toList(),
              ),
              SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildStatColumn("Followers", "23K"),
                  _buildStatColumn("Following", "10"),
                  _buildStatColumn("Projects", "100k"),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatColumn(String label, String count) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          count,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(fontSize: 15, color: Colors.grey[700]),
        ),
      ],
    );
  }
}

// THE DUPLICATE CODE THAT WAS HERE HAS BEEN REMOVED
// // Inside _ProfilePageState  <-- This comment indicates it was meant to be inside the class
//
// final String imageUrl = '...'; // This was a duplicate global variable
//
// // ... other code ...
//
// @override // This @override here is a syntax error because it's not in a class
// Widget build(BuildContext context) { // This was a duplicate global function
//   // ...
// }
