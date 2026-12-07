import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/contacts_provider.dart';
import '../theme/app_colors.dart';
import '../widgets/add_contact_sheet.dart';
import '../widgets/contact_card.dart';
import '../widgets/empty_state_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openAddContactSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const AddContactBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ContactsProvider>();
    final contacts = provider.contacts;

    return Scaffold(
      backgroundColor: AppColors.darkBlue,
      appBar: AppBar(
        backgroundColor: AppColors.darkBlue,
        elevation: 0,
        title: const Text(
          'Route',
          style: TextStyle(
            color: AppColors.gold,
            fontSize: 28,
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: provider.isEmpty
            ? const EmptyContactsWidget()
            : GridView.builder(
                itemCount: contacts.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.63,
                ),
                itemBuilder: (context, index) {
                  final contact = contacts[index];
                  return ContactCard(
                    contact: contact,
                    onDelete: () => provider.deleteContact(contact.id),
                  );
                },
              ),
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!provider.isEmpty)
            FloatingActionButton(
              heroTag: 'delete_last_btn',
              backgroundColor: AppColors.red,
              foregroundColor: AppColors.white,
              onPressed: () {
                provider.deleteContact(contacts.last.id);
              },
              child: const Icon(Icons.delete),
            ),
          if (!provider.isEmpty && !provider.isFull) const SizedBox(height: 12),
          if (!provider.isFull)
            FloatingActionButton(
              heroTag: 'add_contact_btn',
              backgroundColor: AppColors.gold,
              foregroundColor: AppColors.darkBlue,
              onPressed: () => _openAddContactSheet(context),
              child: const Icon(Icons.add),
            ),
        ],
      ),
    );
  }
}
