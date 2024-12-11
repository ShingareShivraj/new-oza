import 'package:flutter/material.dart';
import 'package:oza/screens/company/company_viewmodel.dart';
import 'package:stacked/stacked.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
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
                      onPressed: () =>CallsAndMessagesService().launchInAppBrowserView(
                        Uri.parse('https://www.facebook.com/OZAPIPING'),
                      ),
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

                const SizedBox(height: 20),

                // Added "Call Us" time information
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.blueAccent.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.blueAccent, width: 1),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Call Us:',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.blueAccent,
                        ),
                      ),
                      const SizedBox(height: 8),
                       Text(
                        'Our customer service is available from 10:00 AM to 6:00 PM.',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey.shade700,
                          height: 1.5,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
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
                  elevation: 5, // Slightly increased elevation for a more prominent shadow effect
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20), // Softer, modern rounded corners
                  ),
                  child: ListTile(
                    onTap: () => CallsAndMessagesService().launchInAppBrowserView(
                      Uri.parse('https://maps.app.goo.gl/V2obY7bBTyZNX7sEA'),
                    ),
                    tileColor: Colors.blueAccent.withOpacity(0.1),
                    contentPadding: const EdgeInsets.all(16), // Padding inside the tile for better content spacing
                    // Title section with icon
                    title: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.directions,
                          color: Colors.blueAccent,
                          size: 24, // Slightly larger icon for better visibility
                        ),
                        SizedBox(width: 12), // Increased space between icon and text
                        Text(
                          'Get Directions',
                          style: TextStyle(
                            color: Colors.blueAccent,
                            fontSize: 18, // Increased font size for better readability
                            fontWeight: FontWeight.w600, // Slightly lighter font weight for a modern look
                          ),
                        ),
                      ],
                    ),

                    // Subtitle section (address)
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8), // Add some space between title and subtitle
                      child: Text(
                        "D33/2 M.I.D.C,Behind Swagat Canteen,\nMiraj, Sangli, Maharashtra, 416410",
                        style: TextStyle(
                          color: Colors.grey.shade700,
                          fontSize: 16,
                          height: 1.5, // Adequate line height for better readability
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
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
