// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attempt.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetAttemptCollection on Isar {
  IsarCollection<Attempt> get attempts => this.collection();
}

const AttemptSchema = CollectionSchema(
  name: r'Attempt',
  id: -2896337679998869422,
  properties: {
    r'attemptedAt': PropertySchema(
      id: 0,
      name: r'attemptedAt',
      type: IsarType.dateTime,
    ),
    r'clientId': PropertySchema(
      id: 1,
      name: r'clientId',
      type: IsarType.string,
    ),
    r'isCorrect': PropertySchema(
      id: 2,
      name: r'isCorrect',
      type: IsarType.bool,
    ),
    r'isSynced': PropertySchema(id: 3, name: r'isSynced', type: IsarType.bool),
    r'questionServerId': PropertySchema(
      id: 4,
      name: r'questionServerId',
      type: IsarType.string,
    ),
    r'quizServerId': PropertySchema(
      id: 5,
      name: r'quizServerId',
      type: IsarType.string,
    ),
    r'studentAnswer': PropertySchema(
      id: 6,
      name: r'studentAnswer',
      type: IsarType.string,
    ),
    r'timeSpentSeconds': PropertySchema(
      id: 7,
      name: r'timeSpentSeconds',
      type: IsarType.long,
    ),
  },
  estimateSize: _attemptEstimateSize,
  serialize: _attemptSerialize,
  deserialize: _attemptDeserialize,
  deserializeProp: _attemptDeserializeProp,
  idName: r'id',
  indexes: {
    r'clientId': IndexSchema(
      id: 2639372232964765565,
      name: r'clientId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'clientId',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'isSynced': IndexSchema(
      id: -39763503327887510,
      name: r'isSynced',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'isSynced',
          type: IndexType.value,
          caseSensitive: false,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},
  getId: _attemptGetId,
  getLinks: _attemptGetLinks,
  attach: _attemptAttach,
  version: '3.1.0+1',
);

int _attemptEstimateSize(
  Attempt object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.clientId.length * 3;
  bytesCount += 3 + object.questionServerId.length * 3;
  {
    final value = object.quizServerId;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.studentAnswer.length * 3;
  return bytesCount;
}

void _attemptSerialize(
  Attempt object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDateTime(offsets[0], object.attemptedAt);
  writer.writeString(offsets[1], object.clientId);
  writer.writeBool(offsets[2], object.isCorrect);
  writer.writeBool(offsets[3], object.isSynced);
  writer.writeString(offsets[4], object.questionServerId);
  writer.writeString(offsets[5], object.quizServerId);
  writer.writeString(offsets[6], object.studentAnswer);
  writer.writeLong(offsets[7], object.timeSpentSeconds);
}

Attempt _attemptDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = Attempt();
  object.attemptedAt = reader.readDateTime(offsets[0]);
  object.clientId = reader.readString(offsets[1]);
  object.id = id;
  object.isCorrect = reader.readBool(offsets[2]);
  object.isSynced = reader.readBool(offsets[3]);
  object.questionServerId = reader.readString(offsets[4]);
  object.quizServerId = reader.readStringOrNull(offsets[5]);
  object.studentAnswer = reader.readString(offsets[6]);
  object.timeSpentSeconds = reader.readLongOrNull(offsets[7]);
  return object;
}

P _attemptDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDateTime(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readBool(offset)) as P;
    case 3:
      return (reader.readBool(offset)) as P;
    case 4:
      return (reader.readString(offset)) as P;
    case 5:
      return (reader.readStringOrNull(offset)) as P;
    case 6:
      return (reader.readString(offset)) as P;
    case 7:
      return (reader.readLongOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _attemptGetId(Attempt object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _attemptGetLinks(Attempt object) {
  return [];
}

void _attemptAttach(IsarCollection<dynamic> col, Id id, Attempt object) {
  object.id = id;
}

extension AttemptByIndex on IsarCollection<Attempt> {
  Future<Attempt?> getByClientId(String clientId) {
    return getByIndex(r'clientId', [clientId]);
  }

  Attempt? getByClientIdSync(String clientId) {
    return getByIndexSync(r'clientId', [clientId]);
  }

  Future<bool> deleteByClientId(String clientId) {
    return deleteByIndex(r'clientId', [clientId]);
  }

  bool deleteByClientIdSync(String clientId) {
    return deleteByIndexSync(r'clientId', [clientId]);
  }

  Future<List<Attempt?>> getAllByClientId(List<String> clientIdValues) {
    final values = clientIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'clientId', values);
  }

  List<Attempt?> getAllByClientIdSync(List<String> clientIdValues) {
    final values = clientIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'clientId', values);
  }

  Future<int> deleteAllByClientId(List<String> clientIdValues) {
    final values = clientIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'clientId', values);
  }

  int deleteAllByClientIdSync(List<String> clientIdValues) {
    final values = clientIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'clientId', values);
  }

  Future<Id> putByClientId(Attempt object) {
    return putByIndex(r'clientId', object);
  }

  Id putByClientIdSync(Attempt object, {bool saveLinks = true}) {
    return putByIndexSync(r'clientId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByClientId(List<Attempt> objects) {
    return putAllByIndex(r'clientId', objects);
  }

  List<Id> putAllByClientIdSync(
    List<Attempt> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'clientId', objects, saveLinks: saveLinks);
  }
}

