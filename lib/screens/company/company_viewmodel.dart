import 'package:stacked/stacked.dart';

class CompanyInfoViewModel extends BaseViewModel {
  final Map<String, dynamic> _companyInfo = {
    "name": "OZA Piping System Pvt Ltd",
    "owner": "Administrator",
    "creation_date": "2024-01-28 18:18:25.138717",
    "modified_date": "2024-10-25 00:01:31.255306",
    "modified_by": "Administrator",
    "company_name": "OZA Piping System Pvt Ltd",
    "abbreviation": "OPSPL",
    "default_currency": "INR",
    "country": "India",
    "gstin": "27AACCO5523F1ZM",
    "pan": "AACCO5523F",
    "phone_no": "9890979797",
    "email": "mahesh@ozaagro.com",
    "website": "www.ozaagro.com",
    "total_monthly_sales": 2219706.45,
    "credit_limit": 0.0,
  };

  Map<String, dynamic> get companyInfo => _companyInfo;
}
