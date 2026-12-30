import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../domain/entities/faq_item.dart';

/// Expandable editorial FAQ accordion for booking and studio logistics.
class FaqSection extends StatefulComponent {
  const FaqSection({required this.items, super.key});

  final List<FaqItem> items;

  @override
  State<FaqSection> createState() => _FaqSectionState();
}

class _FaqSectionState extends State<FaqSection> {
  String? _openItemId;

  @override
  void initState() {
    super.initState();
    if (component.items.isNotEmpty) {
      _openItemId = component.items.first.id;
    }
  }

  void _toggle(String id) {
    setState(() {
      _openItemId = _openItemId == id ? null : id;
    });
  }

  @override
  Component build(BuildContext context) {
    return section(id: 'faq', classes: 'section-block section-block--warm', [
      div(classes: 'container', [
        const div(classes: 'section-header section-header--center', [
          span(classes: 'eyebrow', [Component.text('BEFORE YOU BOOK')]),
          h2(classes: 'section-title', [Component.text('Frequently Asked Questions')]),
        ]),
        div(classes: 'faq-list', [
          for (final item in component.items) _buildItem(item),
        ]),
      ]),
    ]);
  }

  Component _buildItem(FaqItem item) {
    final isOpen = _openItemId == item.id;
    return div(classes: 'faq-item', [
      button(
        key: ValueKey('faq-toggle-${item.id}'),
        type: ButtonType.button,
        classes: 'faq-trigger',
        attributes: {'aria-expanded': isOpen ? 'true' : 'false'},
        onClick: () => _toggle(item.id),
        [
          span(classes: 'faq-question', [Component.text(item.question)]),
          span(classes: 'faq-icon', [Component.text(isOpen ? '−' : '+')]),
        ],
      ),
      if (isOpen)
        div(classes: 'faq-answer', [
          p([Component.text(item.answer)]),
        ]),
    ]);
  }
}
