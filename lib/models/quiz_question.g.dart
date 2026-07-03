// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_question.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetQuizQuestionCollection on Isar {
  IsarCollection<QuizQuestion> get quizQuestions => this.collection();
}

const QuizQuestionSchema = CollectionSchema(
  name: r'QuizQuestion',
  id: 6768406734576234344,
  properties: {
    r'order': PropertySchema(id: 0, name: r'order', type: IsarType.long),
    r'questionServerId': PropertySchema(
      id: 1,
      name: r'questionServerId',
      type: IsarType.string,
    ),
    r'quizServerId': PropertySchema(
      id: 2,
      name: r'quizServerId',
      type: IsarType.string,
    ),
    r'serverId': PropertySchema(
      id: 3,
      name: r'serverId',
      type: IsarType.string,
    ),
  },
  estimateSize: _quizQuestionEstimateSize,
  serialize: _quizQuestionSerialize,
  deserialize: _quizQuestionDeserialize,
  deserializeProp: _quizQuestionDeserializeProp,
  idName: r'id',
  indexes: {
    r'serverId': IndexSchema(
      id: -7950187970872907662,
      name: r'serverId',
      unique: true,
      replace: true,
      properties: [
        IndexPropertySchema(
          name: r'serverId',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'quizServerId': IndexSchema(
      id: 1324813145113630487,
      name: r'quizServerId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'quizServerId',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
    r'questionServerId': IndexSchema(
      id: 7284172350086060504,
      name: r'questionServerId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'questionServerId',
          type: IndexType.hash,
          caseSensitive: true,
        ),
      ],
    ),
  },
  links: {},
  embeddedSchemas: {},
  getId: _quizQuestionGetId,
  getLinks: _quizQuestionGetLinks,
  attach: _quizQuestionAttach,
  version: '3.1.0+1',
);

int _quizQuestionEstimateSize(
  QuizQuestion object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.questionServerId.length * 3;
  bytesCount += 3 + object.quizServerId.length * 3;
  bytesCount += 3 + object.serverId.length * 3;
  return bytesCount;
}

void _quizQuestionSerialize(
  QuizQuestion object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.order);
  writer.writeString(offsets[1], object.questionServerId);
  writer.writeString(offsets[2], object.quizServerId);
  writer.writeString(offsets[3], object.serverId);
}

QuizQuestion _quizQuestionDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = QuizQuestion();
  object.id = id;
  object.order = reader.readLong(offsets[0]);
  object.questionServerId = reader.readString(offsets[1]);
  object.quizServerId = reader.readString(offsets[2]);
  object.serverId = reader.readString(offsets[3]);
  return object;
}

P _quizQuestionDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _quizQuestionGetId(QuizQuestion object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _quizQuestionGetLinks(QuizQuestion object) {
  return [];
}

void _quizQuestionAttach(
  IsarCollection<dynamic> col,
  Id id,
  QuizQuestion object,
) {
  object.id = id;
}

extension QuizQuestionByIndex on IsarCollection<QuizQuestion> {
  Future<QuizQuestion?> getByServerId(String serverId) {
    return getByIndex(r'serverId', [serverId]);
  }

  QuizQuestion? getByServerIdSync(String serverId) {
    return getByIndexSync(r'serverId', [serverId]);
  }

  Future<bool> deleteByServerId(String serverId) {
    return deleteByIndex(r'serverId', [serverId]);
  }

  bool deleteByServerIdSync(String serverId) {
    return deleteByIndexSync(r'serverId', [serverId]);
  }

  Future<List<QuizQuestion?>> getAllByServerId(List<String> serverIdValues) {
    final values = serverIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'serverId', values);
  }

  List<QuizQuestion?> getAllByServerIdSync(List<String> serverIdValues) {
    final values = serverIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'serverId', values);
  }

  Future<int> deleteAllByServerId(List<String> serverIdValues) {
    final values = serverIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'serverId', values);
  }

  int deleteAllByServerIdSync(List<String> serverIdValues) {
    final values = serverIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'serverId', values);
  }

  Future<Id> putByServerId(QuizQuestion object) {
    return putByIndex(r'serverId', object);
  }

  Id putByServerIdSync(QuizQuestion object, {bool saveLinks = true}) {
    return putByIndexSync(r'serverId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByServerId(List<QuizQuestion> objects) {
    return putAllByIndex(r'serverId', objects);
  }

  List<Id> putAllByServerIdSync(
    List<QuizQuestion> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(r'serverId', objects, saveLinks: saveLinks);
  }
}

