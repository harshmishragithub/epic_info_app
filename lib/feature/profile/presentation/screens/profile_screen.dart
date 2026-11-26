import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../auth/bloc/auth_bloc.dart';
import '../widgets/profile_widgets.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _name = 'User';
  String _email = 'user@epicinfo.app';

  List<SavedAddress> _addresses = const [
    SavedAddress(
      label: 'Home',
      address: '204, Green Park Residency, Sector 14',
    ),
    SavedAddress(
      label: 'Office',
      address: '5th Floor, Tech Hub Tower, MG Road',
    ),
  ];
  int _selectedAddressIndex = 0;

  static const _paymentMethods = [
    {
      'icon': Icons.account_balance_wallet_outlined,
      'title': 'UPI',
      'subtitle': 'user@upi',
    },
    {
      'icon': Icons.credit_card_outlined,
      'title': 'Credit / Debit Card',
      'subtitle': '•••• •••• •••• 4242',
    },
    {
      'icon': Icons.payments_outlined,
      'title': 'Cash on Service',
      'subtitle': 'Pay after service completion',
    },
  ];
  int _selectedPaymentIndex = 0;

  bool _bookingUpdates = true;
  bool _serviceReminders = true;
  bool _promotionalOffers = false;

  static const _menuItems = [
    {'icon': Icons.person_outline_rounded,     'label': 'Edit Profile'},
    {'icon': Icons.location_on_outlined,       'label': 'Saved Addresses'},
    {'icon': Icons.payment_outlined,           'label': 'Payment Methods'},
    {'icon': Icons.notifications_none_rounded, 'label': 'Notifications'},
    {'icon': Icons.help_outline_rounded,       'label': 'Help & Support'},
    {'icon': Icons.privacy_tip_outlined,       'label': 'Privacy Policy'},
  ];

  void _showSheet(Widget child) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => SafeArea(top: false, child: child),
    );
  }

  void _handleMenuTap(String label) {
    switch (label) {
      case 'Edit Profile':
        _showSheet(
          EditProfileSheet(
            initialName: _name,
            initialEmail: _email,
            onSave: (name, email) {
              setState(() {
                _name = name;
                _email = email;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Profile updated')),
              );
            },
          ),
        );
      case 'Saved Addresses':
        _showSheet(
          SavedAddressesSheet(
            addresses: _addresses,
            selectedIndex: _selectedAddressIndex,
            onUpdated: (addresses, selected) {
              setState(() {
                _addresses = addresses;
                _selectedAddressIndex = selected;
              });
            },
          ),
        );
      case 'Payment Methods':
        _showSheet(
          PaymentMethodsSheet(
            methods: _paymentMethods,
            selectedIndex: _selectedPaymentIndex,
            onSelected: (index) {
              setState(() => _selectedPaymentIndex = index);
            },
          ),
        );
      case 'Notifications':
        _showSheet(
          NotificationsSheet(
            bookingUpdates: _bookingUpdates,
            serviceReminders: _serviceReminders,
            promotionalOffers: _promotionalOffers,
            onChanged: (booking, reminders, promos) {
              setState(() {
                _bookingUpdates = booking;
                _serviceReminders = reminders;
                _promotionalOffers = promos;
              });
            },
          ),
        );
      case 'Help & Support':
        _showSheet(const HelpSupportSheet());
      case 'Privacy Policy':
        _showSheet(const PrivacyPolicySheet());
    }
  }

  Future<void> _confirmLogout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.divider),
        ),
        title: const Text(
          'Logout',
          style: TextStyle(color: AppColors.textDark, fontWeight: FontWeight.w700),
        ),
        content: const Text(
          'Are you sure you want to sign out of your account?',
          style: TextStyle(color: AppColors.textMid, fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text(
              'Cancel',
              style: TextStyle(color: AppColors.textMid),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: Colors.white,
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) {
      context.read<AuthBloc>().add(LogoutRequested());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: const Text('Profile'),
        automaticallyImplyLeading: false,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
        children: [
          Center(
            child: Column(
              children: [
                ProfileHeader(
                  name: _name,
                  email: _email,
                ),
                const SizedBox(height: 20),
                const ProfileStatsCard(
                  stats: [
                    ProfileStatItem(value: '3', label: 'Bookings'),
                    ProfileStatItem(value: '2', label: 'Completed'),
                    ProfileStatItem(value: '4.8', label: 'Rating'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          ProfileMenuCard(
            items: _menuItems,
            onItemTap: _handleMenuTap,
          ),
          const SizedBox(height: 20),
          BlocListener<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is AuthUnauthenticated) {
                context.go('/login');
              }
            },
            child: ProfileLogoutButton(
              onPressed: _confirmLogout,
            ),
          ),
        ],
      ),
    );
  }
}
