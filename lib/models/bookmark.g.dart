// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bookmark.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetBookmarkCollection on Isar {
  IsarCollection<Bookmark> get bookmarks => this.collection();
}

const BookmarkSchema = CollectionSchema(
  name: r'Bookmark',
  id: 6727227738202460809,
  properties: {
    r'bookmarkedAt': PropertySchema(
      id: 0,
      name: r'bookmarkedAt',
      type: IsarType.dateTime,
    ),
    r'questionServerId': PropertySchema(
      id: 1,
      name: r'questionServerId',
      type: IsarType.string,
    ),
  },
  estimateSize: _bookmarkEstimateSize,
  serialize: _bookmarkSerialize,
  deserialize: _bookmarkDeserialize,
  deserializeProp: _bookmarkDeserializeProp,
  idName: r'id',
  indexes: {
    r'questionServerId': IndexSchema(
      id: 7284172350086060504,
      name: r'questionServerId',
      unique: true,
      replace: true,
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
  getId: _bookmarkGetId,
  getLinks: _bookmarkGetLinks,
  attach: _bookmarkAttach,
  version: '3.1.0+1',
);

int _bookmarkEstimateSize(
  Bookmark object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.questionServerId.length * 3;
  return bytesCount;
}

void _bookmarkSerialize(
  Bookmark object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDateTime(offsets[0], object.bookmarkedAt);
  writer.writeString(offsets[1], object.questionServerId);
}

Bookmark _bookmarkDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = Bookmark();
  object.bookmarkedAt = reader.readDateTime(offsets[0]);
  object.id = id;
  object.questionServerId = reader.readString(offsets[1]);
  return object;
}

P _bookmarkDeserializeProp<P>(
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
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _bookmarkGetId(Bookmark object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _bookmarkGetLinks(Bookmark object) {
  return [];
}

void _bookmarkAttach(IsarCollection<dynamic> col, Id id, Bookmark object) {
  object.id = id;
}

extension BookmarkByIndex on IsarCollection<Bookmark> {
  Future<Bookmark?> getByQuestionServerId(String questionServerId) {
    return getByIndex(r'questionServerId', [questionServerId]);
  }

  Bookmark? getByQuestionServerIdSync(String questionServerId) {
    return getByIndexSync(r'questionServerId', [questionServerId]);
  }

  Future<bool> deleteByQuestionServerId(String questionServerId) {
    return deleteByIndex(r'questionServerId', [questionServerId]);
  }

  bool deleteByQuestionServerIdSync(String questionServerId) {
    return deleteByIndexSync(r'questionServerId', [questionServerId]);
  }

  Future<List<Bookmark?>> getAllByQuestionServerId(
    List<String> questionServerIdValues,
  ) {
    final values = questionServerIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'questionServerId', values);
  }

  List<Bookmark?> getAllByQuestionServerIdSync(
    List<String> questionServerIdValues,
  ) {
    final values = questionServerIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'questionServerId', values);
  }

  Future<int> deleteAllByQuestionServerId(List<String> questionServerIdValues) {
    final values = questionServerIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'questionServerId', values);
  }

  int deleteAllByQuestionServerIdSync(List<String> questionServerIdValues) {
    final values = questionServerIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'questionServerId', values);
  }

  Future<Id> putByQuestionServerId(Bookmark object) {
    return putByIndex(r'questionServerId', object);
  }

  Id putByQuestionServerIdSync(Bookmark object, {bool saveLinks = true}) {
    return putByIndexSync(r'questionServerId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByQuestionServerId(List<Bookmark> objects) {
    return putAllByIndex(r'questionServerId', objects);
  }

  List<Id> putAllByQuestionServerIdSync(
    List<Bookmark> objects, {
    bool saveLinks = true,
  }) {
    return putAllByIndexSync(
      r'questionServerId',
      objects,
      saveLinks: saveLinks,
    );
  }
}

extension BookmarkQueryWhereSort on QueryBuilder<Bookmark, Bookmark, QWhere> {
  QueryBuilder<Bookmark, Bookmark, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension BookmarkQueryWhere on QueryBuilder<Bookmark, Bookmark, QWhereClause> {
  QueryBuilder<Bookmark, Bookmark, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(lower: id, upper: id));
    });
  }

  QueryBuilder<Bookmark, Bookmark, QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<Bookmark, Bookmark, QAfterWhereClause> idGreaterThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<Bookmark, Bookmark, QAfterWhereClause> idLessThan(
    Id id, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<Bookmark, Bookmark, QAfterWhereClause> idBetween(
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

  QueryBuilder<Bookmark, Bookmark, QAfterWhereClause> questionServerIdEqualTo(
    String questionServerId,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IndexWhereClause.equalTo(
          indexName: r'questionServerId',
          value: [questionServerId],
        ),
      );
    });
  }

  QueryBuilder<Bookmark, Bookmark, QAfterWhereClause>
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

