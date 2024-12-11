import 'package:stacked/stacked.dart';

class CompanyInfoViewModel extends BaseViewModel {
  final Map<String, dynamic> _companyInfo = {
    "name": "OZA Piping System Pvt Ltd",
    "company_name": "OZA Piping System Pvt Ltd",
    "abbreviation": "OPSPL",
    "default_currency": "INR",
    "country": "India",
    "gstin": "27AACCO5523F1ZM",
    "pan": "AACCO5523F",
    "phone_no": "9890299999",
    "email": "mahesh@ozagroupindia.com",
    "website": "https://www.ozagroupindia.com/",
    "total_monthly_sales": 2219706.45,
    "credit_limit": 0.0,
  };

  Map<String, dynamic> get companyInfo => _companyInfo;
}
