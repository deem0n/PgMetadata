tests
testCatalogColumnsBeforeProkind

	| columns |
	columns := PgFunctionExtractor new routineMetadataColumnsForVersion: 10.
	self assert: (columns includesSubstring: 'CASE WHEN proisagg THEN $$a$$ WHEN proiswindow THEN $$w$$ ELSE $$f$$ END AS prokind').
	self assert:
		(columns includesSubstring: 'CASE WHEN proisagg THEN NULL::text ELSE pg_get_functiondef(pg_proc.oid) END AS sql_definition').
	self assert: (columns includesSubstring: 'proparallel::text AS proparallel').
	self deny: (columns includesSubstring: 'prokind::text')