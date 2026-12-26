// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_dashboard_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$studentProfileHash() => r'22c5f739d29b74493b56de8f5db5eb7165f700ec';

/// See also [studentProfile].
@ProviderFor(studentProfile)
final studentProfileProvider =
    AutoDisposeFutureProvider<StudentResponseModel>.internal(
      studentProfile,
      name: r'studentProfileProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$studentProfileHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef StudentProfileRef = AutoDisposeFutureProviderRef<StudentResponseModel>;
String _$studentDashboardHash() => r'bc77c50781d89798458e816b37274c52df93ef2b';

/// See also [StudentDashboard].
@ProviderFor(StudentDashboard)
final studentDashboardProvider =
    AutoDisposeNotifierProvider<
      StudentDashboard,
      AsyncValue<StudentDashboardModel>
    >.internal(
      StudentDashboard.new,
      name: r'studentDashboardProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$studentDashboardHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$StudentDashboard =
    AutoDisposeNotifier<AsyncValue<StudentDashboardModel>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
