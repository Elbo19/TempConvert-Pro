// This is a generated file - do not edit.
//
// Generated from tempconv.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:grpc/service_api.dart' as $grpc;
import 'package:protobuf/protobuf.dart' as $pb;

import 'tempconv.pb.dart' as $0;

export 'tempconv.pb.dart';

/// TemperatureConversionService provides temperature conversion operations
@$pb.GrpcServiceName('tempconv.TemperatureConversionService')
class TemperatureConversionServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  TemperatureConversionServiceClient(super.channel,
      {super.options, super.interceptors});

  /// Convert converts temperature from one unit to another
  $grpc.ResponseFuture<$0.ConvertResponse> convert(
    $0.ConvertRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$convert, request, options: options);
  }

  /// GetSupportedUnits returns the list of supported temperature units
  $grpc.ResponseFuture<$0.SupportedUnitsResponse> getSupportedUnits(
    $0.Empty request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getSupportedUnits, request, options: options);
  }

  // method descriptors

  static final _$convert =
      $grpc.ClientMethod<$0.ConvertRequest, $0.ConvertResponse>(
          '/tempconv.TemperatureConversionService/Convert',
          ($0.ConvertRequest value) => value.writeToBuffer(),
          $0.ConvertResponse.fromBuffer);
  static final _$getSupportedUnits =
      $grpc.ClientMethod<$0.Empty, $0.SupportedUnitsResponse>(
          '/tempconv.TemperatureConversionService/GetSupportedUnits',
          ($0.Empty value) => value.writeToBuffer(),
          $0.SupportedUnitsResponse.fromBuffer);
}

@$pb.GrpcServiceName('tempconv.TemperatureConversionService')
abstract class TemperatureConversionServiceBase extends $grpc.Service {
  $core.String get $name => 'tempconv.TemperatureConversionService';

  TemperatureConversionServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.ConvertRequest, $0.ConvertResponse>(
        'Convert',
        convert_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.ConvertRequest.fromBuffer(value),
        ($0.ConvertResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.Empty, $0.SupportedUnitsResponse>(
        'GetSupportedUnits',
        getSupportedUnits_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.Empty.fromBuffer(value),
        ($0.SupportedUnitsResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.ConvertResponse> convert_Pre($grpc.ServiceCall $call,
      $async.Future<$0.ConvertRequest> $request) async {
    return convert($call, await $request);
  }

  $async.Future<$0.ConvertResponse> convert(
      $grpc.ServiceCall call, $0.ConvertRequest request);

  $async.Future<$0.SupportedUnitsResponse> getSupportedUnits_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.Empty> $request) async {
    return getSupportedUnits($call, await $request);
  }

  $async.Future<$0.SupportedUnitsResponse> getSupportedUnits(
      $grpc.ServiceCall call, $0.Empty request);
}
