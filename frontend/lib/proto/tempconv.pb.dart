// This is a generated file - do not edit.
//
// Generated from tempconv.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

/// ConvertRequest represents a temperature conversion request
class ConvertRequest extends $pb.GeneratedMessage {
  factory ConvertRequest({
    $core.double? value,
    $core.String? fromUnit,
    $core.String? toUnit,
  }) {
    final result = create();
    if (value != null) result.value = value;
    if (fromUnit != null) result.fromUnit = fromUnit;
    if (toUnit != null) result.toUnit = toUnit;
    return result;
  }

  ConvertRequest._();

  factory ConvertRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ConvertRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ConvertRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tempconv'),
      createEmptyInstance: create)
    ..aD(1, _omitFieldNames ? '' : 'value')
    ..aOS(2, _omitFieldNames ? '' : 'fromUnit')
    ..aOS(3, _omitFieldNames ? '' : 'toUnit')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConvertRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConvertRequest copyWith(void Function(ConvertRequest) updates) =>
      super.copyWith((message) => updates(message as ConvertRequest))
          as ConvertRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ConvertRequest create() => ConvertRequest._();
  @$core.override
  ConvertRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ConvertRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ConvertRequest>(create);
  static ConvertRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.double get value => $_getN(0);
  @$pb.TagNumber(1)
  set value($core.double value) => $_setDouble(0, value);
  @$pb.TagNumber(1)
  $core.bool hasValue() => $_has(0);
  @$pb.TagNumber(1)
  void clearValue() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get fromUnit => $_getSZ(1);
  @$pb.TagNumber(2)
  set fromUnit($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFromUnit() => $_has(1);
  @$pb.TagNumber(2)
  void clearFromUnit() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get toUnit => $_getSZ(2);
  @$pb.TagNumber(3)
  set toUnit($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasToUnit() => $_has(2);
  @$pb.TagNumber(3)
  void clearToUnit() => $_clearField(3);
}

/// ConvertResponse represents a temperature conversion response
class ConvertResponse extends $pb.GeneratedMessage {
  factory ConvertResponse({
    $core.double? result,
    $core.String? fromUnit,
    $core.String? toUnit,
    $core.double? originalValue,
  }) {
    final result$ = create();
    if (result != null) result$.result = result;
    if (fromUnit != null) result$.fromUnit = fromUnit;
    if (toUnit != null) result$.toUnit = toUnit;
    if (originalValue != null) result$.originalValue = originalValue;
    return result$;
  }

  ConvertResponse._();

  factory ConvertResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ConvertResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ConvertResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tempconv'),
      createEmptyInstance: create)
    ..aD(1, _omitFieldNames ? '' : 'result')
    ..aOS(2, _omitFieldNames ? '' : 'fromUnit')
    ..aOS(3, _omitFieldNames ? '' : 'toUnit')
    ..aD(4, _omitFieldNames ? '' : 'originalValue')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConvertResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConvertResponse copyWith(void Function(ConvertResponse) updates) =>
      super.copyWith((message) => updates(message as ConvertResponse))
          as ConvertResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ConvertResponse create() => ConvertResponse._();
  @$core.override
  ConvertResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ConvertResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ConvertResponse>(create);
  static ConvertResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.double get result => $_getN(0);
  @$pb.TagNumber(1)
  set result($core.double value) => $_setDouble(0, value);
  @$pb.TagNumber(1)
  $core.bool hasResult() => $_has(0);
  @$pb.TagNumber(1)
  void clearResult() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get fromUnit => $_getSZ(1);
  @$pb.TagNumber(2)
  set fromUnit($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFromUnit() => $_has(1);
  @$pb.TagNumber(2)
  void clearFromUnit() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get toUnit => $_getSZ(2);
  @$pb.TagNumber(3)
  set toUnit($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasToUnit() => $_has(2);
  @$pb.TagNumber(3)
  void clearToUnit() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.double get originalValue => $_getN(3);
  @$pb.TagNumber(4)
  set originalValue($core.double value) => $_setDouble(3, value);
  @$pb.TagNumber(4)
  $core.bool hasOriginalValue() => $_has(3);
  @$pb.TagNumber(4)
  void clearOriginalValue() => $_clearField(4);
}

/// Empty message for requests with no parameters
class Empty extends $pb.GeneratedMessage {
  factory Empty() => create();

  Empty._();

  factory Empty.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Empty.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Empty',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tempconv'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Empty clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Empty copyWith(void Function(Empty) updates) =>
      super.copyWith((message) => updates(message as Empty)) as Empty;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Empty create() => Empty._();
  @$core.override
  Empty createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static Empty getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Empty>(create);
  static Empty? _defaultInstance;
}

/// SupportedUnitsResponse contains the list of supported temperature units
class SupportedUnitsResponse extends $pb.GeneratedMessage {
  factory SupportedUnitsResponse({
    $core.Iterable<$core.String>? units,
  }) {
    final result = create();
    if (units != null) result.units.addAll(units);
    return result;
  }

  SupportedUnitsResponse._();

  factory SupportedUnitsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SupportedUnitsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SupportedUnitsResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tempconv'),
      createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'units')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SupportedUnitsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SupportedUnitsResponse copyWith(
          void Function(SupportedUnitsResponse) updates) =>
      super.copyWith((message) => updates(message as SupportedUnitsResponse))
          as SupportedUnitsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SupportedUnitsResponse create() => SupportedUnitsResponse._();
  @$core.override
  SupportedUnitsResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static SupportedUnitsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SupportedUnitsResponse>(create);
  static SupportedUnitsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get units => $_getList(0);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
