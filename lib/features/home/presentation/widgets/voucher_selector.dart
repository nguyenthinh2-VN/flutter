import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class VoucherSelector extends StatefulWidget {
  final Function(String code) onApply;
  final bool isApplied;

  const VoucherSelector({
    super.key, 
    required this.onApply,
    required this.isApplied,
  });

  @override
  State<VoucherSelector> createState() => _VoucherSelectorState();
}

class _VoucherSelectorState extends State<VoucherSelector> {
  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Mã giảm giá / Voucher',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                enabled: !widget.isApplied,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Nhập mã giảm giá...',
                  hintStyle: const TextStyle(color: AppTheme.textMuted),
                  filled: true,
                  fillColor: AppTheme.surfaceCard,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: widget.isApplied ? null : () => widget.onApply(_controller.text),
                style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primary),
                child: Text(widget.isApplied ? 'ĐÃ ÁP DỤNG' : 'ÁP DỤNG'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
