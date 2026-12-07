import 'package:flutter/material.dart';
import '../models/contact_model.dart';

class ContactsProvider extends ChangeNotifier {
  static const int maxContacts = 6;
  final List<ContactModel> _contacts = [];

  List<ContactModel> get contacts => List.unmodifiable(_contacts);

  bool get isEmpty => _contacts.isEmpty;

  bool get isFull => _contacts.length >= maxContacts;

  void addContact(ContactModel contact) {
    if (isFull) return;
    _contacts.add(contact);
    notifyListeners();
  }

  void deleteContact(String id) {
    _contacts.removeWhere((c) => c.id == id);
    notifyListeners();
  }
}
