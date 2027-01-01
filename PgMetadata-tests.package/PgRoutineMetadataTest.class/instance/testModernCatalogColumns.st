tests
testModernCatalogColumns

	| columns |
	columns := PgFunctionExtractor new routineMetadataColumnsForVersion: 15.
	self assert: (columns includesSubstring: 'prokind::text AS prokind').
	self assert:
		(columns includesSubstring:
			 'CASE WHEN prokind = $$a$$ THEN NULL::text ELSE pg_get_functiondef(pg_proc.oid) END AS sql_definition').
	self assert: (columns includesSubstring: 'proparallel::text AS proparallel').
	self deny: (columns includesSubstring: 'proisagg').
	self assert: columns equals: (PgStubFunctionExtractor new routineMetadataColumnsForVersion: 15)