// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'faculty_session_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$activeAllocationsHash() => r'0eca53831cc7e600de3219798e2cf72dd1c3ae9c';

/// See also [activeAllocations].
@ProviderFor(activeAllocations)
final activeAllocationsProvider =
    AutoDisposeFutureProvider<List<SubjectAllocationModel>>.internal(
      activeAllocations,
      name: r'activeAllocationsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$activeAllocationsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ActiveAllocationsRef =
    AutoDisposeFutureProviderRef<List<SubjectAllocationModel>>;
String _$facultySessionHash() => r'a348c7e1b353a6bf64e93edf9353328f461a4fd2';

/// See also [FacultySession].
@ProviderFor(FacultySession)
final facultySessionProvider =
    AutoDisposeNotifierProvider<FacultySession, FacultySessionState>.internal(
      FacultySession.new,
      name: r'facultySessionProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$facultySessionHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$FacultySession = AutoDisposeNotifier<FacultySessionState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