extension AttemptQueryWhereSort on QueryBuilder<Attempt, Attempt, QWhere> {
  QueryBuilder<Attempt, Attempt, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterWhere> anyIsSynced() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'isSynced'),
      );
    });
  }
}

extension AttemptQueryWhere on QueryBuilder<Attempt, Attempt, QWhereClause> {
  QueryBuilder<Attempt, Attempt, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterWhereClause> idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.between(
          lower: lowerId,
          includeLower: includeLower,
          upper: upperId,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterWhereClause> clientIdEqualTo(
    String clientId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'clientId', value: [clientId]),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterWhereClause> clientIdNotEqualTo(
    String clientId,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'clientId',
                lower: [],
                upper: [clientId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'clientId',
                lower: [clientId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'clientId',
                lower: [clientId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'clientId',
                lower: [],
                upper: [clientId],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterWhereClause> isSyncedEqualTo(
    bool isSynced,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'isSynced', value: [isSynced]),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterWhereClause> isSyncedNotEqualTo(
    bool isSynced,
  ) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'isSynced',
                lower: [],
                upper: [isSynced],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'isSynced',
                lower: [isSynced],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'isSynced',
                lower: [isSynced],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'isSynced',
                lower: [],
                upper: [isSynced],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension AttemptQueryFilter
    on QueryBuilder<Attempt, Attempt, QFilterCondition> {
  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> attemptedAtEqualTo(
    DateTime value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'attemptedAt', value: value),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> attemptedAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'attemptedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> attemptedAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'attemptedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> attemptedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'attemptedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> clientIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'clientId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> clientIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'clientId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> clientIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'clientId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> clientIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'clientId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> clientIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'clientId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> clientIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'clientId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> clientIdContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'clientId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> clientIdMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'clientId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> clientIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'clientId', value: ''),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> clientIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'clientId', value: ''),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'id',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'id',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> isCorrectEqualTo(
    bool value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isCorrect', value: value),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> isSyncedEqualTo(
    bool value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'isSynced', value: value),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> questionServerIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'questionServerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition>
  questionServerIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'questionServerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition>
  questionServerIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'questionServerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> questionServerIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'questionServerId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition>
  questionServerIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'questionServerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition>
  questionServerIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'questionServerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition>
  questionServerIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'questionServerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> questionServerIdMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'questionServerId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition>
  questionServerIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'questionServerId', value: ''),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition>
  questionServerIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'questionServerId', value: ''),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> quizServerIdIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'quizServerId'),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition>
  quizServerIdIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'quizServerId'),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> quizServerIdEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'quizServerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> quizServerIdGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'quizServerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> quizServerIdLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'quizServerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> quizServerIdBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'quizServerId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> quizServerIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'quizServerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> quizServerIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'quizServerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> quizServerIdContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'quizServerId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> quizServerIdMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'quizServerId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> quizServerIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'quizServerId', value: ''),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition>
  quizServerIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'quizServerId', value: ''),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> studentAnswerEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'studentAnswer',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition>
  studentAnswerGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'studentAnswer',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> studentAnswerLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'studentAnswer',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> studentAnswerBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'studentAnswer',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> studentAnswerStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'studentAnswer',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> studentAnswerEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'studentAnswer',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> studentAnswerContains(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'studentAnswer',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> studentAnswerMatches(
    String pattern, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'studentAnswer',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> studentAnswerIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'studentAnswer', value: ''),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition>
  studentAnswerIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'studentAnswer', value: ''),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition>
  timeSpentSecondsIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNull(property: r'timeSpentSeconds'),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition>
  timeSpentSecondsIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        const FilterCondition.isNotNull(property: r'timeSpentSeconds'),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> timeSpentSecondsEqualTo(
    int? value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'timeSpentSeconds', value: value),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition>
  timeSpentSecondsGreaterThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'timeSpentSeconds',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition>
  timeSpentSecondsLessThan(int? value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'timeSpentSeconds',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterFilterCondition> timeSpentSecondsBetween(
    int? lower,
    int? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'timeSpentSeconds',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }
}

