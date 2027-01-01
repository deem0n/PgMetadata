tests
testProcedureDefinitionAndKind

	| procedure |
	db postgresql databaseMajorVersion < 11 ifTrue: [ self skip ].
	client execute:
		('CREATE PROCEDURE {1}.routine_procedure(IN _value integer DEFAULT 7) LANGUAGE plpgsql AS $body$BEGIN PERFORM _value; END$body$;'
			 format: { schemaName }).
	db extractObjects.
	procedure := db getFunctions detect: [ :each | each name = 'routine_procedure' and: [ each namespace name = schemaName ] ].
	self
		assert: procedure sqlDefinition
		equals:
			((client query: 'SELECT pg_get_functiondef(' , procedure oid asString , ') AS definition') recordsAsDictionaries first at:
				 #definition).
	self assert: (procedure sqlDefinition includesSubstring:
			 'CREATE OR REPLACE PROCEDURE ' , schemaName , '.routine_procedure(IN _value integer DEFAULT 7)').
	self assert: procedure routineKind equals: 'p'.
	self assert: procedure code equals: 'BEGIN PERFORM _value; END'.
	self deny: procedure returnsSet