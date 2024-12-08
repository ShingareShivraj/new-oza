import 'package:flutter/material.dart';
import 'package:oza/screens/company/company_viewmodel.dart';
import 'package:stacked/stacked.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
// Import url_launcher
import '../../services/call_services.dart'; // Import Font Awesome icons

class CompanyInfoView extends StatelessWidget {
  const CompanyInfoView({super.key});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<CompanyInfoViewModel>.reactive(
      viewModelBuilder: () => CompanyInfoViewModel(),
      builder: (context, model, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('About Us'),
            centerTitle: true,
            backgroundColor: Colors.blueAccent,
          ),
          body: SingleChildScrollView( // Use SingleChildScrollView to make it scrollable on smaller screens
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Company name with better styling
                const Text(
                  'OZA Piping System Pvt Ltd',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueAccent,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                // Description with better readability
                Text(
                  'Oza Group is the global expert for the safe and reliable transportation of water, chemicals, and gas. '
                      'The maintenance-free and long-lived piping systems made of plastics help implement vital applications of our customers faster, more cost-effectively, and more sustainably. '
                      'Oza Group supports its customers throughout all phases of their projects from planning to commissioning. '
                      'Oza Group is one of the major piping solution providing companies with strong Brand Value. EVERYTHING IN ONE SINGLE SOURCE',
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[700],
                    height: 1.5, // Line height for readability
                  ),
                ),
                const SizedBox(height: 30),

                // Section heading "Stay Connected"
                const Text(
                  'Stay Connected:',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueAccent,
                  ),
                ),
                const SizedBox(height: 20),

                // Social Media and contact buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(child: _buildSocialMediaIcon(
                      icon: FontAwesomeIcons.facebook,
                      onPressed: () => _launchUrl('https://www.facebook.com/OZAPIPING/'),
                    )),
                    Expanded(child: _buildSocialMediaIcon(
                      icon: FontAwesomeIcons.instagram,
                      onPressed: () => _launchUrl('https://www.instagram.com/ozagroupindia/?hl=en'),
                    )),
                    Expanded(child: _buildSocialMediaIcon(
                      icon: FontAwesomeIcons.youtube,
                      onPressed: () => _launchUrl('https://www.youtube.com/channel/UChdz2jn3q3S_QloxjCS1ynA'),
                    )),
                    Expanded(child: _buildSocialMediaIcon(
                      icon: Icons.phone,
                      onPressed: () => CallsAndMessagesService().call(model.companyInfo['phone_no']),
                    )),
                    Expanded(child: _buildSocialMediaIcon(
                      icon: Icons.email,
                      onPressed: () => CallsAndMessagesService().sendEmail(model.companyInfo['email']),
                    )),
                  ],
                ),

                const SizedBox(height: 30),

                // Website ListTile with upgraded UI
                Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: const Icon(
                      Icons.web,
                      color: Colors.blueAccent,
                      size: 30,
                    ),
                    title: const Text(
                      'Visit Our Website',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      'Tap to visit our website',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    onTap: () => _launchUrl(model.companyInfo['website']), // Replace with actual website URL
                    tileColor: Colors.blueAccent.withOpacity(0.1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    trailing: const Icon(Icons.arrow_forward, color: Colors.blueAccent),
                  ),
                ),
                const SizedBox(height: 16),

                // Address ListTile with upgraded UI
                Card(
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: const Icon(
                      Icons.location_on,
                      color: Colors.green,
                      size: 30,
                    ),
                    title: const Text(
                      'View Our Address',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: const Text(
                      "D33/2 M.I.D.C\nBehind Swagat Canteen, Miraj\nSangli\nMaharashtra, State Code: 27\nPIN Code: 416410\nIndia",
                      style: TextStyle(color: Colors.grey),
                    ),
                    onTap: () => _launchUrl(
                        'https://www.google.com/maps/dir//H-23,+OZA+PIPING+SYSTEM+PVT.+LTD.,+behind+Latthe+Polytechnic+College,+M.I,+D.C,+MIDC+Kupwad,+Sangli,+Maharashtra+416436/data=!4m6!4m5!1m1!4e2!1m2!1m1!1s0x3bc12321e5f2d34d:0xf51f79107d040211?sa=X&ved=1t:57443&ictx=111'), // Replace with actual address URL
                    tileColor: Colors.green.withOpacity(0.1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    trailing: const Icon(Icons.arrow_forward, color: Colors.green),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Helper function to build social media icons with hover effect and size adjustments
  Widget _buildSocialMediaIcon({required IconData icon, required VoidCallback onPressed}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: GestureDetector(
        onTap: onPressed,
        child: CircleAvatar(
          radius: 30,
          backgroundColor: Colors.blueAccent.withOpacity(0.1),
          child: Icon(
            icon,
            color: Colors.blueAccent,
            size: 30,
          ),
        ),
      ),
    );
  }

  // Function to launch a URL
  void _launchUrl(String url) {
    CallsAndMessagesService().launchInWebView(Uri.parse(url));
  }
}
