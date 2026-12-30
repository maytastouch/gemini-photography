import '../../domain/entities/photography_package.dart';
import '../../domain/repositories/package_repository.dart';

/// In-memory repository supplying photography packages for the UI phase.
class InMemoryPackageRepository implements PackageRepository {
  InMemoryPackageRepository({required List<PhotographyPackage> packages})
    : _packages = List<PhotographyPackage>.unmodifiable(packages);

  final List<PhotographyPackage> _packages;

  @override
  List<PhotographyPackage> getPackages() => _packages;

  @override
  PhotographyPackage? getPackageById(String id) {
    for (final pkg in _packages) {
      if (pkg.id == id) return pkg;
    }
    return null;
  }
}
