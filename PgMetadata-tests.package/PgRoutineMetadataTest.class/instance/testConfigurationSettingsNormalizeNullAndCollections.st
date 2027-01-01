tests
testConfigurationSettingsNormalizeNullAndCollections

	| function |
	function := SqlFunction new.
	self assert: function configurationSettings equals: #(  ).
	function configurationSettings: nil.
	self assert: function configurationSettings equals: #(  ).
	function configurationSettings: (OrderedCollection with: 'search_path=public, pg_temp' with: 'work_mem=64MB').
	self assert: function configurationSettings equals: #( 'search_path=public, pg_temp' 'work_mem=64MB' )