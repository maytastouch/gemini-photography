import '../entities/photography_package.dart';

/// Contract for retrieving photography packages.
///
/// Swap the in-memory implementation for an HTTP/CMS repository later without
/// changing domain use cases or UI components.
abstract interface class PackageRepository {
  List<PhotographyPackage> getPackages();
  PhotographyPackage? getPackageById(String id);
}