extension AttemptQueryObject
    on QueryBuilder<Attempt, Attempt, QFilterCondition> {}

extension AttemptQueryLinks
    on QueryBuilder<Attempt, Attempt, QFilterCondition> {}

extension AttemptQuerySortBy on QueryBuilder<Attempt, Attempt, QSortBy> {
  QueryBuilder<Attempt, Attempt, QAfterSortBy> sortByAttemptedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'attemptedAt', Sort.asc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> sortByAttemptedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'attemptedAt', Sort.desc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> sortByClientId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'clientId', Sort.asc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> sortByClientIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'clientId', Sort.desc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> sortByIsCorrect() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isCorrect', Sort.asc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> sortByIsCorrectDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isCorrect', Sort.desc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> sortByIsSynced() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isSynced', Sort.asc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> sortByIsSyncedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isSynced', Sort.desc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> sortByQuestionServerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'questionServerId', Sort.asc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> sortByQuestionServerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'questionServerId', Sort.desc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> sortByQuizServerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quizServerId', Sort.asc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> sortByQuizServerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quizServerId', Sort.desc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> sortByStudentAnswer() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'studentAnswer', Sort.asc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> sortByStudentAnswerDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'studentAnswer', Sort.desc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> sortByTimeSpentSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timeSpentSeconds', Sort.asc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> sortByTimeSpentSecondsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timeSpentSeconds', Sort.desc);
    });
  }
}

extension AttemptQuerySortThenBy
    on QueryBuilder<Attempt, Attempt, QSortThenBy> {
  QueryBuilder<Attempt, Attempt, QAfterSortBy> thenByAttemptedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'attemptedAt', Sort.asc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> thenByAttemptedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'attemptedAt', Sort.desc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> thenByClientId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'clientId', Sort.asc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> thenByClientIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'clientId', Sort.desc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> thenByIsCorrect() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isCorrect', Sort.asc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> thenByIsCorrectDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isCorrect', Sort.desc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> thenByIsSynced() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isSynced', Sort.asc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> thenByIsSyncedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isSynced', Sort.desc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> thenByQuestionServerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'questionServerId', Sort.asc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> thenByQuestionServerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'questionServerId', Sort.desc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> thenByQuizServerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quizServerId', Sort.asc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> thenByQuizServerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quizServerId', Sort.desc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> thenByStudentAnswer() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'studentAnswer', Sort.asc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> thenByStudentAnswerDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'studentAnswer', Sort.desc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> thenByTimeSpentSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timeSpentSeconds', Sort.asc);
    });
  }

  QueryBuilder<Attempt, Attempt, QAfterSortBy> thenByTimeSpentSecondsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timeSpentSeconds', Sort.desc);
    });
  }
}

extension AttemptQueryWhereDistinct
    on QueryBuilder<Attempt, Attempt, QDistinct> {
  QueryBuilder<Attempt, Attempt, QDistinct> distinctByAttemptedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'attemptedAt');
    });
  }

  QueryBuilder<Attempt, Attempt, QDistinct> distinctByClientId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'clientId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Attempt, Attempt, QDistinct> distinctByIsCorrect() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isCorrect');
    });
  }

  QueryBuilder<Attempt, Attempt, QDistinct> distinctByIsSynced() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isSynced');
    });
  }

  QueryBuilder<Attempt, Attempt, QDistinct> distinctByQuestionServerId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'questionServerId',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QDistinct> distinctByQuizServerId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'quizServerId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Attempt, Attempt, QDistinct> distinctByStudentAnswer({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'studentAnswer',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<Attempt, Attempt, QDistinct> distinctByTimeSpentSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'timeSpentSeconds');
    });
  }
}

extension AttemptQueryProperty
    on QueryBuilder<Attempt, Attempt, QQueryProperty> {
  QueryBuilder<Attempt, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<Attempt, DateTime, QQueryOperations> attemptedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'attemptedAt');
    });
  }

  QueryBuilder<Attempt, String, QQueryOperations> clientIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'clientId');
    });
  }

  QueryBuilder<Attempt, bool, QQueryOperations> isCorrectProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isCorrect');
    });
  }

  QueryBuilder<Attempt, bool, QQueryOperations> isSyncedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isSynced');
    });
  }

  QueryBuilder<Attempt, String, QQueryOperations> questionServerIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'questionServerId');
    });
  }

  QueryBuilder<Attempt, String?, QQueryOperations> quizServerIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'quizServerId');
    });
  }

  QueryBuilder<Attempt, String, QQueryOperations> studentAnswerProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'studentAnswer');
    });
  }

  QueryBuilder<Attempt, int?, QQueryOperations> timeSpentSecondsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'timeSpentSeconds');
    });
  }
}
