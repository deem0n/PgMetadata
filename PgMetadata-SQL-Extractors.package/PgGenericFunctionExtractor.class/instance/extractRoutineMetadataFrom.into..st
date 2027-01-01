action
extractRoutineMetadataFrom: aRecord into: aFunction

	aFunction
		sqlDefinition: (aRecord at: #sql_definition);
		routineKind: (aRecord at: #prokind);
		returnsSet: (aRecord at: #proretset);
		securityDefiner: (aRecord at: #prosecdef);
		volatility: (aRecord at: #provolatile);
		parallelSafety: (aRecord at: #proparallel);
		configurationSettings: (aRecord at: #proconfig)