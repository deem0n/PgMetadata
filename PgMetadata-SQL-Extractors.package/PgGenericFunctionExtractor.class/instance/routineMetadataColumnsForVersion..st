parameters
routineMetadataColumnsForVersion: aVersion
	"pg_get_functiondef rejects aggregates. CASE guards its evaluation on every supported catalog layout."

	| kind aggregate parallel |
	kind := aVersion >= 11
		        ifTrue: [ 'prokind::text' ]
		        ifFalse: [ 'CASE WHEN proisagg THEN $$a$$ WHEN proiswindow THEN $$w$$ ELSE $$f$$ END' ].
	aggregate := aVersion >= 11
		             ifTrue: [ 'prokind = $$a$$' ]
		             ifFalse: [ 'proisagg' ].
	parallel := aVersion >= 9.6
		            ifTrue: [ 'proparallel::text' ]
		            ifFalse: [ 'NULL::text' ].
	^ '{1} AS prokind,
	CASE WHEN {2} THEN NULL::text ELSE pg_get_functiondef(pg_proc.oid) END AS sql_definition,
	prosecdef,
	provolatile::text AS provolatile,
	{3} AS proparallel,
	proconfig' format: {
			  kind.
			  aggregate.
			  parallel }