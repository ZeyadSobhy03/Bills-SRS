import 'package:material_ui/material_ui.dart';
import 'package:project/presentation/main_layout/tabs/clients/data/model/clients_model.dart';

import '../../../data/model/item_model.dart';
import '../../view_model/invoices_view_model.dart';


double _num(TextEditingController c) => double.tryParse(c.text.trim()) ?? 0;
String _fmt(double v) => v.toStringAsFixed(2);

class InvoiceFormController extends ChangeNotifier {
  InvoiceFormController() {
    sellPrice.addListener(_recalcLine);
    quantity.addListener(_recalcLine);
    percentDiscount.addListener(_onPercentChanged);
    valueDiscount.addListener(_onValueChanged);
    paid.addListener(_recalcTotals);
  }

  // ───── state ─────
  InvoiceModel? editing;
  DateTime? billDate;
  ClientsModel? selectedClient;
  InvoiceItem? selectedItem;
  final List<InvoiceLine> lines = [];

  bool showDetails = false;
  bool showTotals = false;

  double _billsTotal = 0;
  bool _updating = false;

  // ───── text controllers ─────
  final billNumber = TextEditingController();
  final sellPrice = TextEditingController();
  final quantity = TextEditingController();
  final itemDiscount = TextEditingController();
  final lineTotal = TextEditingController(text: '0.00');

  final billsTotal = TextEditingController(text: '0.00');
  final percentDiscount = TextEditingController();
  final valueDiscount = TextEditingController();
  final net = TextEditingController(text: '0.00');
  final paid = TextEditingController();
  final rest = TextEditingController(text: '0.00');

  // ───── getters ─────
  bool get isEditing => editing != null;
  bool get allOpen => showDetails && showTotals;

  bool get hasData =>
      lines.isNotEmpty ||
          isEditing ||
          selectedClient != null ||
          billDate != null ||
          selectedItem != null ||
          paid.text.isNotEmpty ||
          valueDiscount.text.isNotEmpty;

  // ───── UI toggles ─────
  void toggleDetails() {
    showDetails = !showDetails;
    notifyListeners();
  }

  void toggleTotals() {
    showTotals = !showTotals;
    notifyListeners();
  }

  void setAllOpen(bool open) {
    showDetails = open;
    showTotals = open;
    notifyListeners();
  }

  // ───── setters ─────
  void setDate(DateTime d) {
    billDate = d;
    notifyListeners();
  }

  void setClient(ClientsModel? c) {
    selectedClient = c;
    notifyListeners();
  }
  InvoiceModel buildInvoice() => InvoiceModel(
    id: editing?.id,
    billDate: billDate!,
    clientId: selectedClient!.id!,
    percentDiscount: _num(percentDiscount),
    valueDiscount: _num(valueDiscount),
    paidUp: _num(paid),
    lines: List.of(lines),
  );

  void setItem(InvoiceItem? item) {
    selectedItem = item;
    if (item != null) sellPrice.text = _fmt(item.price);
    notifyListeners();
  }

  // ───── calculations ─────
  void _refreshBillsTotal() =>
      _billsTotal = lines.fold(0.0, (sum, l) => sum + l.balance);

  void _recalcLine() =>
      lineTotal.text = _fmt(_num(sellPrice) * _num(quantity));

  void _recalcTotals() {
    final n = (_billsTotal - _num(valueDiscount)).clamp(0.0, double.infinity);
    net.text = _fmt(n.toDouble());
    rest.text = _fmt(n.toDouble() - _num(paid));
    billsTotal.text = _fmt(_billsTotal);
  }

  void _onPercentChanged() {
    if (_updating) return;
    _updating = true;
    final v = _billsTotal * _num(percentDiscount) / 100;
    valueDiscount.text = v == 0 ? '' : _fmt(v);
    _recalcTotals();
    _updating = false;
  }

  void _onValueChanged() {
    if (_updating) return;
    _updating = true;
    final pct = _billsTotal > 0 ? _num(valueDiscount) / _billsTotal * 100 : 0;
    percentDiscount.text = pct == 0 ? '' : _fmt(pct.toDouble());
    _recalcTotals();
    _updating = false;
  }

  // ───── lines ─────
  /// بترجع رسالة الخطأ لو في مشكلة، أو null لو تمام.
  String? addItem() {
    final item = selectedItem;
    if (item == null) return 'Please select an item';

    final qty = _num(quantity).toInt();
    if (qty <= 0) return 'Enter a quantity greater than 0';

    final discount = _num(itemDiscount);
    final price = _num(sellPrice);
    if (discount > price * qty) return 'Discount cannot exceed the total';

    lines.add(InvoiceLine.fromItem(
      item,
      quantity: qty,
      price: price,
      discount: discount,
    ));
    _refreshBillsTotal();

    selectedItem = null;
    sellPrice.clear();
    quantity.clear();
    itemDiscount.clear();
    lineTotal.text = '0.00';

    _onPercentChanged();
    notifyListeners();
    return null;
  }

