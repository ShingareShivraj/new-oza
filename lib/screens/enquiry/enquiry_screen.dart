import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import '../../models/enquire.dart';
import 'form_viewmodel.dart';

class FormScreen extends StatefulWidget {
  final List<Item> items;
  const FormScreen({super.key, required this.items});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<EnquiryFormViewModel>.reactive(
      viewModelBuilder: () => EnquiryFormViewModel(),
      onViewModelReady: (model) => model.initialise(widget.items),
      builder: (context, model, child) => Scaffold(
        appBar: AppBar(
          title: const Text('Send Enquiry'),
          backgroundColor: Colors.blueAccent,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Form(
                    key: model.formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('* Required Field',
                            style: TextStyle(color: Colors.grey)),
                        const SizedBox(height: 16),

                        // Name Field
                        _buildTextField(
                          label: 'Party Name *',
                          hintText: 'Your Name',
                          onChanged: (value) => model.enquire.partyName = value,
                          validator: (value) => value == null || value.isEmpty
                              ? 'Party Name is required'
                              : null,
                        ),

                        // Email Field (Not mandatory)
                        _buildTextField(
                          label: 'Email ID',
                          hintText: 'Your Email ID',
                          keyboardType: TextInputType.emailAddress,
                          onChanged: (value) => model.enquire.emailId = value,
                          validator: (String? value) {
                            if (value != null && value.isNotEmpty) {
                              final emailRegex =
                                  RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                              if (!emailRegex.hasMatch(value))
                                return 'Enter a valid email id';
                            }
                            return null;
                          },
                        ),

                        // Mobile Field
                        _buildTextField(
                          label: 'Mobile No. *',
                          hintText: 'Your Mobile No.',
                          keyboardType: TextInputType.number,
                          numericMaxLength: 10,
                          onChanged: (value) => model.enquire.mobileNo = value,
                          validator: (value) {
                            if (value == null || value.isEmpty)
                              return 'Mobile number is required';
                            if (value.length != 10)
                              return 'Enter a 10-digit mobile number';
                            if (!RegExp(r'^[0-9]+$').hasMatch(value))
                              return 'Mobile number should contain only digits';
                            return null;
                          },
                        ),

                        // City Field
                        _buildTextField(
                          label: 'City *',
                          hintText: 'Your City',
                          onChanged: (value) => model.enquire.city = value,
                          validator: (value) => value == null || value.isEmpty
                              ? 'City is required'
                              : null,
                        ),

                        // State Field (Not mandatory)
                        _buildTextField(
                          label: 'State',
                          hintText: 'Your State',
                          onChanged: (value) => model.enquire.state = value,
                        ),

                        // Pincode Field (Not mandatory)
                        _buildTextField(
                          label: 'Pincode',
                          hintText: 'Your Pincode',
                          keyboardType: TextInputType.number,
                          numericMaxLength: 6,
                          onChanged: (value) => model.enquire.pinCode = value,
                          validator: (value) {
                            if (value != null && value.isNotEmpty) {
                              if (value.length != 6)
                                return 'Pincode should be 6 digits';
                              if (!RegExp(r'^[0-9]+$').hasMatch(value))
                                return 'Pincode should contain only digits';
                            }
                            return null;
                          },
                        ),
                        _buildAttachmentField(model),
                        // Comments Field
                        _buildTextField(
                          label: 'Comments',
                          hintText: 'Enter comments',
                          maxLines: 3,
                          onChanged: (value) => model.enquire.comment = value,
                        ),

                        // Attachment Field
                      ],
                    ),
                  ),
                ),
              ),

              // Send Enquiry Button
              Padding(
                padding: const EdgeInsets.only(top: 16.0),
                child: ElevatedButton(
                  onPressed: () {
                    if (model.formKey.currentState!.validate()) {
                      model.submitForm();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    backgroundColor: Colors.black,
                  ),
                  child: const Text(
                    'SEND ENQUIRY',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper method to build text fields with validation
  Widget _buildTextField({
    required String label,
    required String hintText,
    int maxLines = 1,
    required Function(String) onChanged,
    String? Function(String?)? validator,
    TextInputType keyboardType = TextInputType.text,
    int? numericMaxLength, // Optional: Only used if keyboardType is number
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          const SizedBox(height: 8),
          TextFormField(
            keyboardType: keyboardType,
            maxLines: maxLines,
            maxLength:
                keyboardType == TextInputType.number ? numericMaxLength : null,
            decoration: InputDecoration(
              hintText: hintText,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12.0, vertical: 16.0),
              counterText: "", // hides counter if you want a clean look
            ),
            onChanged: onChanged,
            validator: validator,
          ),
        ],
      ),
    );
  }

  // New method for file attachment field
  Widget _buildAttachmentField(EnquiryFormViewModel model) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Attachment (Optional)',
              style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () => model.selectPdf(),
            child: Container(
              padding:
                  const EdgeInsets.symmetric(vertical: 14.0, horizontal: 16.0),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8.0),
                border: Border.all(color: Colors.grey),
              ),
              child: Row(
                children: [
                  const Icon(Icons.attach_file),
                  const SizedBox(width: 8),
                  Text(
                    model.enquire.attachment == null
                        ? 'Tap to select an attachment'
                        : model.enquire.attachment.toString().split("/").last,
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