extension BookmarkQueryFilter
    on QueryBuilder<Bookmark, Bookmark, QFilterCondition> {
  QueryBuilder<Bookmark, Bookmark, QAfterFilterCondition> bookmarkedAtEqualTo(
    DateTime value,
  ) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'bookmarkedAt', value: value),
      );
    });
  }

  QueryBuilder<Bookmark, Bookmark, QAfterFilterCondition>
  bookmarkedAtGreaterThan(DateTime value, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(
          include: include,
          property: r'bookmarkedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<Bookmark, Bookmark, QAfterFilterCondition> bookmarkedAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.lessThan(
          include: include,
          property: r'bookmarkedAt',
          value: value,
        ),
      );
    });
  }

  QueryBuilder<Bookmark, Bookmark, QAfterFilterCondition> bookmarkedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.between(
          property: r'bookmarkedAt',
          lower: lower,
          includeLower: includeLower,
          upper: upper,
          includeUpper: includeUpper,
        ),
      );
    });
  }

  QueryBuilder<Bookmark, Bookmark, QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'id', value: value),
      );
    });
  }

  QueryBuilder<Bookmark, Bookmark, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<Bookmark, Bookmark, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<Bookmark, Bookmark, QAfterFilterCondition> idBetween(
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

  QueryBuilder<Bookmark, Bookmark, QAfterFilterCondition>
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

  QueryBuilder<Bookmark, Bookmark, QAfterFilterCondition>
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

  QueryBuilder<Bookmark, Bookmark, QAfterFilterCondition>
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

  QueryBuilder<Bookmark, Bookmark, QAfterFilterCondition>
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

  QueryBuilder<Bookmark, Bookmark, QAfterFilterCondition>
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

  QueryBuilder<Bookmark, Bookmark, QAfterFilterCondition>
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

  QueryBuilder<Bookmark, Bookmark, QAfterFilterCondition>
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

  QueryBuilder<Bookmark, Bookmark, QAfterFilterCondition>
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

  QueryBuilder<Bookmark, Bookmark, QAfterFilterCondition>
  questionServerIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.equalTo(property: r'questionServerId', value: ''),
      );
    });
  }

  QueryBuilder<Bookmark, Bookmark, QAfterFilterCondition>
  questionServerIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(
        FilterCondition.greaterThan(property: r'questionServerId', value: ''),
      );
    });
  }
}

extension BookmarkQueryObject
    on QueryBuilder<Bookmark, Bookmark, QFilterCondition> {}

extension BookmarkQueryLinks
    on QueryBuilder<Bookmark, Bookmark, QFilterCondition> {}

extension BookmarkQuerySortBy on QueryBuilder<Bookmark, Bookmark, QSortBy> {
  QueryBuilder<Bookmark, Bookmark, QAfterSortBy> sortByBookmarkedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bookmarkedAt', Sort.asc);
    });
  }

  QueryBuilder<Bookmark, Bookmark, QAfterSortBy> sortByBookmarkedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bookmarkedAt', Sort.desc);
    });
  }

  QueryBuilder<Bookmark, Bookmark, QAfterSortBy> sortByQuestionServerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'questionServerId', Sort.asc);
    });
  }

  QueryBuilder<Bookmark, Bookmark, QAfterSortBy> sortByQuestionServerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'questionServerId', Sort.desc);
    });
  }
}

extension BookmarkQuerySortThenBy
    on QueryBuilder<Bookmark, Bookmark, QSortThenBy> {
  QueryBuilder<Bookmark, Bookmark, QAfterSortBy> thenByBookmarkedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bookmarkedAt', Sort.asc);
    });
  }

  QueryBuilder<Bookmark, Bookmark, QAfterSortBy> thenByBookmarkedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'bookmarkedAt', Sort.desc);
    });
  }

  QueryBuilder<Bookmark, Bookmark, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<Bookmark, Bookmark, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<Bookmark, Bookmark, QAfterSortBy> thenByQuestionServerId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'questionServerId', Sort.asc);
    });
  }

  QueryBuilder<Bookmark, Bookmark, QAfterSortBy> thenByQuestionServerIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'questionServerId', Sort.desc);
    });
  }
}

extension BookmarkQueryWhereDistinct
    on QueryBuilder<Bookmark, Bookmark, QDistinct> {
  QueryBuilder<Bookmark, Bookmark, QDistinct> distinctByBookmarkedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'bookmarkedAt');
    });
  }

  QueryBuilder<Bookmark, Bookmark, QDistinct> distinctByQuestionServerId({
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(
        r'questionServerId',
        caseSensitive: caseSensitive,
      );
    });
  }
}

extension BookmarkQueryProperty
    on QueryBuilder<Bookmark, Bookmark, QQueryProperty> {
  QueryBuilder<Bookmark, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<Bookmark, DateTime, QQueryOperations> bookmarkedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'bookmarkedAt');
    });
  }

  QueryBuilder<Bookmark, String, QQueryOperations> questionServerIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'questionServerId');
    });
  }
}
