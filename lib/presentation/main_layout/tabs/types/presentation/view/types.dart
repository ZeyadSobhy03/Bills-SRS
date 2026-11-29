import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/core/resources/color/color_manger.dart';
import 'package:project/presentation/main_layout/tabs/types/presentation/view/sections/types_card.dart';
import 'package:project/presentation/main_layout/tabs/types/presentation/view/sections/types_list.dart';

import '../../data/model/types_model.dart';
import '../view_model/types_view_model.dart';

class Types extends StatelessWidget {
  const Types({super.key});

  @override
  Widget build(BuildContext context) {
    return const _TypesView();
  }
}

class _TypesView extends StatefulWidget {
  const _TypesView();

  @override
  State<_TypesView> createState() => _TypesViewState();
}

class _TypesViewState extends State<_TypesView> {
  final _scroll = ScrollController();
  TypesModel? _editing;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _edit(TypesModel t) {
    setState(() => _editing = t);
    _scroll.animateTo(
      0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TypesCubit, TypesState>(
      listenWhen: (_, s) => s.message != null || s.error != null,
      listener: (context, s) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: s.error != null
                ? ColorManger.red
                : ColorManger.green,
            content: Text(s.error ?? s.message!),
          ),
        );
      },
      child: LayoutBuilder(
        builder: (context, c) {
          final small = c.maxWidth < 700;
          return SingleChildScrollView(
            controller: _scroll,
            padding: EdgeInsets.symmetric(
              horizontal: small ? 16 : 48,
              vertical: small ? 16 : 36,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TypesCard(
                  editing: _editing,
                  onDone: () => setState(() => _editing = null),
                ),
                const SizedBox(height: 24),
                TypesList(onEdit: _edit),
              ],
            ),
          );
        },
      ),
    );
  }
}
