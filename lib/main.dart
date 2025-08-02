import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'dart:ui';
import 'package:path_provider/path_provider.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(ScrapDealerApp());
}

class ScrapDealerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Scrap Dealer',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      initialRoute: '/', // Splash screen is the first route
      routes: {
        '/': (context) => SplashScreen(),
        '/choice': (context) => LoginChoicePage(),
        '/dashboard': (context) => Dashboard(),
        '/profile': (context) => ProfilePage(),
        '/scrapHistory': (context) => ScrapHistoryPage(),
        '/setting': (context) => SettingsPage(),

        // Customer-related routes
        '/customerLoginSignup': (context) =>
            CustomerLoginSignup(), // Customer Login
        '/customerSignup': (context) =>
            CustomerSignupPage(), // Customer Sign Up
        '/adminDashboard': (context) => AdminDashboard(),
        '/adminProfile': (context) => AdminProfilePage(),
        '/adminLoginSignup': (context) => AdminLoginSignup(),
      },
    );
  }
}

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, '/choice');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [Colors.blueGrey.shade300, Colors.green.shade200],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset(
                'assets/animations/scrap_hunt_logo.json',
                width: 200,
                height: 200,
                fit: BoxFit.contain,
              ),
              SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.black54, // White border
                    width: 2, // Border width
                  ),
                  borderRadius: BorderRadius.circular(12), // Rounded corners
                ),
                padding: EdgeInsets.all(12), // Space between the border and the text
                child: Text(
                  "Scrap Hunt",
                  style: GoogleFonts.reggaeOne(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.black54,
                  ),
                ),
              )

            ],
          ),
        ),
      ),
    );
  }
}

class LoginChoicePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Ensure Scaffold is used
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [Colors.blueGrey.shade300, Colors.green.shade200],
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/animations/logo.png',
                  height: 150,
                ),
                SizedBox(height: 20),
                Text(
                  "Welcome to Scrap Hunt",
                  style: GoogleFonts.slabo13px(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87),
                ),

                SizedBox(height: 60),
                Text(
                  "Select Your Role",
                  style: TextStyle(
                      fontSize: 18,
                      color: Colors.black54,
                      fontWeight: FontWeight.w600,
                      fontStyle: FontStyle.italic),
                ),
                SizedBox(height: 30),
                // Customer Button
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CustomerLoginSignup(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    minimumSize: Size(double.infinity, 80),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(30), // Slightly rounded corners
                    ),
                    backgroundColor: Colors.black54, // Button background color
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.person_outline,
                        size: 30, // Adjust the size of the icon
                        color: Colors.white, // Icon color set to white
                      ),
                      SizedBox(
                          width:
                              10), // Adds space between the icon and the label
                      Text(
                        "Customer",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white, // Text color set to white
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 20),

