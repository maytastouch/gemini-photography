import 'package:gemini_photography/data/datasources/mock_studio_seed.dart';
import 'package:gemini_photography/domain/entities/photography_package.dart';
import 'package:gemini_photography/presentation/components/packages_section.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_test/jaspr_test.dart';

void main() {
  group('PackagesSection', () {
    testComponents('renders all packages in NAD and invokes callback when reserving', (
      tester,
    ) async {
      PhotographyPackage? chosen;

      tester.pumpComponent(
        PackagesSection(
          packages: MockStudioSeed.packages,
          selectedPackageId: 'pkg-signature',
          onSelectPackage: (pkg) => chosen = pkg,
        ),
      );

      expect(find.text('The Essentials Portrait'), findsOneComponent);
      expect(find.text('Signature Lifestyle Story'), findsOneComponent);
      expect(find.text('Full-Day Editorial Collection'), findsOneComponent);
      expect(find.text('Most Requested'), findsOneComponent);
      expect(find.text('N\$5,500'), findsOneComponent);
      expect(find.textContaining('NAD'), findsComponents);

      await tester.click(find.byKey(const ValueKey('reserve-pkg-editorial')));
      expect(chosen?.id, equals('pkg-editorial'));
    });
  });
}
