// utils/constants.dart
import 'package:flutter/material.dart';

class AppConstants {
  // API URLs
  static const String plantNetApiUrl =
      'https://my-api.plantnet.org/v2/identify/all';
  static const String newsApiUrl = 'https://newsapi.org/v2/everything';

  // API Keys (These should be in .env file in production)
  static const String plantNetApiKey = 'your-plantnet-api-key-here';
  static const String newsApiKey = 'your-news-api-key-here';

  // App Colors
  static const Color primaryColor = Color(0xFF2E7D32);
  static const Color secondaryColor = Color(0xFF4CAF50);
  static const Color accentColor = Color(0xFF8BC34A);
  static const Color dangerColor = Color(0xFFD32F2F);
  static const Color warningColor = Color(0xFFFFA000);
  static const Color infoColor = Color(0xFF1976D2);

  // App Text Styles
  static const TextStyle appTitleStyle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );

  static const TextStyle sectionTitleStyle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: primaryColor,
  );

  static const TextStyle bodyTextStyle = TextStyle(
    fontSize: 16,
    color: Colors.black87,
  );

  static const TextStyle captionTextStyle = TextStyle(
    fontSize: 14,
    color: Colors.grey,
  );

  // Crop Types
  static const List<String> cropTypes = [
    'Wheat',
    'Rice',
    'Cotton',
    'Sugarcane',
    'Maize',
    'Potato',
    'Tomato',
    'Vegetables',
    'Fruits',
    'Other',
  ];

  // Disease Symptoms
  static const List<String> commonSymptoms = [
    'Yellow Spots',
    'Brown Patches',
    'White Powder',
    'Black Spots',
    'Holes in Leaves',
    'Wilting',
    'Stunted Growth',
    'Leaf Curling',
    'Rotting',
    'Discoloration',
  ];

  // Expert Contacts
  static const List<Map<String, String>> expertContacts = [
    {
      'name': 'Dr. Ali Ahmed',
      'specialization': 'Wheat & Rice Specialist',
      'phone': '+92 300 1234567',
      'email': 'ali.ahmed@agriculture.pk',
    },
    {
      'name': 'Sarah Khan',
      'specialization': 'Vegetable Crops Expert',
      'phone': '+92 301 2345678',
      'email': 'sarah.khan@agro.pk',
    },
    {
      'name': 'Agricultural Dept. Helpline',
      'specialization': 'Government Support',
      'phone': '0800-12345',
      'email': 'help@agridept.pk',
    },
  ];

  // App Strings for Localization
  static const Map<String, Map<String, String>> appStrings = {
    'en': {
      'appTitle': 'AgroCare',
      'home': 'Home',
      'detectDisease': 'Detect Disease',
      'expertHelp': 'Expert Help',
      'cropNews': 'Crop News',
      'language': 'Language',
      'uploadImage': 'Upload Image',
      'takePhoto': 'Take Photo',
      'chooseFromGallery': 'Choose from Gallery',
      'analyzing': 'Analyzing...',
      'diseaseFound': 'Disease Found',
      'symptoms': 'Symptoms',
      'cause': 'Cause',
      'selectLanguage': 'Select Language',
      'noImageSelected': 'No image selected',
      'clearImage': 'Clear Image',
      'selectCrop': 'Select Crop',
      'selectSymptoms': 'Select Symptoms',
      'analyze': 'Analyze',
      'contactExpert': 'Contact Expert',
      'articleLinkNotAvailable': 'Article link not available',
      'cannotOpenArticle': 'Cannot open this article',
      'tryAgain': 'Try Again',
      'registrationFailed': 'Registration failed',
      'createAccount': 'Create Account',
      'role_farmer': 'Farmer',
      'role_expert': 'Agriculture Expert',
      'role_student': 'Student',
      'role_researcher': 'Researcher',
      'rememberMe': 'Remember me',
      'cancel': 'Cancel',
      'done': 'Done',
      'chooseCropSubtitle': 'Choose the crop from the list below',
      'profileSaved': 'Profile saved',
      'save': 'Save',
      'error': 'Error',
      'welcome': 'Welcome to AgroCare',
      'signInToContinue': 'Sign in to continue',
      'sendResetLink': 'Send Reset Link',
      'resetPassword': 'Reset Password',
      'forgotPassword': 'Forgot Password?',
      'enterEmailForReset': 'Enter your email to receive a password reset link',
      'checkEmailForReset': 'Check your email for reset instructions',
      'loadingNews': 'Loading agricultural news...',
      'noNewsAvailable': 'No agricultural news available',
      'checkBackLater': 'Check back later for the latest agricultural updates',
      'joinCommunity': 'Join AgroCare Community',
      'createAccountSubtitle': 'Create an account to get started',
      'iAm': 'I am a',
      'fullName': 'Full Name',
      'emailLabel': 'Email',
      'phoneNumberLabel': 'Phone Number',
      'passwordLabel': 'Password',
      'confirmPasswordLabel': 'Confirm Password',
      'pleaseEnterFullName': 'Please enter your full name',
      'pleaseEnterEmail': 'Please enter your email',
      'pleaseEnterValidEmail': 'Please enter a valid email',
      'pleaseEnterPhone': 'Please enter your phone number',
      'pleaseEnterPassword': 'Please enter your password',
      'passwordMin6': 'Password must be at least 6 characters',
      'pleaseConfirmPassword': 'Please confirm your password',
      'passwordsDoNotMatch': 'Passwords do not match',
      'termsAndConditions': 'I agree to the Terms & Conditions',
      'signIn': 'Sign In',
      'latestNews': 'Latest News',
    },
    'ur': {
      'appTitle': 'ایگرو کیئر',
      'home': 'ہوم',
      'detectDisease': 'بیماری کی تشخیص',
      'expertHelp': 'ماہرین سے مدد',
      'cropNews': 'فصلوں کی خبریں',
      'language': 'زبان',
      'takePhoto': 'تصویر کھینچیں',
      'chooseFromGallery': 'گیلری سے منتخب کریں',
      'analyzing': 'جائزہ لیا جا رہا ہے...',
      'diseaseFound': 'بیماری کی تشخیص',
      'symptoms': 'علامات',
      'cause': 'وجہ',
      'treatment': 'علاج',
      'selectLanguage': 'زبان منتخب کریں',
      'noImageSelected': 'کوئی تصویر منتخب نہیں کی گئی',
      'clearImage': 'تصویر ہٹائیں',
      'selectCrop': 'فصل منتخب کریں',
      'selectSymptoms': 'علامات منتخب کریں',
      'analyze': 'تجزیہ کریں',
      'contactExpert': 'ماہر سے رابطہ کریں',
      'articleLinkNotAvailable': 'مضمون کا لنک دستیاب نہیں',
      'cannotOpenArticle': 'یہ مضمون کھولا نہیں جا سکتا',
      'tryAgain': 'دوبارہ کوشش کریں',
      'registrationFailed': 'رجسٹریشن ناکام',
      'createAccount': 'اکاؤنٹ بنائیں',
      'role_farmer': 'کاشتکار',
      'role_expert': 'زرعی ماہر',
      'role_student': 'طالب علم',
      'role_researcher': 'محقق',
      'rememberMe': 'یاد رکھیں',
      'cancel': 'منسوخ کریں',
      'done': 'مکمل',
      'chooseCropSubtitle': 'نیچے دی گئی فہرست میں سے فصل منتخب کریں',
      'profileSaved': 'پروفائل محفوظ ہو گیا',
      'save': 'محفوظ کریں',
      'error': 'خرابی',
      'latestNews': 'تازہ ترین خبریں',
    },
  };
}
