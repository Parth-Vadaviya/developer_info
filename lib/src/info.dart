import 'package:flutter/material.dart';

class DeveloperInfo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Developer Info', // Changed here
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.pink.shade300,
        foregroundColor: Colors.white,
        shadowColor: Color(0xFFB03A5B),
        elevation: 6,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(Icons.menu),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Column(
                  children: [
                    Image.asset(
                      'assets/logo.png',
                      height: 80,
                    ),
                    Text(
                      'AppName',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  color: Colors.purple[100],
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDetailRow(
                        'Developer Name', // Changed here
                        'Your Name Here'), // Users can replace
                    _buildDetailRow('Mentored by',
                        'Prof. Mehul Bhundiya\n(Computer Engineering Department)'),
                    _buildDetailRow(
                        'Explored by', 'ASWDC, School Of Computer Science'),
                    _buildDetailRow('Eulogized by',
                        'Darshan University, Rajkot, Gujarat - INDIA'),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Text(
                'About ASWDC',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.purple),
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset('assets/logo2.png', height: 60),
                    SizedBox(height: 8),
                    Text(
                      'ASWDC is Application, Software and Website Development Center @ Darshan University run by Students and Staff of School of Computer Science.\n\nSole purpose of ASWDC is to bridge gap between university curriculum & industry demands. Students learn cutting edge technologies, develop real world applications & experience professional environment @ASWDC under guidance of industry experts & faculty members.',
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              _buildContactSection(),
              SizedBox(height: 16),
              _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: RichText(
        text: TextSpan(
          text: '$title: ',
          style: TextStyle(
              fontWeight: FontWeight.bold, color: Colors.black, fontSize: 16),
          children: [
            TextSpan(
                text: value, style: TextStyle(fontWeight: FontWeight.normal))
          ],
        ),
      ),
    );
  }

  Widget _buildContactSection() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.purple),
        borderRadius: BorderRadius.circular(8),
      ),
      padding: EdgeInsets.all(12),
      child: Column(
        children: [
          _buildContactRow(Icons.email, 'aswdc@darshan.ac.in'),
          _buildContactRow(Icons.phone, '+91-9727747317'),
          _buildContactRow(Icons.language, 'www.darshan.ac.in'),
        ],
      ),
    );
  }

  Widget _buildContactRow(IconData icon, String info) {
    return ListTile(
      leading: Icon(icon, color: Colors.purple),
      title: Text(
        info,
        style: TextStyle(fontSize: 16),
      ),
    );
  }

  Widget _buildFooter() {
    return Column(
      children: [
        Text('© 2025 Darshan University'),
        Text('All Rights Reserved - Privacy Policy'),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Made with '),
            Icon(Icons.favorite, color: Colors.red),
            Text(' in India'),
          ],
        ),
      ],
    );
  }
}
