import 'package:flutter/material.dart';

class FilterPasserProvider with ChangeNotifier {
  DateTime? selectedEndDate;
  DateTime? selectedStartDate;
  List<String> selectedCategories = [];

  void setStartDate(DateTime? date) {
    selectedStartDate = date;
    notifyListeners();
  }

  void setEndDate(DateTime? date) {
    selectedEndDate = date;
    notifyListeners();
  }

  void addCategory(String category) {
    selectedCategories.add(category);
    notifyListeners();
  }

  void removeCategory(String category) {
    selectedCategories.remove(category);
    notifyListeners();
  }

  void clearFilters() {
    selectedStartDate = null;
    selectedEndDate = null;
    selectedCategories = [];
    notifyListeners();
  }
}