  void removeLine(int index) {
    lines.removeAt(index);
    _refreshBillsTotal();
    _onPercentChanged();
    notifyListeners();
  }

  void editLine(int index, List<InvoiceItem> allItems) {
    final line = lines.removeAt(index);
    _refreshBillsTotal();

    selectedItem = allItems.where((e) => e.id == line.itemId).firstOrNull;
    showDetails = true;

    sellPrice.text = _fmt(line.price);
    quantity.text = '${line.quantity}';
    itemDiscount.text = line.discount == 0 ? '' : _fmt(line.discount);

    _onPercentChanged();
    notifyListeners();
  }

  // ───── edit existing invoice ─────
  void loadForEdit({
    required InvoiceModel invoice,
    required List<InvoiceLine> invoiceLines,
    required ClientsModel? client,
    required List<InvoiceItem> allItems,
  }) {
    _updating = true;
    billNumber.text = '${invoice.billNumber ?? ''}';
    valueDiscount.text =
    invoice.valueDiscount == 0 ? '' : _fmt(invoice.valueDiscount);
    final pct = invoice.billsTotal > 0
        ? invoice.valueDiscount / invoice.billsTotal * 100
        : 0;
    percentDiscount.text = pct == 0 ? '' : _fmt(pct.toDouble());
    paid.text = invoice.paidUp == 0 ? '' : _fmt(invoice.paidUp);
    _updating = false;

    editing = invoice;
    billDate = invoice.billDate;
    selectedClient = client;

    lines
      ..clear()
      ..addAll(invoiceLines.skip(1));
    _refreshBillsTotal();

    final first = invoiceLines.firstOrNull;
    selectedItem =
    first == null ? null : allItems.where((e) => e.id == first.itemId).firstOrNull;
    if (first != null) {
      sellPrice.text = _fmt(first.price);
      quantity.text = '${first.quantity}';
      itemDiscount.text = first.discount == 0 ? '' : _fmt(first.discount);
    }

    showDetails = true;
    showTotals = true;
    _recalcTotals();
    notifyListeners();
  }

  // ───── save ─────
  /// بترجع رسالة خطأ لو الفاتورة مش جاهزة للحفظ.
  String? validateForSave() {
    if (selectedItem != null && _num(quantity) > 0) {
      showDetails = true;
      notifyListeners();
      return 'Press Add to include the item in the invoice first';
    }
    if (lines.isEmpty) {
      showDetails = true;
      notifyListeners();
      return 'Add at least one item';
    }
    return null;
  }


  // ───── reset ─────
  void reset() {
    _billsTotal = 0;
    _updating = true;
    billNumber.clear();
    sellPrice.clear();
    quantity.clear();
    itemDiscount.clear();
    percentDiscount.clear();
    valueDiscount.clear();
    paid.clear();
    lineTotal.text = '0.00';
    billsTotal.text = '0.00';
    net.text = '0.00';
    rest.text = '0.00';
    _updating = false;

    editing = null;
    lines.clear();
    billDate = null;
    selectedClient = null;
    selectedItem = null;
    notifyListeners();
  }

  // ───── draft ─────
  InvoiceDraft toDraft() => InvoiceDraft(
    editing: editing,
    billDate: billDate,
    client: selectedClient,
    item: selectedItem,
    lines: List.of(lines),
    billNumber: billNumber.text,
    sellPrice: sellPrice.text,
    quantity: quantity.text,
    itemDiscount: itemDiscount.text,
    percent: percentDiscount.text,
    value: valueDiscount.text,
    paid: paid.text,
  );

  void restore(InvoiceDraft d) {
    _updating = true;
    editing = d.editing;
    billDate = d.billDate;
    selectedClient = d.client;
    selectedItem = d.item;
    lines.addAll(d.lines);
    _refreshBillsTotal();

    billNumber.text = d.billNumber;
    sellPrice.text = d.sellPrice;
    quantity.text = d.quantity;
    itemDiscount.text = d.itemDiscount;
    percentDiscount.text = d.percent;
    valueDiscount.text = d.value;
    paid.text = d.paid;
    _updating = false;

    showDetails = true;
    showTotals = true;
    _recalcLine();
    _recalcTotals();
  }

  @override
  void dispose() {
    for (final c in [
      billNumber, sellPrice, quantity, itemDiscount, lineTotal,
      billsTotal, percentDiscount, valueDiscount, net, paid, rest,
    ]) {
      c.dispose();
    }
    super.dispose();
  }
}