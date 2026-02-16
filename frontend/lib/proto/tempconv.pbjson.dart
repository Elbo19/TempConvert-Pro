// This is a generated file - do not edit.
//
// Generated from tempconv.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use convertRequestDescriptor instead')
const ConvertRequest$json = {
  '1': 'ConvertRequest',
  '2': [
    {'1': 'value', '3': 1, '4': 1, '5': 1, '10': 'value'},
    {'1': 'from_unit', '3': 2, '4': 1, '5': 9, '10': 'fromUnit'},
    {'1': 'to_unit', '3': 3, '4': 1, '5': 9, '10': 'toUnit'},
  ],
};

/// Descriptor for `ConvertRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List convertRequestDescriptor = $convert.base64Decode(
    'Cg5Db252ZXJ0UmVxdWVzdBIUCgV2YWx1ZRgBIAEoAVIFdmFsdWUSGwoJZnJvbV91bml0GAIgAS'
    'gJUghmcm9tVW5pdBIXCgd0b191bml0GAMgASgJUgZ0b1VuaXQ=');

@$core.Deprecated('Use convertResponseDescriptor instead')
const ConvertResponse$json = {
  '1': 'ConvertResponse',
  '2': [
    {'1': 'result', '3': 1, '4': 1, '5': 1, '10': 'result'},
    {'1': 'from_unit', '3': 2, '4': 1, '5': 9, '10': 'fromUnit'},
    {'1': 'to_unit', '3': 3, '4': 1, '5': 9, '10': 'toUnit'},
    {'1': 'original_value', '3': 4, '4': 1, '5': 1, '10': 'originalValue'},
  ],
};

/// Descriptor for `ConvertResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List convertResponseDescriptor = $convert.base64Decode(
    'Cg9Db252ZXJ0UmVzcG9uc2USFgoGcmVzdWx0GAEgASgBUgZyZXN1bHQSGwoJZnJvbV91bml0GA'
    'IgASgJUghmcm9tVW5pdBIXCgd0b191bml0GAMgASgJUgZ0b1VuaXQSJQoOb3JpZ2luYWxfdmFs'
    'dWUYBCABKAFSDW9yaWdpbmFsVmFsdWU=');

@$core.Deprecated('Use emptyDescriptor instead')
const Empty$json = {
  '1': 'Empty',
};

/// Descriptor for `Empty`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List emptyDescriptor =
    $convert.base64Decode('CgVFbXB0eQ==');

@$core.Deprecated('Use supportedUnitsResponseDescriptor instead')
const SupportedUnitsResponse$json = {
  '1': 'SupportedUnitsResponse',
  '2': [
    {'1': 'units', '3': 1, '4': 3, '5': 9, '10': 'units'},
  ],
};

/// Descriptor for `SupportedUnitsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List supportedUnitsResponseDescriptor =
    $convert.base64Decode(
        'ChZTdXBwb3J0ZWRVbml0c1Jlc3BvbnNlEhQKBXVuaXRzGAEgAygJUgV1bml0cw==');
