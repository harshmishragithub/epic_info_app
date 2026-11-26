import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class SavedAddress {
  final String label;
  final String address;

  const SavedAddress({required this.label, required this.address});
}

class SavedAddressesSheet extends StatefulWidget {
  final List<SavedAddress> addresses;
  final int selectedIndex;
  final void Function(List<SavedAddress> addresses, int selectedIndex)
      onUpdated;

  const SavedAddressesSheet({
    super.key,
    required this.addresses,
    required this.selectedIndex,
    required this.onUpdated,
  });

  @override
  State<SavedAddressesSheet> createState() => _SavedAddressesSheetState();
}

class _SavedAddressesSheetState extends State<SavedAddressesSheet> {
  late List<SavedAddress> _items;
  late int _selected;
  bool _adding = false;
  final _labelCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _items = List.of(widget.addresses);
    _selected = widget.selectedIndex;
  }

  @override
  void dispose() {
    _labelCtrl.dispose();
    _addressCtrl.dispose();
    super.dispose();
  }

  void _addAddress() {
    final label = _labelCtrl.text.trim();
    final address = _addressCtrl.text.trim();
    if (label.isEmpty || address.isEmpty) return;

    setState(() {
      _items.add(SavedAddress(label: label, address: address));
      _selected = _items.length - 1;
      _adding = false;
      _labelCtrl.clear();
      _addressCtrl.clear();
    });
    widget.onUpdated(_items, _selected);
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 20, 20, 24 + bottomInset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Saved Addresses',
                style: TextStyle(
                  color: AppColors.textDark,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              TextButton.icon(
                onPressed: () => setState(() => _adding = !_adding),
                icon: Icon(
                  _adding ? Icons.close_rounded : Icons.add_rounded,
                  size: 18,
                  color: AppColors.primary,
                ),
                label: Text(
                  _adding ? 'Cancel' : 'Add New',
                  style: const TextStyle(color: AppColors.primary),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (_adding) ...[
            TextField(
              controller: _labelCtrl,
              style: const TextStyle(color: AppColors.textDark, fontSize: 14),
              decoration: const InputDecoration(
                labelText: 'Label (e.g. Home, Office)',
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _addressCtrl,
              maxLines: 2,
              style: const TextStyle(color: AppColors.textDark, fontSize: 14),
              decoration: const InputDecoration(
                labelText: 'Full Address',
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 46,
              child: ElevatedButton(
                onPressed: _addAddress,
                child: const Text('Save Address'),
              ),
            ),
          ] else
            ...List.generate(_items.length, (i) {
              final item = _items[i];
              final isSelected = i == _selected;
              return GestureDetector(
                onTap: () {
                  setState(() => _selected = i);
                  widget.onUpdated(_items, _selected);
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primaryLight
                        : AppColors.surfaceMuted,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected ? AppColors.primary : AppColors.divider,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        isSelected
                            ? Icons.radio_button_checked_rounded
                            : Icons.radio_button_off_rounded,
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.textLight,
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.label,
                              style: const TextStyle(
                                color: AppColors.textDark,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              item.address,
                              style: const TextStyle(
                                color: AppColors.textMid,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (_items.length > 1)
                        IconButton(
                          onPressed: () {
                            setState(() {
                              _items.removeAt(i);
                              if (_selected >= _items.length) {
                                _selected = _items.length - 1;
                              }
                            });
                            widget.onUpdated(_items, _selected);
                          },
                          icon: const Icon(
                            Icons.delete_outline_rounded,
                            color: AppColors.textLight,
                            size: 19,
                          ),
                        ),
                    ],
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }
}
