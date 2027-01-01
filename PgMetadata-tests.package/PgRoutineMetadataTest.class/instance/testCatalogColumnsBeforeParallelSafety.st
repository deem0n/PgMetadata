tests
testCatalogColumnsBeforeParallelSafety

	| columns |
	columns := PgFunctionExtractor new routineMetadataColumnsForVersion: 9.5.
	self assert: (columns includesSubstring: 'NULL::text AS proparallel').
	self deny: (columns includesSubstring: 'proparallel::text').
	self assert: (columns includesSubstring: 'CASE WHEN proisagg THEN NULL::text')