import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../domain/entities/testimonial.dart';

/// Editorial client reviews section.
class TestimonialsSection extends StatelessComponent {
  const TestimonialsSection({required this.testimonials, super.key});

  final List<Testimonial> testimonials;

  @override
  Component build(BuildContext context) {
    return section(id: 'stories', classes: 'section-block', [
      div(classes: 'container', [
        const div(classes: 'section-header section-header--center', [
          span(classes: 'eyebrow', [Component.text('CLIENT NOTES')]),
          h2(classes: 'section-title', [Component.text('Words from Past Sessions')]),
          p(classes: 'section-subtitle', [
            Component.text(
              'Kind reflections from founders, couples, and families who trusted Gemini Photography.',
            ),
          ]),
        ]),
        div(classes: 'testimonials-grid', [
          for (final item in testimonials)
            article(classes: 'testimonial-card', [
              div([
                const div(classes: 'testimonial-quote-mark', [Component.text('“')]),
                p(classes: 'testimonial-quote', [Component.text(item.quote)]),
              ]),
              div([
                div(classes: 'testimonial-author', [Component.text(item.clientName)]),
                div(classes: 'testimonial-meta', [
                  Component.text('${item.sessionType} · ${item.location}'),
                ]),
              ]),
            ]),
        ]),
      ]),
    ]);
  }
}
