tests
testAggregateDefinitionIsAbsentAndSystemRoutinesRemainAvailable

	| aggregate stub |
	client execute:
		('CREATE AGGREGATE {1}.routine_sum(integer) (SFUNC = int4pl, STYPE = integer, INITCOND = ''0'');' format: { schemaName }).
	db extractObjects.
	aggregate := db getFunctions detect: [ :each | each name = 'routine_sum' and: [ each namespace name = schemaName ] ].
	self assert: aggregate class equals: SqlAggregateFunction.
	self assert: aggregate routineKind equals: 'a'.
	self assert: aggregate sqlDefinition isNil.
	self deny: aggregate returnsSet.
	stub := db getFunctions detect: [ :each | each isStub and: [ each routineKind = 'a' ] ].
	self assert: stub sqlDefinition isNil.
	stub := db getFunctions detect: [ :each | each isStub and: [ each name = 'abs' and: [ each namespace name = 'pg_catalog' ] ] ].
	self assert: stub routineKind equals: 'f'.
	self assert: (stub sqlDefinition beginsWith: 'CREATE OR REPLACE FUNCTION pg_catalog.abs(').
	self assert: stub volatility equals: 'i'.
	self assert: stub configurationSettings isEmpty