part of '../export.dart';

class ThemePickerDialog extends ConsumerStatefulWidget {
  const ThemePickerDialog({
    required this.initialColor,
    required this.onColorSelected,
    required this.selectedColorPickerName,
    super.key,
  });

  final Color initialColor;
  final ValueChanged<Color> onColorSelected;
  final String selectedColorPickerName;
  @override
  ConsumerState<ThemePickerDialog> createState() => _ThemePickerDialogState();
}

class _ThemePickerDialogState extends ConsumerState<ThemePickerDialog> {
  late Color pickerColor;

  @override
  void initState() {
    super.initState();
    pickerColor = widget.initialColor;
  }

  @override
  Widget build(BuildContext context) {
    final themeState = ref.watch(themeProvider);
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      backgroundColor: themeState.scaffoldBackgroundColor,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            //! Header Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Pick a Theme Color',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.close),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),

            const SizedBox(height: 12),

            //! Color Picker
            SingleChildScrollView(
              child: ColorPicker(
                pickerColor: pickerColor,
                onColorChanged: (color) {
                  setState(() => pickerColor = color);
                },
                labelTypes: const [],
                pickerAreaBorderRadius: const BorderRadius.all(
                  Radius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 16),

            //! Selected color preview
            Container(
              height: 50,
              width: double.infinity,
              decoration: BoxDecoration(
                color: pickerColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              alignment: Alignment.center,
              child: Text(
                'Selected Color',
                style: TextStyle(
                  color: useWhiteForeground(pickerColor)
                      ? Colors.white
                      : Colors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(height: 20),

            //! Apply Button
            CustomButton(
              height: 45,
              width: double.infinity,
              padding: EdgeInsets.zero,
              onPressed: () {
                widget.onColorSelected(pickerColor);
                Navigator.of(context).pop();
              },
              name: 'Apply',
            ),
          ],
        ),
      ),
    );
  }
}