extension QuizQuestionQueryWhereSort
    on QueryBuilder<QuizQuestion, QuizQuestion, QWhere> {
  QueryBuilder<QuizQuestion, QuizQuestion, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension QuizQuestionQueryWhere
    on QueryBuilder<QuizQuestion, QuizQuestion, QWhereClause> {
  QueryBuilder<QuizQuestion, QuizQuestion, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterWhereClause> idNotEqualTo(
    Id id,
  ) {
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

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterWhereClause> idBetween(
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

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterWhereClause> serverIdEqualTo(
    String serverId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(indexName: r'serverId', value: [serverId]),
      );
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterWhereClause>
  serverIdNotEqualTo(String serverId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'serverId',
                lower: [],
                upper: [serverId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'serverId',
                lower: [serverId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'serverId',
                lower: [serverId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'serverId',
                lower: [],
                upper: [serverId],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterWhereClause>
  quizServerIdEqualTo(String quizServerId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(
          indexName: r'quizServerId',
          value: [quizServerId],
        ),
      );
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterWhereClause>
  quizServerIdNotEqualTo(String quizServerId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'quizServerId',
                lower: [],
                upper: [quizServerId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'quizServerId',
                lower: [quizServerId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'quizServerId',
                lower: [quizServerId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'quizServerId',
                lower: [],
                upper: [quizServerId],
                includeUpper: false,
              ),
            );
      }
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterWhereClause>
  questionServerIdEqualTo(String questionServerId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(
          indexName: r'questionServerId',
          value: [questionServerId],
        ),
      );
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterWhereClause>
  questionServerIdNotEqualTo(String questionServerId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'questionServerId',
                lower: [],
                upper: [questionServerId],
                includeUpper: false,
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'questionServerId',
                lower: [questionServerId],
                includeLower: false,
                upper: [],
              ),
            );
      } else {
        return query
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'questionServerId',
                lower: [questionServerId],
                includeLower: false,
                upper: [],
              ),
            )
            .addWhereClause(
              IndexWhereClause.between(
                indexName: r'questionServerId',
                lower: [],
                upper: [questionServerId],
                includeUpper: false,
              ),
            );
      }
    });
  }
}

extension QuizQuestionQueryFilter
    on QueryBuilder<QuizQuestion, QuizQuestion, QFilterCondition> {
  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition> idEqualTo(
    Id value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition> idBetween(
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

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition> orderEqualTo(
    int value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'order', value: value),
      );
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
  orderGreaterThan(int value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'order',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition> orderLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'order',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition> orderBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'order',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
  questionServerIdEqualTo(String value, {bool caseSensitive = true}) {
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

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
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

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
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

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
  questionServerIdBetween(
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

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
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

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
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

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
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

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
  questionServerIdMatches(String pattern, {bool caseSensitive = true}) {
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

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
  questionServerIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'questionServerId', value: ''),
      );
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
  questionServerIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'questionServerId', value: ''),
      );
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
  quizServerIdEqualTo(String value, {bool caseSensitive = true}) {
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

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
  quizServerIdGreaterThan(
    String value, {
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

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
  quizServerIdLessThan(
    String value, {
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

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
  quizServerIdBetween(
    String lower,
    String upper, {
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

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
  quizServerIdStartsWith(String value, {bool caseSensitive = true}) {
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

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
  quizServerIdEndsWith(String value, {bool caseSensitive = true}) {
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

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
  quizServerIdContains(String value, {bool caseSensitive = true}) {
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

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
  quizServerIdMatches(String pattern, {bool caseSensitive = true}) {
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

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
  quizServerIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'quizServerId', value: ''),
      );
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
  quizServerIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'quizServerId', value: ''),
      );
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
  serverIdEqualTo(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(
          property: r'serverId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
  serverIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'serverId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
  serverIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'serverId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
  serverIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'serverId',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
  serverIdStartsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.startsWith(
          property: r'serverId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
  serverIdEndsWith(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.endsWith(
          property: r'serverId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
  serverIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.contains(
          property: r'serverId',
          value: value,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
  serverIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.matches(
          property: r'serverId',
          wildcard: pattern,
          caseSensitive: caseSensitive,
        ),
      );
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
  serverIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'serverId', value: ''),
      );
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterFilterCondition>
  serverIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'serverId', value: ''),
      );
    });
  }
}

extension QuizQuestionQueryObject
    on QueryBuilder<QuizQuestion, QuizQuestion, QFilterCondition> {}

extension QuizQuestionQueryLinks
    on QueryBuilder<QuizQuestion, QuizQuestion, QFilterCondition> {}

extension QuizQuestionQuerySortBy
    on QueryBuilder<QuizQuestion, QuizQuestion, QSortBy> {
  QueryBuilder<QuizQuestion, QuizQuestion, QAfterSortBy> sortByOrder() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'order', Sort.asc);
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterSortBy> sortByOrderDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'order', Sort.desc);
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterSortBy>
  sortByQuestionServerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'questionServerId', Sort.asc);
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterSortBy>
  sortByQuestionServerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'questionServerId', Sort.desc);
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterSortBy> sortByQuizServerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quizServerId', Sort.asc);
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterSortBy>
  sortByQuizServerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quizServerId', Sort.desc);
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterSortBy> sortByServerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'serverId', Sort.asc);
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterSortBy> sortByServerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'serverId', Sort.desc);
    });
  }
}