// Admin Button
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AdminLoginSignup(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    minimumSize: Size(double.infinity, 80),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(30), // Slightly rounded corners
                    ),
                    backgroundColor: Colors.black54, // Button background color
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.admin_panel_settings,
                        size: 30, // Adjust the size of the icon
                        color: Colors.white, // Icon color set to white
                      ),
                      SizedBox(
                          width:
                              10), // Adds space between the icon and the label
                      Text(
                        "Admin",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white, // Text color set to white
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CustomerLoginSignup extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black87, // Set AppBar color to black87
        title: Row(
          children: [
            Icon(
              Icons.person, // Icon before the "Customer Login" text
              color: Colors.white, // White icon color
              size: 25, // Icon size
            ),
            SizedBox(width: 10), // Space between the icon and the text
            Text(
              "Customer Login",
              style: GoogleFonts.sansita(
                color: Colors.white,
                fontWeight: FontWeight.bold, // Title color and font weight
                fontSize: 22, // Adjusted font size
              ),
            ),
          ],
        ),
        centerTitle: false, // Align the title to the left
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back, // Back arrow icon
            color: Colors.white, // White color for the back arrow
          ),
          onPressed: () {
            Navigator.pop(context); // Go back to the previous screen
          },
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              Colors.blueGrey.shade300,
              Colors.green.shade200
            ], // Gradient background
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            // Added for scrollable content
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Customer login/signup heading
                    Text(
                      "Customer Login",
                      style: GoogleFonts.slabo13px(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87),
                    ),
                    SizedBox(height: 40), // Adjusted space between elements

                    // Email TextField with enhanced styling
                    TextField(
                      decoration: InputDecoration(
                        labelText: "Email",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                              20), // Rounded border for better look
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        labelStyle: TextStyle(
                            color: Colors.black54), // Subtle label color
                      ),
                    ),
                    SizedBox(height: 20), // Space between fields

                    // Password TextField with improved aesthetics
                    TextField(
                      decoration: InputDecoration(
                        labelText: "Password",
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(20), // Rounded border
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        labelStyle: TextStyle(
                            color: Colors.black54), // Subtle label color
                      ),
                      obscureText: true,
                    ),
                    SizedBox(
                        height: 30), // Adjusted spacing for better separation

                    // Login Button with design enhancements
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(
                            context, '/dashboard'); // Navigate to Dashboard
                      },
                      style: ElevatedButton.styleFrom(
                        padding:
                            EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                              30), // Slightly rounded corners
                        ),
                        backgroundColor:
                            Colors.black54, // Button background color
                        elevation: 8, // Adding subtle elevation
                      ),
                      child: Text(
                        "Login",
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                    SizedBox(height: 20), // Space between buttons

                    // Sign Up Button with a clean, modern look and changed color
                    TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context,
                            '/customerSignup'); // Navigate to Sign Up page
                      },
                      child: Text(
                        "Don't have an account? Sign Up",
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.black54,
                            fontStyle:
                                FontStyle.italic // Changed color to blueAccent
                            ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class CustomerSignupPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black87, // Set AppBar color to black87
        title: Row(
          children: [
            Icon(
              Icons.person_2, // Icon before the "Customer Sign Up" text
              color: Colors.white, // White icon color
              size: 25, // Icon size
            ),
            SizedBox(width: 10), // Space between the icon and the text
            Text(
              "Sign Up (as Customer)",
              style: GoogleFonts.sansita(
                color: Colors.white,
                fontWeight: FontWeight.bold, // Title color and font weight
                fontSize: 22, // Adjusted font size
              ),
            ),
          ],
        ),
        centerTitle: false, // Align the title to the left
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back, // Back arrow icon
            color: Colors.white, // White color for the back arrow
          ),
          onPressed: () {
            Navigator.pop(context); // Go back to the previous screen
          },
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              Colors.blueGrey.shade300,
              Colors.green.shade200
            ], // Gradient background
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            // Added for scrollable content
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Sign Up",
                    style: GoogleFonts.slabo13px(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87),
                  ),
                  SizedBox(height: 40), // Adjusted space between elements

                  // Full Name TextField with rounded corners
                  TextField(
                    decoration: InputDecoration(
                      labelText: "Full Name",
                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(20), // Rounded border
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                  SizedBox(height: 20), // Space between fields

                  // Email TextField with rounded corners
                  TextField(
                    decoration: InputDecoration(
                      labelText: "Email",
                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(20), // Rounded border
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                  SizedBox(height: 20), // Space between fields

                  // Phone Number TextField with rounded corners
                  TextField(
                    decoration: InputDecoration(
                      labelText: "Phone Number",
                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(20), // Rounded border
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                  SizedBox(height: 20), // Space between fields

                  // Address TextField with rounded corners
                  TextField(
                    decoration: InputDecoration(
                      labelText: "Address",
                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(20), // Rounded border
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                  SizedBox(height: 20), // Space between fields

                  // Password TextField with rounded corners
                  TextField(
                    decoration: InputDecoration(
                      labelText: "Password",
                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(20), // Rounded border
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    obscureText: true,
                  ),
                  SizedBox(
                      height: 30), // Adjusted spacing for better separation

                  // Sign Up Button with rounded corners
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context,
                          '/customerLoginSignup'); // Navigate to Login page after signup
                    },
                    style: ElevatedButton.styleFrom(
                      padding:
                          EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                            30), // Slightly rounded corners
                      ),
                      backgroundColor:
                          Colors.black54, // Button background color
                      elevation: 8, // Adding subtle elevation
                    ),
                    child: Text(
                      "Sign Up",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                  SizedBox(height: 20), // Space between buttons

                  // Already have an account TextButton with changed color and rounded border
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context,
                          '/customerLoginSignup'); // Go back to Login screen
                    },
                    child: Text(
                      "Already have an account? Log In",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.black54,
                        fontStyle: FontStyle.italic, // Slight italicized style
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AdminLoginSignup extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black87, // Set AppBar color to black87
        title: Row(
          children: [
            Icon(
              Icons
                  .admin_panel_settings, // Icon before the "Admin Login/Signup" text
              color: Colors.white, // White icon color
              size: 25, // Icon size
            ),
            SizedBox(width: 10), // Space between the icon and the text
            Text(
              "Admin Login",
              style: GoogleFonts.sansita(
                color: Colors.white,
                fontWeight: FontWeight.bold, // Title color and font weight
                fontSize: 22, // Adjusted font size
              ),
            ),
          ],
        ),
        centerTitle: false, // Align the title to the left
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back, // Back arrow icon
            color: Colors.white, // White color for the back arrow
          ),
          onPressed: () {
            Navigator.pop(context); // Go back to the previous screen
          },
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              Colors.blueGrey.shade300,
              Colors.green.shade200
            ], // Gradient background
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            // Added for scrollable content
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Admin Login",
                    style: GoogleFonts.slabo13px(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87),
                  ),
                  SizedBox(height: 40), // Adjusted space between elements

                  // Admin ID TextField with rounded corners
                  TextField(
                    decoration: InputDecoration(
                      labelText: "Admin ID",
                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(20), // Rounded border
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                  SizedBox(height: 20), // Space between fields

                  // Password TextField with rounded corners
                  TextField(
                    decoration: InputDecoration(
                      labelText: "Password",
                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(20), // Rounded border
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    obscureText: true,
                  ),
                  SizedBox(
                      height: 30), // Adjusted spacing for better separation

                  // Login Button with rounded corners
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context,
                          '/adminDashboard'); // Navigate to Admin Dashboard
                    },
                    style: ElevatedButton.styleFrom(
                      padding:
                          EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                            30), // Slightly rounded corners
                      ),
                      backgroundColor:
                          Colors.black54, // Button background color
                      elevation: 8, // Adding subtle elevation
                    ),
                    child: Text(
                      "Login",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                  SizedBox(height: 20), // Space between buttons

                  // Sign Up Button with a clean, modern look and rounded corners
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                AdminSignupPage()), // Navigate to Admin Signup page
                      );
                    },
                    child: Text(
                      "Don't have an account? Sign Up",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.black54,
                        fontStyle: FontStyle.italic, // Slight italicized style
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AdminSignupPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black87, // Set AppBar color to black87
        title: Row(
          children: [
            Icon(
              Icons
                  .admin_panel_settings, // Icon before the "Admin Sign Up" text
              color: Colors.white, // White icon color
              size: 25, // Icon size
            ),
            SizedBox(width: 10), // Space between the icon and the text
            Text(
              "Sign Up (as Admin)",
              style: GoogleFonts.sansita(
                color: Colors.white,
                fontWeight: FontWeight.bold, // Title color and font weight
                fontSize: 22, // Adjusted font size
              ),
            ),
          ],
        ),
        centerTitle: false, // Align the title to the left
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back, // Back arrow icon
            color: Colors.white, // White color for the back arrow
          ),
          onPressed: () {
            Navigator.pop(context); // Go back to the previous screen
          },
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              Colors.blueGrey.shade300,
              Colors.green.shade200
            ], // Gradient background
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            // Added for scrollable content
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Sign Up",
                    style: GoogleFonts.slabo13px(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87),
                  ),
                  SizedBox(height: 40), // Adjusted space between elements

                  // Full Name TextField with rounded corners
                  TextField(
                    decoration: InputDecoration(
                      labelText: "Full Name",
                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(20), // Rounded border
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                  SizedBox(height: 20), // Space between fields

                  // Admin ID TextField with rounded corners
                  TextField(
                    decoration: InputDecoration(
                      labelText: "Admin ID",
                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(20), // Rounded border
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                  SizedBox(height: 20), // Space between fields

                  // Email TextField with rounded corners
                  TextField(
                    decoration: InputDecoration(
                      labelText: "Email",
                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(20), // Rounded border
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                  SizedBox(height: 20), // Space between fields

                  // Phone Number TextField with rounded corners
                  TextField(
                    decoration: InputDecoration(
                      labelText: "Phone Number",
                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(20), // Rounded border
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                  SizedBox(height: 20), // Space between fields

                  // Password TextField with rounded corners
                  TextField(
                    decoration: InputDecoration(
                      labelText: "Password",
                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(20), // Rounded border
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    obscureText: true,
                  ),
                  SizedBox(
                      height: 30), // Adjusted spacing for better separation

                  // Sign Up Button with rounded corners
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context,
                          '/adminLoginSignup'); // Navigate to Login page after signup
                    },
                    style: ElevatedButton.styleFrom(
                      padding:
                          EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                            30), // Slightly rounded corners
                      ),
                      backgroundColor:
                          Colors.black54, // Button background color
                      elevation: 8, // Adding subtle elevation
                    ),
                    child: Text(
                      "Sign Up",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                  SizedBox(height: 20), // Space between buttons

                  // Already have an account TextButton with changed color and rounded border
                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context,
                          '/adminLoginSignup'); // Go back to Login screen
                    },
                    child: Text(
                      "Already have an account? Log In",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.black54,
                        fontStyle: FontStyle.italic, // Slight italicized style
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AdminDashboard extends StatefulWidget {
  @override
  _AdminDashboardState createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  List<Map<String, dynamic>> pickupHistory = [];

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> history = prefs.getStringList('pickupHistory') ?? [];
    setState(() {
      pickupHistory = history
          .map((e) => jsonDecode(e))
          .toList()
          .cast<Map<String, dynamic>>(); // load history from shared preferences
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(
                  Icons.recycling,
                  size: 24,
                  color: Colors.white,
                ),
                SizedBox(width: 8),
                Text(
                  "Dashboard",
                  style: GoogleFonts.sansita(
                    color: Colors.white,
                    fontWeight: FontWeight.bold, // Title color and font weight
                    fontSize: 22, // Adjusted font size
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Lottie.asset(
                  'assets/animations/coinn.json',
                  width: 30,
                  height: 30,
                  fit: BoxFit.contain,
                ),
                SizedBox(
                  width: 6,
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white, // Background color
                    borderRadius: BorderRadius.circular(30), // Rounded corners
                  ),
                  child: Center(
                    child: Text(
                      '225',
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 15), // Text inside the container
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
        backgroundColor: Colors.black87,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              Colors.blueGrey.shade300,
              Colors.green.shade200
            ], // Gradient background
          ),
        ),
        child: Center(
          // Center the entire body
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment
                  .center, // Center the Column content vertically
              children: [
                Text(
                  "Welcome\n to the \nDashboard",
                  style: GoogleFonts.slabo13px(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 60),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            DynamicScrapPage(pickupHistory: pickupHistory),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 100),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    backgroundColor: Colors.black54,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.manage_accounts,
                        size: 30,
                        color: Colors.white,
                      ),
                      SizedBox(width: 10),
                      Text(
                        "Manage Users",
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 15),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/adminProfile');
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 100),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    backgroundColor: Colors.black54,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.account_circle,
                        size: 30,
                        color: Colors.white,
                      ),
                      SizedBox(width: 10),
                      Text(
                        "Manage Profile",
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 15),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/setting');
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 100),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    backgroundColor: Colors.black54,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.settings,
                        size: 30,
                        color: Colors.white,
                      ),
                      SizedBox(width: 10),
                      Text(
                        "Settings",
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AdminProfilePage extends StatefulWidget {
  @override
  _AdminProfilePageState createState() => _AdminProfilePageState();
}

class _AdminProfilePageState extends State<AdminProfilePage> {
  bool _isEditing = false;
  TextEditingController _nameController = TextEditingController();
  TextEditingController _emailController = TextEditingController();
  TextEditingController _phoneController = TextEditingController();
  TextEditingController _altPhoneController = TextEditingController();
  TextEditingController _addressController = TextEditingController();
  TextEditingController _dobController = TextEditingController();

  String? _savedName,
      _savedEmail,
      _savedPhone,
      _savedAltPhone,
      _savedAddress,
      _savedDob,
      _savedGender;
  String? _gender; // This will hold the selected gender

  @override
  void initState() {
    super.initState();
    _loadProfileData();
  }

  // Load the saved profile data from SharedPreferences
  _loadProfileData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _savedName = prefs.getString('admin_name');
      _savedEmail = prefs.getString('admin_email');
      _savedPhone = prefs.getString('admin_phone');
      _savedAltPhone = prefs.getString('admin_altPhone');
      _savedAddress = prefs.getString('admin_address');
      _savedDob = prefs.getString('admin_dob');
      _savedGender = prefs.getString('admin_gender');

      _nameController.text = _savedName ?? '';
      _emailController.text = _savedEmail ?? '';
      _phoneController.text = _savedPhone ?? '';
      _altPhoneController.text = _savedAltPhone ?? '';
      _addressController.text = _savedAddress ?? '';
      _dobController.text = _savedDob ?? '';
      _gender = _savedGender;
    });
  }

  // Save profile data to SharedPreferences
  _saveProfileData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('admin_name', _nameController.text);
    await prefs.setString('admin_email', _emailController.text);
    await prefs.setString('admin_phone', _phoneController.text);
    await prefs.setString('admin_altPhone', _altPhoneController.text);
    await prefs.setString('admin_address', _addressController.text);
    await prefs.setString('admin_dob', _dobController.text);
    await prefs.setString('admin_gender', _gender ?? '');

    setState(() {
      _savedName = _nameController.text;
      _savedEmail = _emailController.text;
      _savedPhone = _phoneController.text;
      _savedAltPhone = _altPhoneController.text;
      _savedAddress = _addressController.text;
      _savedDob = _dobController.text;
      _savedGender = _gender;
      _isEditing = false;
    });
  }

  // Pick a date from the date picker
  _pickDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1800),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      setState(() {
        _dobController.text = DateFormat('yyyy-MM-dd')
            .format(pickedDate); // Format the picked date
      });
    }
  }

  // Gender selection function
  _selectGender(String value) {
    setState(() {
      _gender = value; // Set the selected gender
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Profile Page",
              style: GoogleFonts.sansita(
                color: Colors.white,
                fontWeight: FontWeight.bold, // Title color and font weight
                fontSize: 22, // Adjusted font size
              ),
            ),
            Row(
              children: [
                Icon(
                  Icons.account_circle,
                  color: Colors.white,
                ),
                SizedBox(
                  width: 15,
                )
              ],
            ),
          ],
        ),
        backgroundColor: Colors.black87,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [Colors.blueGrey.shade300, Colors.green.shade200],
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Profile Header - Centered with padding and background
                  Center(
                    child: Text(
                      _isEditing ? 'Edit Profile' : 'Account Details',
                      style: GoogleFonts.slabo13px(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87),
                    ),
                  ),
                  SizedBox(height: 20),

                  // Profile details in a card with shadow and rounded corners
                  Card(
                    elevation: 10,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Container(
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        gradient: LinearGradient(
                          colors: [Colors.green.shade50, Colors.grey.shade200],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Name input
                          _buildTextField(_nameController, 'Name',
                              TextInputType.text, _isEditing),

                          // Email input
                          _buildTextField(_emailController, 'Email',
                              TextInputType.emailAddress, _isEditing),

                          // Phone number input
                          _buildTextField(_phoneController, 'Phone',
                              TextInputType.phone, _isEditing),

                          // Alternative phone number
                          _buildTextField(
                              _altPhoneController,
                              'Alternative Phone',
                              TextInputType.phone,
                              _isEditing),

                          // Address input
                          _buildTextField(_addressController, 'Address',
                              TextInputType.text, _isEditing),

                          // Date of Birth input
                          _buildDatePickerField(_dobController, 'Date of Birth',
                              _pickDate, _isEditing),

                          // Gender input
                          _buildGenderSelector(_isEditing),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 30),

                  // Save or Edit button
                  Center(
                    child: ElevatedButton(
                      onPressed: _isEditing
                          ? _saveProfileData
                          : () {
                              setState(() {
                                _isEditing = true;
                              });
                            },
                      child: Text(
                        _isEditing ? 'Save Profile' : 'Edit Profile',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black54,
                        padding:
                            EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                        textStyle: TextStyle(fontSize: 18),
                        elevation: 10,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Text Field Builder for repetitive code
  Widget _buildTextField(TextEditingController controller, String label,
      TextInputType inputType, bool isEditable) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15.0),
      child: isEditable
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87),
                ),
                SizedBox(height: 5),
                TextField(
                  controller: controller,
                  keyboardType: inputType,
                  decoration: InputDecoration(
                    hintText: 'Enter your $label',
                    hintStyle: TextStyle(color: Colors.grey.shade600),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.green.shade500),
                    ),
                  ),
                ),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$label: ',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Expanded(
                  child: Text(
                    controller.text.isNotEmpty ? controller.text : 'Not Set',
                    style: TextStyle(fontSize: 18),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
    );
  }

  // Date Picker Builder
  Widget _buildDatePickerField(TextEditingController controller, String label,
      Function onTap, bool isEditable) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15.0),
      child: isEditable
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87),
                ),
                GestureDetector(
                  onTap: () => onTap(context),
                  child: AbsorbPointer(
                    child: TextField(
                      controller: controller,
                      decoration: InputDecoration(
                        hintText: 'Select $label',
                        hintStyle: TextStyle(color: Colors.grey.shade600),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(color: Colors.green.shade500),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$label: ',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Expanded(
                  child: Text(
                    controller.text.isNotEmpty ? controller.text : 'Not Set',
                    style: TextStyle(fontSize: 18),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
    );
  }

  // Gender Selection
  Widget _buildGenderSelector(bool isEditable) {
    return isEditable
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Gender',
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87),
              ),
              Row(
                children: [
                  _buildGenderRadio('Male', isEditable),
                  _buildGenderRadio('Female', isEditable),
                  _buildGenderRadio('Other', isEditable),
                ],
              ),
            ],
          )
        : Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Gender: ',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                _gender ?? 'Not Set',
                style: TextStyle(fontSize: 18),
              ),
            ],
          );
  }

  // Gender Radio Buttons
  Widget _buildGenderRadio(String value, bool isEditable) {
    return Row(
      children: [
        Radio<String>(
          value: value,
          groupValue: _gender,
          onChanged: isEditable ? (value) => _selectGender(value!) : null,
        ),
        Text(value),
      ],
    );
  }
}

