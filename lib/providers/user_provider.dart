import 'package:flutter/material.dart';
import '../models/user_model.dart'; // Keep your existing model import

// 1. Define the genders as an Enum
enum Gender { male, female, preferNotToSay }

class UserProvider with ChangeNotifier {
  // --- EXISTING AUTH/USER LOGIC ---
  UserModel? _user;

  UserModel? get user => _user;

  void setUser(UserModel user) {
    _user = user;
    notifyListeners();
  }

  // --- NEW PERSONALIZATION LOGIC ---

  // State Variables
  Gender _gender = Gender.preferNotToSay;
  bool _isPregnant = false;
  bool _isOnPeriod = false;

  // Getters
  Gender get gender => _gender;
  bool get isPregnant => _isPregnant;
  bool get isOnPeriod => _isOnPeriod;

  // Setters with Logic

  // Change Gender
  void setGender(Gender newGender) {
    if (newGender == _gender) return;

    _gender = newGender;

    // LOGIC: If user is not female, strictly reset female-specific health flags
    if (_gender != Gender.female) {
      _isPregnant = false;
      _isOnPeriod = false;
    }

    notifyListeners();
  }

  // Toggle Pregnancy Status
  void setPregnancyStatus(bool status) {
    if (status == _isPregnant) return;
    _isPregnant = status;

    // LOGIC: You cannot be on your period if you are pregnant
    if (_isPregnant) {
      _isOnPeriod = false;
    }

    notifyListeners();
  }

  // Toggle Period Status
  void setOnPeriodStatus(bool status) {
    if (status == _isOnPeriod) return;
    _isOnPeriod = status;

    // LOGIC: You cannot be pregnant if you are on your period
    if (_isOnPeriod) {
      _isPregnant = false;
    }

    notifyListeners();
  }
}