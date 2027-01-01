tests
testPLpgSQLRoutineDefinitionPreservesBody

	| function |
	client execute:
		('CREATE FUNCTION {1}.routine_header(_minimum integer, _uppers integer, _digits integer, _specials integer, _uniqs integer DEFAULT 0) RETURNS text LANGUAGE plpgsql AS $body$BEGIN RETURN _minimum::text; END$body$;'
			 format: { schemaName }).
	db extractObjects.
	function := db getFunctions detect: [ :each | each name = 'routine_header' and: [ each namespace name = schemaName ] ].
	self
		assert: function sqlDefinition
		equals:
			((client query: 'SELECT pg_get_functiondef(' , function oid asString , ') AS definition') recordsAsDictionaries first at:
				 #definition).
	self assert: (function sqlDefinition includesSubstring: 'CREATE OR REPLACE FUNCTION ' , schemaName
			 , '.routine_header(_minimum integer, _uppers integer, _digits integer, _specials integer, _uniqs integer DEFAULT 0)').
	self assert: (function sqlDefinition includesSubstring: 'RETURNS text').
	self assert: (function sqlDefinition includesSubstring: 'LANGUAGE plpgsql').
	self assert: function code equals: 'BEGIN RETURN _minimum::text; END'.
	self assert: function routineKind equals: 'f'.
	self deny: function returnsSet.
	self deny: function securityDefiner.
	self assert: function volatility equals: 'v'.
	self assert: function configurationSettings isEmpty