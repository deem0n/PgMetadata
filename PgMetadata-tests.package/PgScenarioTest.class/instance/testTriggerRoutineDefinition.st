tests
testTriggerRoutineDefinition

	| function |
	client execute:
		('CREATE FUNCTION {1}.routine_trigger() RETURNS trigger LANGUAGE plpgsql SECURITY DEFINER SET search_path TO pg_catalog AS $body$BEGIN RETURN NEW; END$body$;'
			 format: { schemaName }).
	db extractObjects.
	function := db getTriggerFunctions detect: [ :each | each name = 'routine_trigger' and: [ each namespace name = schemaName ] ].
	self
		assert: function sqlDefinition
		equals:
			((client query: 'SELECT pg_get_functiondef(' , function oid asString , ') AS definition') recordsAsDictionaries first at:
				 #definition).
	self assert: (function sqlDefinition includesSubstring: 'RETURNS trigger').
	self assert: function code equals: 'BEGIN RETURN NEW; END'.
	self assert: function routineKind equals: 'f'.
	self assert: function securityDefiner.
	self assert: function configurationSettings equals: #( 'search_path=pg_catalog' )