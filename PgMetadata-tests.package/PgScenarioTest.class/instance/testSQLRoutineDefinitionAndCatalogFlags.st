tests
testSQLRoutineDefinitionAndCatalogFlags

	| function |
	db postgresql databaseMajorVersion < 9.6 ifTrue: [ self skip ].
	client execute:
		('CREATE FUNCTION {1}.configured_values(_minimum integer DEFAULT 5) RETURNS SETOF integer LANGUAGE sql STABLE PARALLEL RESTRICTED SECURITY DEFINER SET search_path TO pg_catalog, public SET work_mem TO ''64MB'' AS $body$SELECT _minimum$body$;'
			 format: { schemaName }).
	db extractObjects.
	function := db getFunctions detect: [ :each | each name = 'configured_values' and: [ each namespace name = schemaName ] ].
	self
		assert: function sqlDefinition
		equals:
			((client query: 'SELECT pg_get_functiondef(' , function oid asString , ') AS definition') recordsAsDictionaries first at:
				 #definition).
	self assert: (function sqlDefinition includesSubstring:
			 'CREATE OR REPLACE FUNCTION ' , schemaName , '.configured_values(_minimum integer DEFAULT 5)').
	self assert: (function sqlDefinition includesSubstring: 'RETURNS SETOF integer').
	self assert: function code equals: 'SELECT _minimum'.
	self assert: function routineKind equals: 'f'.
	self assert: function returnsSet.
	self assert: function securityDefiner.
	self assert: function volatility equals: 's'.
	self assert: function parallelSafety equals: 'r'.
	self assert: function configurationSettings equals: #( 'search_path=pg_catalog, public' 'work_mem=64MB' )