class DynamicScrapPage extends StatefulWidget {
  final List<Map<String, dynamic>> pickupHistory;

  DynamicScrapPage({required this.pickupHistory});

  @override
  _DynamicScrapPageState createState() => _DynamicScrapPageState();
}

class _DynamicScrapPageState extends State<DynamicScrapPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Manage Users",
              style: GoogleFonts.sansita(
                color: Colors.white,
                fontWeight: FontWeight.bold, // Title color and font weight
                fontSize: 22, // Adjusted font size
              ),
            ),
            Row(
              children: [
                Icon(
                  Icons.manage_accounts,
                  color: Colors.white,
                ),
                SizedBox(
                  width: 15,
                )
              ],
            ),
          ],
        ),
        backgroundColor: Colors.black87,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [Colors.blueGrey.shade300, Colors.green.shade200],
          ),
        ),
        child: ListView.builder(
          itemCount: widget.pickupHistory.length,
          itemBuilder: (context, index) {
            var pickup = widget.pickupHistory[index];
            bool isAccepted =
                pickup['status'] == 'Accepted'; // Check if status is 'Accepted'
            bool isButtonDisabled = pickup['buttonDisabled'] ?? false;
            List<File> images =
                (pickup['images'] as List).map((e) => File(e)).toList();

            return Card(
              margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(pickup['pickupInfo'] ?? 'No pickup info',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text(pickup['priceInfo'] ?? 'No price info',
                        style: TextStyle(fontSize: 14)),
                    SizedBox(height: 10),
                    Text('Status: ${pickup['status'] ?? 'Pending'}'),
                    SizedBox(height: 10),
                    if (images.isNotEmpty) ...[
                      Text('Attached Photos:'),
                      SizedBox(height: 10),
                      GridView.builder(
                        shrinkWrap: true,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                        ),
                        itemCount: images.length,
                        itemBuilder: (context, index) {
                          return Image.file(images[index], fit: BoxFit.cover);
                        },
                      ),
                    ],
                    SizedBox(height: 10),
                    ElevatedButton(
                      onPressed:
                          isButtonDisabled ? null : () => _acceptPickup(index),
                      child: Text(isAccepted ? 'Accepted' : 'Accept'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isAccepted
                            ? Colors.green
                            : Colors.blue, // Green if accepted
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _acceptPickup(int index) {
    setState(() {
      widget.pickupHistory[index]['status'] = 'Accepted'; // Change status
      widget.pickupHistory[index]['buttonDisabled'] =
          true; // Disable the button
    });
    _saveHistory(); // Persist the updated data
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Pickup accepted')));
  }

  Future<void> _saveHistory() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> updatedHistory =
        widget.pickupHistory.map((e) => jsonEncode(e)).toList();
    await prefs.setStringList('pickupHistory', updatedHistory);
  }
}

class Dashboard extends StatefulWidget {
  @override
  _DashboardState createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  List<String> selectedScrapTypes = [];
  Map<String, String> scrapPrices = {
    'Plastic': '₹50/kg',
    'Iron': '₹30/kg',
    'Wood': '₹20/kg',
    'Paper': '₹10/kg',
  };
  String? pickupSize;
  List<String> scrapTypes = ['Plastic', 'Iron', 'Wood', 'Paper', 'others'];
  TextEditingController largePickupController = TextEditingController();
  List<File> imagePaths = [];

  Future<void> _selectDate(BuildContext context) async {
    DateTime initialDate = DateTime.now();
    DateTime firstDate = DateTime(2023);
    DateTime lastDate = DateTime(2100);

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );

    if (picked != null && picked != selectedDate)
      setState(() {
        selectedDate = picked;
      });
  }

  Future<void> _selectTime(BuildContext context) async {
    TimeOfDay initialTime = TimeOfDay.now();
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? initialTime,
    );

    if (picked != null && picked != selectedTime)
      setState(() {
        selectedTime = picked;
      });
  }

  void _schedulePickup() async {
    if (selectedDate != null &&
        selectedTime != null &&
        selectedScrapTypes.isNotEmpty) {
      String pickupInfo =
          'Your PickUp is Scheduled for \n${selectedScrapTypes.join(', ')}\nbefore ${selectedDate!.toLocal().toString().split(' ')[0]} | ${selectedTime!.format(context)}';

      // Adding prices to the pickupInfo
      String priceInfo = 'Prices are:\n';
      for (var scrapType in selectedScrapTypes) {
        if (scrapPrices.containsKey(scrapType)) {
          priceInfo += '$scrapType: ${scrapPrices[scrapType]}\n';
        }
      }

      // Save text data in SharedPreferences
      SharedPreferences prefs = await SharedPreferences.getInstance();
      List<String> history = prefs.getStringList('pickupHistory') ?? [];
      history.add(jsonEncode({
        'pickupInfo': pickupInfo,
        'priceInfo': priceInfo,
        'images': imagePaths.map((image) => image.path).toList(),
      }));
      await prefs.setStringList('pickupHistory', history);

      // Navigate to ScrapHistory page
      Navigator.pushReplacementNamed(context, '/scrapHistory');
    } else {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Error !'),
          content: Text('Please complete all fields.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  Future<void> _pickImages() async {
    final picker = ImagePicker();
    final pickedFiles = await picker.pickMultiImage();

    if (pickedFiles != null) {
      setState(() {
        imagePaths = pickedFiles.map((file) => File(file.path)).toList();
      });
    }
  }

  void _removeAllAttachments() {
    setState(() {
      imagePaths.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(
                  Icons.recycling,
                  size: 24,
                  color: Colors.white,
                ),
                SizedBox(width: 8),
                Text(
                  "Dashboard",
                  style: GoogleFonts.sansita(
                    color: Colors.white,
                    fontWeight: FontWeight.bold, // Title color and font weight
                    fontSize: 22, // Adjusted font size
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Lottie.asset(
                  'assets/animations/coinn.json',
                  width: 30,
                  height: 30,
                  fit: BoxFit.contain,
                ),
                SizedBox(
                  width: 6,
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white, // Background color
                    borderRadius: BorderRadius.circular(30), // Rounded corners
                  ),
                  child: Center(
                    child: Text(
                      '102',
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 15), // Text inside the container
                    ),
                  ),
                ),
              ],
            )
          ],
        ),
        backgroundColor: Colors.black87,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [Colors.blueGrey.shade300, Colors.green.shade200],
          ),
        ),
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.only(
                  left: 30, right: 30, top: 20, bottom: 0),
              child: Column(
                children: [
                  Center(
                    child: Text(
                      'Scrap Category',
                      style: GoogleFonts.slabo13px(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87),
                    ),
                  ),
                  SizedBox(height: 10),
                  Column(
                    children: scrapTypes.map((scrapType) {
                      return Container(
                        margin: EdgeInsets.symmetric(vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: CheckboxListTile(
                                title: Text(
                                  scrapType,
                                  style: TextStyle(color: Colors.white),
                                ),
                                value: selectedScrapTypes.contains(scrapType),
                                onChanged: (bool? value) {
                                  setState(() {
                                    if (value != null && value) {
                                      selectedScrapTypes.add(scrapType);
                                    } else {
                                      selectedScrapTypes.remove(scrapType);
                                    }
                                  });
                                },
                                controlAffinity:
                                    ListTileControlAffinity.leading,
                                checkColor: Colors.black54,
                                activeColor: Colors.white,
                                side:
                                    BorderSide(color: Colors.grey, width: 1.5),
                                contentPadding: EdgeInsets.all(8.0),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 12.0),
                              child: Text(
                                scrapPrices[scrapType] ?? '',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                  SizedBox(height: 60),
                  Center(
                    child: Text(
                      'Large Pickup for Big Items',
                      style: GoogleFonts.slabo13px(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87),
                    ),
                  ),
                  SizedBox(height: 20),
                  TextField(
                    controller: largePickupController,
                    decoration: InputDecoration(
                      labelText: 'Enter Details for Large Pickup',
                      border: OutlineInputBorder(),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _pickImages,
                    child: Text(
                      'Attach Photos',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Attached Photos :',
                    style: GoogleFonts.slabo13px(
                        fontSize: 21.5,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87),
                  ),
                  SizedBox(height: 10),
                  imagePaths.isNotEmpty
                      ? Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: imagePaths.map((imageFile) {
                            return ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.file(
                                imageFile,
                                width: 100,
                                height: 100,
                                fit: BoxFit.cover,
                              ),
                            );
                          }).toList(),
                        )
                      : Text(
                          '[No photos selected yet]',
                          style: TextStyle(
                              fontSize: 16,
                              color: Colors.black54,
                              fontStyle: FontStyle.italic),
                        ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _removeAllAttachments,
                    child: Text(
                      'Remove All Attachments',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 15,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade100,
                    ),
                  ),
                  SizedBox(height: 70),
                  Center(
                      child: Text(
                    "Let's Schedule",
                    style: GoogleFonts.slabo13px(
                        fontSize: 19.5,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87),
                  )),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () => _selectDate(context),
                        child: Text(
                          selectedDate == null
                              ? 'Select Date'
                              : 'Date: ${selectedDate!.toLocal().toString().split(' ')[0]}',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 15,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 20,
                      ),
                      ElevatedButton(
                        onPressed: () => _selectTime(context),
                        child: Text(
                          selectedTime == null
                              ? 'Select Time'
                              : 'Time: ${selectedTime!.format(context)}',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 18,
                  ),
                  ElevatedButton(
                    onPressed: _schedulePickup,
                    child: Text(
                      'Schedule Pickup',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  SizedBox(height: 68),
                  Container(
                    height: 1,
                    color: Colors.black,
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 0,
              left: 20,
              right: 20,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [Colors.blueGrey.shade300, Colors.green.shade200],
                  ),
                ),
                // Background color with opacity
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    IconButton(
                      icon: Icon(
                        Icons.settings_input_svideo_outlined,
                        size: 32,
                      ),
                      color: Colors.black87, // Icon color
                      onPressed: () {
                        Navigator.pushNamed(context, '/setting');
                      },
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.history_rounded,
                        size: 35,
                      ),
                      color: Colors.black87, // Icon color
                      onPressed: () {
                        Navigator.pushNamed(context, '/scrapHistory');
                      },
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.account_circle_outlined,
                        size: 35,
                      ),
                      color: Colors.black87, // Icon color
                      onPressed: () {
                        Navigator.pushNamed(context, '/profile');
                      },
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class ProfilePage extends StatefulWidget {
  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _isEditing = false;
  TextEditingController _nameController = TextEditingController();
  TextEditingController _emailController = TextEditingController();
  TextEditingController _phoneController = TextEditingController();
  TextEditingController _altPhoneController = TextEditingController();
  TextEditingController _addressController = TextEditingController();
  TextEditingController _dobController = TextEditingController();

  String? _savedName,
      _savedEmail,
      _savedPhone,
      _savedAltPhone,
      _savedAddress,
      _savedDob,
      _savedGender;
  String? _gender; // This will hold the selected gender

  @override
  void initState() {
    super.initState();
    _loadProfileData();
  }

  // Load the saved profile data from SharedPreferences
  _loadProfileData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _savedName = prefs.getString('user_name');
      _savedEmail = prefs.getString('user_email');
      _savedPhone = prefs.getString('user_phone');
      _savedAltPhone = prefs.getString('user_altPhone');
      _savedAddress = prefs.getString('user_address');
      _savedDob = prefs.getString('user_dob');
      _savedGender = prefs.getString('user_gender');

      _nameController.text = _savedName ?? '';
      _emailController.text = _savedEmail ?? '';
      _phoneController.text = _savedPhone ?? '';
      _altPhoneController.text = _savedAltPhone ?? '';
      _addressController.text = _savedAddress ?? '';
      _dobController.text = _savedDob ?? '';
      _gender = _savedGender;
    });
  }

  // Save profile data to SharedPreferences
  _saveProfileData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_name', _nameController.text);
    await prefs.setString('user_email', _emailController.text);
    await prefs.setString('user_phone', _phoneController.text);
    await prefs.setString('user_altPhone', _altPhoneController.text);
    await prefs.setString('user_address', _addressController.text);
    await prefs.setString('user_dob', _dobController.text);
    await prefs.setString('user_gender', _gender ?? '');

    setState(() {
      _savedName = _nameController.text;
      _savedEmail = _emailController.text;
      _savedPhone = _phoneController.text;
      _savedAltPhone = _altPhoneController.text;
      _savedAddress = _addressController.text;
      _savedDob = _dobController.text;
      _savedGender = _gender;
      _isEditing = false;
    });
  }

  // Pick a date from the date picker
  _pickDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1800),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      setState(() {
        _dobController.text = DateFormat('yyyy-MM-dd')
            .format(pickedDate); // Format the picked date
      });
    }
  }

  // Gender selection function
  _selectGender(String value) {
    setState(() {
      _gender = value; // Set the selected gender
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Profile Page",
              style: GoogleFonts.sansita(
                color: Colors.white,
                fontWeight: FontWeight.bold, // Title color and font weight
                fontSize: 22, // Adjusted font size
              ),
            ),
            Row(
              children: [
                Icon(
                  Icons.account_circle_outlined,
                  color: Colors.white,
                ),
                SizedBox(
                  width: 15,
                )
              ],
            ),
          ],
        ),
        backgroundColor: Colors.black87,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [Colors.blueGrey.shade300, Colors.green.shade200],
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Profile Header - Centered with padding and background
                  Center(
                    child: Text(
                      _isEditing ? 'Edit Profile' : 'Account Details',
                      style: GoogleFonts.slabo13px(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87),
                    ),
                  ),
                  SizedBox(height: 20),

                  // Profile details in a card with shadow and rounded corners
                  Card(
                    elevation: 10,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Container(
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        gradient: LinearGradient(
                          colors: [Colors.green.shade50, Colors.grey.shade200],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Name input
                          _buildTextField(_nameController, 'Name',
                              TextInputType.text, _isEditing),

                          // Email input
                          _buildTextField(_emailController, 'Email',
                              TextInputType.emailAddress, _isEditing),

                          // Phone number input
                          _buildTextField(_phoneController, 'Phone',
                              TextInputType.phone, _isEditing),

                          // Alternative phone number
                          _buildTextField(
                              _altPhoneController,
                              'Alternative Phone',
                              TextInputType.phone,
                              _isEditing),

                          // Address input
                          _buildTextField(_addressController, 'Address',
                              TextInputType.text, _isEditing),

                          // Date of Birth input
                          _buildDatePickerField(_dobController, 'Date of Birth',
                              _pickDate, _isEditing),

                          // Gender input
                          _buildGenderSelector(_isEditing),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 30),

                  // Save or Edit button
                  Center(
                    child: ElevatedButton(
                      onPressed: _isEditing
                          ? _saveProfileData
                          : () {
                              setState(() {
                                _isEditing = true;
                              });
                            },
                      child: Text(
                        _isEditing ? 'Save Profile' : 'Edit Profile',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black54,
                        padding:
                            EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                        textStyle: TextStyle(fontSize: 18),
                        elevation: 10,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Text Field Builder for repetitive code
  Widget _buildTextField(TextEditingController controller, String label,
      TextInputType inputType, bool isEditable) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15.0),
      child: isEditable
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87),
                ),
                SizedBox(height: 5),
                TextField(
                  controller: controller,
                  keyboardType: inputType,
                  decoration: InputDecoration(
                    hintText: 'Enter your $label',
                    hintStyle: TextStyle(color: Colors.grey.shade600),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(color: Colors.green.shade500),
                    ),
                  ),
                ),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$label: ',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Expanded(
                  child: Text(
                    controller.text.isNotEmpty ? controller.text : 'Not Set',
                    style: TextStyle(fontSize: 18),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
    );
  }

  // Date Picker Builder
  Widget _buildDatePickerField(TextEditingController controller, String label,
      Function onTap, bool isEditable) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15.0),
      child: isEditable
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87),
                ),
                GestureDetector(
                  onTap: () => onTap(context),
                  child: AbsorbPointer(
                    child: TextField(
                      controller: controller,
                      decoration: InputDecoration(
                        hintText: 'Pick your $label',
                        hintStyle: TextStyle(color: Colors.grey.shade600),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide(color: Colors.green.shade500),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            )
          : Row(
              children: [
                Text(
                  '$label: ',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  controller.text.isNotEmpty ? controller.text : 'Not Set',
                  style: TextStyle(fontSize: 18),
                ),
              ],
            ),
    );
  }

  // Gender Selector
  Widget _buildGenderSelector(bool isEditable) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15.0),
      child: isEditable
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Gender',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87),
                ),
                Row(
                  children: [
                    Expanded(
                      child: RadioListTile<String>(
                        value: 'Male',
                        groupValue: _gender,
                        onChanged: (String? value) {
                          _selectGender(value!);
                        },
                        title: Text('Male'),
                      ),
                    ),
                    Expanded(
                      child: RadioListTile<String>(
                        value: 'Female',
                        groupValue: _gender,
                        onChanged: (String? value) {
                          _selectGender(value!);
                        },
                        title: Text('Female'),
                      ),
                    ),
                  ],
                ),
              ],
            )
          : Row(
              children: [
                Text(
                  'Gender: ',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  _gender ?? 'Not Set',
                  style: TextStyle(fontSize: 18),
                ),
              ],
            ),
    );
  }
}

