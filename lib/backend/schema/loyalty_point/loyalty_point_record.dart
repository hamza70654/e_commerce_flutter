import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:Elbarakamarket/backend/schema/serializers.dart';

part 'loyalty_point_record.g.dart';

abstract class LoyaltyPointRecord
    implements Built<LoyaltyPointRecord, LoyaltyPointRecordBuilder> {
  static Serializer<LoyaltyPointRecord> get serializer =>
      _$loyaltyPointRecordSerializer;

  @BuiltValueField(wireName: 'client_id')
  DocumentReference? get clientId;

  @BuiltValueField(wireName: 'order_list_id')
  BuiltList<DocumentReference?> get orderListId;

  @BuiltValueField(wireName: 'points')
  int? get points;

  @BuiltValueField(wireName: 'created_at')
  DateTime? get createdAt;

  @BuiltValueField(wireName: 'modified_at')
  DateTime? get modifiedAt;

  @BuiltValueField(wireName: kDocumentReferenceField)
  DocumentReference? get ffRef;
  DocumentReference get reference => ffRef!;

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('loyalty_points');

  static Stream<LoyaltyPointRecord> getDocument(DocumentReference ref) => ref
      .snapshots()
      .map((s) => serializers.deserializeWith(serializer, serializedData(s))!);

  static Future<LoyaltyPointRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then(
          (s) => serializers.deserializeWith(serializer, serializedData(s))!);

  static LoyaltyPointRecord getDocumentFromData(
          Map<String, dynamic> data, DocumentReference reference) =>
      serializers.deserializeWith(serializer,
          {...mapFromFirestore(data), kDocumentReferenceField: reference})!;

  static void _initializeBuilder(LoyaltyPointRecordBuilder builder) => builder
    ..orderListId = ListBuilder<DocumentReference?>()
    ..points = 0;

  LoyaltyPointRecord._();
  factory LoyaltyPointRecord(
          [void Function(LoyaltyPointRecordBuilder) updates]) =
      _$LoyaltyPointRecord;
}

Map<String, dynamic> createLoyaltyPointRecordData({
  DocumentReference? clientId,
  ListBuilder<DocumentReference?>? orderListId,
  int? points = 0,
  DateTime? createdAt,
  DateTime? modifiedAt,
}) {
  final firestoreData = serializers
      .toFirestore(
        LoyaltyPointRecord.serializer,
        LoyaltyPointRecord((l) => l
          ..clientId = clientId
          ..orderListId = orderListId ?? ListBuilder<DocumentReference?>()
          ..points = points
          ..createdAt = createdAt
          ..modifiedAt = modifiedAt),
      )
      .withoutNulls;

  return firestoreData;
}