extension QuizQuestionQuerySortThenBy
    on QueryBuilder<QuizQuestion, QuizQuestion, QSortThenBy> {
  QueryBuilder<QuizQuestion, QuizQuestion, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterSortBy> thenByOrder() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'order', Sort.asc);
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterSortBy> thenByOrderDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'order', Sort.desc);
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterSortBy>
  thenByQuestionServerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'questionServerId', Sort.asc);
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterSortBy>
  thenByQuestionServerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'questionServerId', Sort.desc);
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterSortBy> thenByQuizServerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quizServerId', Sort.asc);
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterSortBy>
  thenByQuizServerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'quizServerId', Sort.desc);
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterSortBy> thenByServerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'serverId', Sort.asc);
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QAfterSortBy> thenByServerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'serverId', Sort.desc);
    });
  }
}

extension QuizQuestionQueryWhereDistinct
    on QueryBuilder<QuizQuestion, QuizQuestion, QDistinct> {
  QueryBuilder<QuizQuestion, QuizQuestion, QDistinct> distinctByOrder() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'order');
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QDistinct>
  distinctByQuestionServerId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'questionServerId',
        caseSensitive: caseSensitive,
      );
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QDistinct> distinctByQuizServerId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'quizServerId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<QuizQuestion, QuizQuestion, QDistinct> distinctByServerId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'serverId', caseSensitive: caseSensitive);
    });
  }
}

extension QuizQuestionQueryProperty
    on QueryBuilder<QuizQuestion, QuizQuestion, QQueryProperty> {
  QueryBuilder<QuizQuestion, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<QuizQuestion, int, QQueryOperations> orderProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'order');
    });
  }

  QueryBuilder<QuizQuestion, String, QQueryOperations>
  questionServerIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'questionServerId');
    });
  }

  QueryBuilder<QuizQuestion, String, QQueryOperations> quizServerIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'quizServerId');
    });
  }

  QueryBuilder<QuizQuestion, String, QQueryOperations> serverIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'serverId');
    });
  }
}