class ScrapHistoryPage extends StatefulWidget {
  @override
  _ScrapHistoryPageState createState() => _ScrapHistoryPageState();
}

class _ScrapHistoryPageState extends State<ScrapHistoryPage> {
  List<Map<String, dynamic>> pickupHistory = [];

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> history = prefs.getStringList('pickupHistory') ?? [];
    setState(() {
      pickupHistory = history
          .map((e) => jsonDecode(e))
          .toList()
          .cast<Map<String, dynamic>>();
    });
  }

  Future<void> _clearHistory() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('pickupHistory');
    setState(() {
      pickupHistory.clear();
    });
  }

  void _withdrawPickup(int index) {
    setState(() {
      // Remove the pickup from the list
      pickupHistory.removeAt(index);
    });

    // Save the updated history to SharedPreferences
    _saveHistory();
  }

  Future<void> _saveHistory() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> updatedHistory =
        pickupHistory.map((e) => jsonEncode(e)).toList();
    await prefs.setStringList('pickupHistory', updatedHistory);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Scrap History",
          style: GoogleFonts.sansita(
            color: Colors.white,
            fontWeight: FontWeight.bold, // Title color and font weight
            fontSize: 22, // Adjusted font size
          ),
        ),
        backgroundColor: Colors.black87,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.delete, color: Colors.white),
            onPressed: _clearHistory,
            tooltip: 'Clear History',
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [Colors.blueGrey.shade300, Colors.green.shade200],
          ),
        ),
        child: pickupHistory.isEmpty
            ? Center(
                child: Text(
                  'No history available !',
                  style: TextStyle(
                      fontSize: 20,
                      color: Colors.black54,
                      fontStyle: FontStyle.italic),
                  textAlign: TextAlign.center,
                ),
              )
            : ListView.builder(
                itemCount: pickupHistory.length,
                itemBuilder: (context, index) {
                  var pickup = pickupHistory[index];
                  String status = pickup['status'] ?? 'pending';
                  List<File> images =
                      (pickup['images'] as List).map((e) => File(e)).toList();

                  return Card(
                    margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            pickup['pickupInfo'] ?? 'No pickup info',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 8),
                          Text(
                            pickup['priceInfo'] ?? 'No price info',
                            style: TextStyle(fontSize: 14),
                          ),
                          SizedBox(height: 10),
                          if (images.isNotEmpty) ...[
                            Text('Attached Photos:'),
                            SizedBox(height: 10),
                            GridView.builder(
                              shrinkWrap: true,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                              ),
                              itemCount: images.length,
                              itemBuilder: (context, index) {
                                return Image.file(
                                  images[index],
                                  fit: BoxFit.cover,
                                );
                              },
                            ),
                          ],
                          SizedBox(height: 10),
                          Row(
                            children: [
                              Text(
                                "Status: $status",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: status == 'accepted'
                                      ? Colors.green
                                      : Colors.red,
                                ),
                              ),
                              Spacer(),
                              ElevatedButton(
                                onPressed: () => _withdrawPickup(index),
                                child: Text("Withdraw"),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}

class SettingsPage extends StatefulWidget {
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Settings",
          style: GoogleFonts.sansita(
            color: Colors.white,
            fontWeight: FontWeight.bold, // Title color and font weight
            fontSize: 22, // Adjusted font size
          ),
        ),
        backgroundColor: Colors.black87,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
          onPressed: () =>
              Navigator.pop(context), // Back to the previous screen
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [Colors.blueGrey.shade300, Colors.green.shade200],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: ListView(
            children: [
              // Privacy Policy
              ListTile(
                leading: Icon(Icons.privacy_tip, color: Colors.black54),
                title: Text(
                  "Privacy Policy",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                trailing: Icon(Icons.arrow_forward_ios, color: Colors.black54),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => PrivacyPolicyPage()),
                  );
                },
              ),
              Divider(
                color: Colors.black54,
              ),

              // Language Selector
              ListTile(
                leading: Icon(Icons.language, color: Colors.black54),
                title: Text(
                  "Language",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                trailing: Icon(Icons.arrow_forward_ios, color: Colors.black54),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LanguagePage()),
                  );
                },
              ),
              Divider(
                color: Colors.black54,
              ),

              // Terms and Conditions
              ListTile(
                leading: Icon(Icons.description, color: Colors.black54),
                title: Text(
                  "Terms and Conditions",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                trailing: Icon(Icons.arrow_forward_ios, color: Colors.black54),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => TermsAndConditionsPage()),
                  );
                },
              ),
              Divider(
                color: Colors.black54,
              ),

              // App Version
              ListTile(
                leading: Icon(Icons.info, color: Colors.black54),
                title: Text(
                  "App Version",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                trailing: Icon(Icons.arrow_forward_ios, color: Colors.black54),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AppVersionPage()),
                  );
                },
              ),
              Divider(
                color: Colors.black54,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PrivacyPolicyPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Privacy Policy",
          style: GoogleFonts.sansita(
            color: Colors.white,
            fontWeight: FontWeight.bold, // Title color and font weight
            fontSize: 22, // Adjusted font size
          ),
        ),
        backgroundColor: Colors.black87,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
          onPressed: () =>
              Navigator.pop(context), // Back to the previous screen
        ),
      ),
      body: Container(
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [Colors.blueGrey.shade300, Colors.green.shade200],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(26.0),
          child: Text(
            "Privacy Policy: \n\n"
            "1. Your personal data is securely stored and not shared without consent.\n\n"
            "2. We use your data only to enhance app functionality.\n\n"
            "3. For more details, contact privacy@yourapp.com.",
            style: TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}

class LanguagePage extends StatefulWidget {
  @override
  _LanguagePageState createState() => _LanguagePageState();
}

class _LanguagePageState extends State<LanguagePage> {
  String _selectedLanguage = "English";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Language",
          style: GoogleFonts.sansita(
            color: Colors.white,
            fontWeight: FontWeight.bold, // Title color and font weight
            fontSize: 22, // Adjusted font size
          ),
        ),
        backgroundColor: Colors.black87,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
          onPressed: () =>
              Navigator.pop(context), // Back to the previous screen
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [Colors.blueGrey.shade300, Colors.green.shade200],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 80),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              RadioListTile<String>(
                value: "English",
                groupValue: _selectedLanguage,
                title: Text(
                  "English",
                  style: GoogleFonts.slabo13px(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87),
                ),
                onChanged: (value) {
                  setState(() {
                    _selectedLanguage = value!;
                  });
                },
              ),
              SizedBox(
                height: 20,
              ),
              RadioListTile<String>(
                value: "Hindi",
                groupValue: _selectedLanguage,
                title: Text(
                  "Hindi",
                  style: GoogleFonts.slabo13px(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87),
                ),
                onChanged: (value) {
                  setState(() {
                    _selectedLanguage = value!;
                  });
                },
              ),
              SizedBox(
                height: 20,
              ),
              RadioListTile<String>(
                value: "French",
                groupValue: _selectedLanguage,
                title: Text(
                  "French",
                  style: GoogleFonts.slabo13px(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87),
                ),
                onChanged: (value) {
                  setState(() {
                    _selectedLanguage = value!;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TermsAndConditionsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Terms and Conditions",
          style: GoogleFonts.sansita(
            color: Colors.white,
            fontWeight: FontWeight.bold, // Title color and font weight
            fontSize: 22, // Adjusted font size
          ),
        ),
        backgroundColor: Colors.black87,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
          onPressed: () =>
              Navigator.pop(context), // Back to the previous screen
        ),
      ),
      body: Container(
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [Colors.blueGrey.shade300, Colors.green.shade200],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(26.0),
          child: Text(
            "Terms and Conditions: \n\n"
            "1. You must be at least 18 years old to use this app.\n\n"
            "2. Do not share your account details with anyone.\n\n"
            "3. Violation of rules can lead to account suspension.\n\n"
            "4. For more information, contact support@yourapp.com.",
            style: TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}

class AppVersionPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "App Version",
          style: GoogleFonts.sansita(
            color: Colors.white,
            fontWeight: FontWeight.bold, // Title color and font weight
            fontSize: 22, // Adjusted font size
          ),
        ),
        backgroundColor: Colors.black87,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
          onPressed: () =>
              Navigator.pop(context), // Back to the previous screen
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [Colors.blueGrey.shade300, Colors.green.shade200],
          ),
        ),
        child: Center(
          child: Text(
            "App Version: 1.0.0\n\n"
            "Last Updated: November 2024\n\n"
            "For updates, visit www.yourapp.com.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}