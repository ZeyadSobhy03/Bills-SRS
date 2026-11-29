import 'package:material_ui/material_ui.dart';
import 'package:project/core/resources/color/color_manger.dart';
import 'package:project/core/resources/style/style.dart';

class CustomDropDown<T> extends StatefulWidget {
  const CustomDropDown({
    super.key,
    required this.label,
    required this.entries,
    required this.onChanged,
    this.value,
    this.hint,
    this.validator,
    this.enabled = true,
    this.enableSearch = true,
    this.labelWidth = 140,
    this.menuHeight = 280,
  });

  final String label;
  final List<DropdownMenuEntry<T>> entries;
  final ValueChanged<T?> onChanged;
  final T? value;
  final String? hint;
  final String? Function(T?)? validator;
  final bool enabled;
  final bool enableSearch;
  final double labelWidth;
  final double menuHeight;

  @override
  State<CustomDropDown<T>> createState() => _CustomDropDownState<T>();
}

class _CustomDropDownState<T> extends State<CustomDropDown<T>> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final _fieldKey = GlobalKey<FormFieldState<T>>(); // NEW

  @override
  void initState() {
    super.initState();
    _syncText();
  }

  // NEW: بيقارن محتوى الـ entries مش الـ list نفسها
  bool _sameEntries(
      List<DropdownMenuEntry<T>> a,
      List<DropdownMenuEntry<T>> b,
      ) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i].value != b[i].value || a[i].label != b[i].label) return false;
    }
    return true;
  }

  @override
  void didUpdateWidget(covariant CustomDropDown<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    // NEW: ما نعملش sync غير لو القيمة أو محتوى الليستة اتغير فعلاً
    if (oldWidget.value != widget.value ||
        !_sameEntries(oldWidget.entries, widget.entries)) {
      _syncText();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _fieldKey.currentState?.didChange(widget.value);
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _syncText() {
    final match = widget.entries.where((e) => e.value == widget.value);
    _controller.text = match.isEmpty ? '' : match.first.label;
  }

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(8),
    borderSide: BorderSide(color: color),
  );

  List<DropdownMenuEntry<T>> _filter(
      List<DropdownMenuEntry<T>> all,
      String text,
      ) {
    final q = text.trim().toLowerCase();
    if (q.isEmpty) return all;

    final selected = all.where((e) => e.value == widget.value);
    if (selected.isNotEmpty && selected.first.label.toLowerCase() == q) {
      return all;
    }

    return all.where((e) => e.label.toLowerCase().contains(q)).toList();
  }

  @override
  Widget build(BuildContext context) {
    final field = FormField<T>(
      key: _fieldKey, // NEW
      initialValue: widget.value,
      validator: widget.validator,
      enabled: widget.enabled,
      builder: (state) {
        return DropdownMenu<T>(
          controller: _controller,
          focusNode: _focusNode,
          initialSelection: widget.value,
          enabled: widget.enabled,
          expandedInsets: EdgeInsets.zero,
          menuHeight: widget.menuHeight,
          hintText: widget.hint,
          errorText: state.errorText,

          enableFilter: widget.enableSearch,
          enableSearch: false,
          requestFocusOnTap: widget.enableSearch,
          filterCallback: widget.enableSearch ? _filter : null,

          textStyle: Style.regular14input,
          leadingIcon: widget.enableSearch
              ? const Icon(Icons.search, size: 18, color: ColorManger.label)
              : null,
          trailingIcon: const Icon(
            Icons.keyboard_arrow_down,
            color: ColorManger.label,
          ),
          selectedTrailingIcon: const Icon(
            Icons.keyboard_arrow_up,
            color: ColorManger.primary,
          ),
          onSelected: (v) {
            state.didChange(v);
            widget.onChanged(v);
            _focusNode.unfocus();
          },
          menuStyle: MenuStyle(
            backgroundColor: const WidgetStatePropertyAll(ColorManger.white),
            surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            isDense: true,
            filled: true,
            fillColor:
            widget.enabled ? ColorManger.white : ColorManger.disabledField,
            constraints: const BoxConstraints(minHeight: 44),
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            hintStyle: Style.regular14disabledInput,
            errorStyle: const TextStyle(color: ColorManger.red, fontSize: 12),
            border: _border(ColorManger.inputBorder),
            enabledBorder: _border(ColorManger.inputBorder),
            disabledBorder: _border(ColorManger.inputBorder),
            focusedBorder: _border(ColorManger.primary),
            errorBorder: _border(ColorManger.red),
            focusedErrorBorder: _border(ColorManger.red),
          ),
          dropdownMenuEntries: widget.entries,
        );
      },
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: LayoutBuilder(
        builder: (context, c) {
          final narrow = c.maxWidth < 480;

          if (narrow) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.label, style: Style.semiBold12fieldLabel),
                const SizedBox(height: 8),
                field,
              ],
            );
          }

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: widget.labelWidth,
                child: Padding(
                  padding: const EdgeInsets.only(top: 14),
                  child: Text(
                    widget.label,
                    textAlign: TextAlign.right,
                    style: Style.semiBold12fieldLabel,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(child: field),
            ],
          );
        },
      ),
    );
  }
}