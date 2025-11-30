// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'loyalty_point_record.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

Serializer<LoyaltyPointRecord> _$loyaltyPointRecordSerializer =
    new _$LoyaltyPointRecordSerializer();

class _$LoyaltyPointRecordSerializer
    implements StructuredSerializer<LoyaltyPointRecord> {
  @override
  final Iterable<Type> types = const [LoyaltyPointRecord, _$LoyaltyPointRecord];
  @override
  final String wireName = 'LoyaltyPointRecord';

  @override
  Iterable<Object?> serialize(
      Serializers serializers, LoyaltyPointRecord object,
      {FullType specifiedType = FullType.unspecified}) {
    final result = <Object?>[
      'order_list_id',
      serializers.serialize(object.orderListId,
          specifiedType: const FullType(BuiltList, const [
            const FullType.nullable(
                DocumentReference, const [const FullType.nullable(Object)])
          ])),
    ];
    Object? value;
    value = object.clientId;
    if (value != null) {
      result
        ..add('client_id')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                DocumentReference, const [const FullType.nullable(Object)])));
    }
    value = object.points;
    if (value != null) {
      result
        ..add('points')
        ..add(serializers.serialize(value, specifiedType: const FullType(int)));
    }
    value = object.createdAt;
    if (value != null) {
      result
        ..add('created_at')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(DateTime)));
    }
    value = object.modifiedAt;
    if (value != null) {
      result
        ..add('modified_at')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(DateTime)));
    }
    value = object.ffRef;
    if (value != null) {
      result
        ..add('Document__Reference__Field')
        ..add(serializers.serialize(value,
            specifiedType: const FullType(
                DocumentReference, const [const FullType.nullable(Object)])));
    }
    return result;
  }

  @override
  LoyaltyPointRecord deserialize(
      Serializers serializers, Iterable<Object?> serialized,
      {FullType specifiedType = FullType.unspecified}) {
    final result = new LoyaltyPointRecordBuilder();

    final iterator = serialized.iterator;
    while (iterator.moveNext()) {
      final key = iterator.current! as String;
      iterator.moveNext();
      final Object? value = iterator.current;
      switch (key) {
        case 'client_id':
          result.clientId = serializers.deserialize(value,
              specifiedType: const FullType(DocumentReference, const [
                const FullType.nullable(Object)
              ])) as DocumentReference<Object?>?;
          break;
        case 'order_list_id':
          result.orderListId.replace(serializers.deserialize(value,
              specifiedType: const FullType(BuiltList, const [
                const FullType.nullable(
                    DocumentReference, const [const FullType.nullable(Object)])
              ]))! as BuiltList<Object?>);
          break;
        case 'points':
          result.points = serializers.deserialize(value,
              specifiedType: const FullType(int)) as int?;
          break;
        case 'created_at':
          result.createdAt = serializers.deserialize(value,
              specifiedType: const FullType(DateTime)) as DateTime?;
          break;
        case 'modified_at':
          result.modifiedAt = serializers.deserialize(value,
              specifiedType: const FullType(DateTime)) as DateTime?;
          break;
        case 'Document__Reference__Field':
          result.ffRef = serializers.deserialize(value,
              specifiedType: const FullType(DocumentReference, const [
                const FullType.nullable(Object)
              ])) as DocumentReference<Object?>?;
          break;
      }
    }

    return result.build();
  }
}

class _$LoyaltyPointRecord extends LoyaltyPointRecord {
  @override
  final DocumentReference<Object?>? clientId;
  @override
  final BuiltList<DocumentReference<Object?>?> orderListId;
  @override
  final int? points;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? modifiedAt;
  @override
  final DocumentReference<Object?>? ffRef;

  factory _$LoyaltyPointRecord(
          [void Function(LoyaltyPointRecordBuilder)? updates]) =>
      (new LoyaltyPointRecordBuilder()..update(updates))._build();

  _$LoyaltyPointRecord._(
      {this.clientId,
      required this.orderListId,
      this.points,
      this.createdAt,
      this.modifiedAt,
      this.ffRef})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        orderListId, r'LoyaltyPointRecord', 'orderListId');
  }

  @override
  LoyaltyPointRecord rebuild(
          void Function(LoyaltyPointRecordBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  LoyaltyPointRecordBuilder toBuilder() =>
      new LoyaltyPointRecordBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is LoyaltyPointRecord &&
        clientId == other.clientId &&
        orderListId == other.orderListId &&
        points == other.points &&
        createdAt == other.createdAt &&
        modifiedAt == other.modifiedAt &&
        ffRef == other.ffRef;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, clientId.hashCode);
    _$hash = $jc(_$hash, orderListId.hashCode);
    _$hash = $jc(_$hash, points.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, modifiedAt.hashCode);
    _$hash = $jc(_$hash, ffRef.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'LoyaltyPointRecord')
          ..add('clientId', clientId)
          ..add('orderListId', orderListId)
          ..add('points', points)
          ..add('createdAt', createdAt)
          ..add('modifiedAt', modifiedAt)
          ..add('ffRef', ffRef))
        .toString();
  }
}

class LoyaltyPointRecordBuilder
    implements Builder<LoyaltyPointRecord, LoyaltyPointRecordBuilder> {
  _$LoyaltyPointRecord? _$v;

  DocumentReference<Object?>? _clientId;
  DocumentReference<Object?>? get clientId => _$this._clientId;
  set clientId(DocumentReference<Object?>? clientId) =>
      _$this._clientId = clientId;

  ListBuilder<DocumentReference<Object?>?>? _orderListId;
  ListBuilder<DocumentReference<Object?>?> get orderListId =>
      _$this._orderListId ??= new ListBuilder<DocumentReference<Object?>?>();
  set orderListId(ListBuilder<DocumentReference<Object?>?>? orderListId) =>
      _$this._orderListId = orderListId;

  int? _points;
  int? get points => _$this._points;
  set points(int? points) => _$this._points = points;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  DateTime? _modifiedAt;
  DateTime? get modifiedAt => _$this._modifiedAt;
  set modifiedAt(DateTime? modifiedAt) => _$this._modifiedAt = modifiedAt;

  DocumentReference<Object?>? _ffRef;
  DocumentReference<Object?>? get ffRef => _$this._ffRef;
  set ffRef(DocumentReference<Object?>? ffRef) => _$this._ffRef = ffRef;

  LoyaltyPointRecordBuilder() {
    LoyaltyPointRecord._initializeBuilder(this);
  }

  LoyaltyPointRecordBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _clientId = $v.clientId;
      _orderListId = $v.orderListId.toBuilder();
      _points = $v.points;
      _createdAt = $v.createdAt;
      _modifiedAt = $v.modifiedAt;
      _ffRef = $v.ffRef;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(LoyaltyPointRecord other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$LoyaltyPointRecord;
  }

  @override
  void update(void Function(LoyaltyPointRecordBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  LoyaltyPointRecord build() => _build();

  _$LoyaltyPointRecord _build() {
    _$LoyaltyPointRecord _$result;
    try {
      _$result = _$v ??
          new _$LoyaltyPointRecord._(
              clientId: clientId,
              orderListId: orderListId.build(),
              points: points,
              createdAt: createdAt,
              modifiedAt: modifiedAt,
              ffRef: ffRef);
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'orderListId';
        orderListId.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'LoyaltyPointRecord', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
